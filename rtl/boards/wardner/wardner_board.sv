//============================================================================
//  wardner_board - Wardner / Pyros / Wardner no Mori (Toaplan TP-009, 1987, variant 3)
//  Copyright (C) 2026 Rodimus
//
//  Based on MAME wardner.cpp, twincobr_m.cpp (Quench, BSD-3-Clause)
//
//  24 MHz crystal: main Z80 6 MHz. 14 MHz crystal: sound Z80, YM3812 and HD6845S 3.5 MHz, TMS320C10 14 MHz (3.5 MHz
//  machine cycle), 7 MHz pixels. clk = 42 MHz.
//
//  The DSP borrows the main Z80's bus (BUSRQ) for work RAM, sprite RAM and palette. Program banks come from DDR3.
//  RAM pool blocks: 0 work  1 shared with sound  2 sound RAM  3 / 4 sprite RAM low / high (live + drawn copy)
//                   5 background  6 foreground  7 text  8 background line buffer  9 palette  10 / 11 sprite line buffer
//                   12 foreground line buffer
//============================================================================

module wardner_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    output logic        ce_pix,

    input  logic [47:0] in_ports,           // P1, P2, SYSTEM, DSWA, DSWB

    output chip_pool_pkg::z80r_i_t z80_0_i,
    input  chip_pool_pkg::z80r_o_t z80_0_o,
    output chip_pool_pkg::z80r_i_t z80_1_i,
    input  chip_pool_pkg::z80r_o_t z80_1_o,
    output chip_pool_pkg::ym3526_i_t ym3526_0_i,
    input  chip_pool_pkg::ym3526_o_t ym3526_0_o,
    output chip_pool_pkg::mc6845_i_t mc6845_0_i,
    input  chip_pool_pkg::mc6845_o_t mc6845_0_o,
    output chip_pool_pkg::toaplan_dsp_i_t dsp_i,        // ram_q: filled in by the dispatcher
    input  chip_pool_pkg::toaplan_dsp_o_t dsp_o,
    output chip_pool_pkg::toaplan_scu_i_t scu_i,
    input  chip_pool_pkg::toaplan_scu_o_t scu_o,

    output logic [15:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [14:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [14:0] rom3_a,
    input  logic  [7:0] rom3_d,
    output logic [14:0] rom5_a,
    input  logic  [7:0] rom5_d,

    output logic  [3:0]       rr_req,
    output logic  [3:0][24:0] rr_addr,
    input  logic  [3:0]       rr_gnt,
    input  logic  [3:0]       rr_rdy,
    input  logic [63:0]       rr_q,
    output logic        ddr_byte_en,
    output logic [24:0] ddr_byte_addr,
    input  logic  [7:0] ddr_byte_q,
    input  logic        ddr_byte_rdy,

    input  logic        crt_flip,
    input  logic  [3:0] h_adj,
    input  logic  [3:0] v_adj,

    output logic  [7:0] video_r,
    output logic  [7:0] video_g,
    output logic  [7:0] video_b,
    output logic        video_hs,
    output logic        video_vs,
    output logic        video_hblank,
    output logic        video_vblank,

    output logic signed [15:0] audio,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write,

    output ram_pool_pkg::pram_i_t [12:0] pr_i,
    input  ram_pool_pkg::pram_o_t [12:0] pr_o
);

localparam [24:0] BANK_BASE = 25'h030000;
localparam [24:0] SCU_BASE  = 25'h060000;

/////////////////////////////  clock enables  /////////////////////////////
logic [2:0] c7;                                             // main CPU cycle
logic [3:0] c12;                                            // 3.5 MHz
always_ff @(posedge clk) begin
    c7  <= c7 == 3'd6 ? 3'd0 : c7 + 3'd1;
    c12 <= c12 == 4'd11 ? 4'd0 : c12 + 4'd1;
    if (reset) begin c7 <= 3'd0; c12 <= 4'd0; end
end
wire [2:0] ph   = c12 >= 4'd6 ? 3'(c12 - 4'd6) : c12[2:0];  // pixel phase
wire       ce_m = c7 == 3'd0 && !pause;
wire       ce_c = c12 == 4'd0;
wire       ce_s = ce_c && !pause;
// CPU writes: any clock of three in the CPU cycle that is clear of the text (ph 0-1) and palette (ph 1-2) reads
wire       wr_t = c7 >= 3'd2 && c7 <= 3'd4;
wire       wr_m = wr_t && ph >= 3'd2;
wire       wr_p = wr_t && (ph >= 3'd3 || ph == 3'd0);
wire       wr_h = wr_t && c12 != 4'd5;                      // shared RAM: not the clock the sound CPU's data is read in
wire       wr_s = c12 == 4'd8;

/////////////////////////////  main Z80  /////////////////////////////
logic [15:0] ma;
logic  [7:0] mdo, mdi, io_q;
logic        m_mem, m_io, m_rd, m_wr, irq, vb_q;
logic  [7:0] ml, cl;                                        // LS259s: ml 2 IRQ enable, 3 flip, 4 BG RAM bank, 5 FG ROM bank, 6 display on
logic  [7:0] bank;                                          // 0: RAM at 8000-FFFF, else ROM bank
assign ma    = z80_0_o.a;
assign mdo   = z80_0_o.dout;
assign m_mem = !z80_0_o.mreq_n && z80_0_o.rfsh_n;
assign m_io  = !z80_0_o.iorq_n && z80_0_o.m1_n;
assign m_rd  = !z80_0_o.rd_n;
assign m_wr  = !z80_0_o.wr_n;
wire   io_w  = m_io && m_wr && wr_m;
wire   s_wrk = ma[15:12] == 4'h7;
wire   s_spr = ma[15:12] == 4'h8;
wire   s_pal = ma[15:12] == 4'hA;
wire   s_shr = ma[15:11] == 5'b11000;
wire   bank_ok = bank[2:0] >= 3'd2 && bank[2:0] != 3'd6;    // the other banks have no ROM
wire   bank_r  = m_mem && m_rd && ma[15] && bank != 8'd0 && bank_ok;
wire   spr_acc = m_mem && s_spr && (!m_rd || bank == 8'd0);  // from the start of the cycle, before WR
wire   vblank  = mc6845_0_o.vblank;
logic  scu_bq;                                              // sprite RAM busy, plus the clock its read data needs afterwards
wire   scu_hold = scu_o.busy || scu_bq;
always_ff @(posedge clk) scu_bq <= scu_o.busy;

always_comb begin
    z80_0_i         = '0;
    z80_0_i.reset_n = !reset;
    z80_0_i.ce      = ce_m;
    z80_0_i.wait_n  = !(bank_r && !ddr_byte_rdy) && !(spr_acc && scu_hold);
    z80_0_i.int_n   = !irq;
    z80_0_i.nmi_n   = 1'b1;
    z80_0_i.busrq_n = !dsp_o.host_halt;
    z80_0_i.di      = mdi;
end
assign rom0_a        = {1'b0, ma[14:0]};
assign ddr_byte_en   = !reset && bank_r;
assign ddr_byte_addr = BANK_BASE + {7'd0, bank[2:0] - 3'd2, ma[14:0]};

logic [15:0] tx_sx, tx_sy, bg_sx, bg_sy, fg_sx, fg_sy;
logic [15:0] tx_o, bg_o, fg_o;                              // video RAM word addresses
always_ff @(posedge clk) begin
    vb_q <= vblank;
    if (io_w) case (ma[7:0])
        8'h10: tx_sx[7:0]  <= mdo;
        8'h11: tx_sx[15:8] <= mdo;
        8'h12: tx_sy[7:0]  <= mdo;
        8'h13: tx_sy[15:8] <= mdo;
        8'h14: tx_o[7:0]   <= mdo;
        8'h15: tx_o[15:8]  <= mdo;
        8'h20: bg_sx[7:0]  <= mdo;
        8'h21: bg_sx[15:8] <= mdo;
        8'h22: bg_sy[7:0]  <= mdo;
        8'h23: bg_sy[15:8] <= mdo;
        8'h24: bg_o[7:0]   <= mdo;
        8'h25: bg_o[15:8]  <= mdo;
        8'h30: fg_sx[7:0]  <= mdo;
        8'h31: fg_sx[15:8] <= mdo;
        8'h32: fg_sy[7:0]  <= mdo;
        8'h33: fg_sy[15:8] <= mdo;
        8'h34: fg_o[7:0]   <= mdo;
        8'h35: fg_o[15:8]  <= mdo;
        8'h5A: cl[mdo[3:1]] <= mdo[0];
        8'h5C: ml[mdo[3:1]] <= mdo[0];
        8'h70: bank        <= mdo;
        default: ;
    endcase
    if (vblank && !vb_q && ml[2]) irq <= 1'b1;
    if (!ml[2]) irq <= 1'b0;
    if (reset) begin
        tx_sx <= 16'd0; tx_sy <= 16'd0; bg_sx <= 16'd0; bg_sy <= 16'd0; fg_sx <= 16'd0; fg_sy <= 16'd0;
        tx_o <= 16'd0; bg_o <= 16'd0; fg_o <= 16'd0; cl <= 8'd0; ml <= 8'd0; bank <= 8'd0; irq <= 1'b0; vb_q <= 1'b1;
    end
end

always_comb begin
    case (ma[7:0])
        8'h50:        io_q = in_ports[31:24];
        8'h52:        io_q = in_ports[39:32];
        8'h54:        io_q = in_ports[7:0];
        8'h56:        io_q = {2'b00, in_ports[13:8]};          // no third / fourth button: reads 0
        8'h58:        io_q = {vblank, in_ports[22:16]};
        8'h60, 8'h61: io_q = pr_o[7].a_q;
        8'h62, 8'h63: io_q = pr_o[5].a_q;
        8'h64, 8'h65: io_q = pr_o[6].a_q;
        default:      io_q = 8'h00;
    endcase
    if (!z80_0_o.iorq_n)      mdi = z80_0_o.m1_n ? io_q : 8'hFF;
    else if (s_wrk)           mdi = pr_o[0].a_q;
    else if (!ma[15])         mdi = rom0_d;
    else if (bank != 8'd0)    mdi = bank_ok ? ddr_byte_q : 8'hFF;
    else if (s_spr)           mdi = ma[0] ? scu_o.h_q[15:8] : scu_o.h_q[7:0];
    else if (s_pal)           mdi = pr_o[9].a_q;
    else if (s_shr)           mdi = pr_o[1].a_q;
    else                      mdi = 8'h00;
end

/////////////////////////////  DSP  /////////////////////////////
// Host accesses: 16-bit words, low byte first. One step at ph 3 and ph 5, clear of the palette reads.
logic  [1:0] ds;
logic  [7:0] d_lo;
logic        d_ack, cl0_q;
logic [15:0] d_q;
wire         d_own  = !z80_0_o.busak_n;
wire         d_go   = ph == 3'd3 || ph == 3'd5;
wire         d_wrk  = dsp_o.hb_seg == 3'b011;
wire         d_spr  = dsp_o.hb_seg == 3'b100;
wire         d_pal  = dsp_o.hb_seg == 3'b101;
wire         d_acc  = d_own && dsp_o.hb_req && !d_ack && !(d_spr && scu_hold);
wire  [11:0] d_a    = {dsp_o.hb_a[10:0], ds[0]};
wire   [7:0] d_wd   = ds[0] ? dsp_o.hb_d[15:8] : dsp_o.hb_d[7:0];
wire         d_we   = d_acc && dsp_o.hb_we && d_go && !ds[1];
always_ff @(posedge clk) begin
    d_ack <= 1'b0;
    cl0_q <= cl[0];
    if (!d_acc) ds <= 2'd0;
    else if (d_go) begin
        ds <= ds + 2'd1;
        if (ds == 2'd0) begin
            d_lo <= d_wrk ? pr_o[0].a_q : pr_o[9].a_q;
        end else begin
            d_ack <= 1'b1;
            ds    <= 2'd0;
            d_q   <= d_spr ? scu_o.h_q : d_wrk ? {pr_o[0].a_q, d_lo} : d_pal ? {pr_o[9].a_q, d_lo} : 16'd0;
        end
    end
    if (reset) begin ds <= 2'd0; cl0_q <= 1'b1; end         // 1: the first clock after reset stops the DSP
end
always_comb begin
    dsp_i          = '0;
    dsp_i.rst      = reset;
    dsp_i.ce       = ce_s;
    dsp_i.on_we    = cl[0] != cl0_q;
    dsp_i.on       = cl[0];
    dsp_i.exec_seg = 3'b011;
    dsp_i.hb_q     = d_q;
    dsp_i.hb_ack   = d_ack;
end

/////////////////////////////  sprite chip  /////////////////////////////
logic        s_ls, s_half, s_clr;
logic        cp_pend;                                       // the vblank copy waits until no sprite RAM access is under way
wire         cp_go = cp_pend && !spr_acc && !(dsp_o.hb_req && d_spr);
always_ff @(posedge clk) begin
    if (vblank && !vb_q) cp_pend <= 1'b1;
    else if (cp_go)      cp_pend <= 1'b0;
    if (reset) cp_pend <= 1'b0;
end
logic  [8:0] s_ly;
always_comb begin
    scu_i        = '0;
    scu_i.rst    = reset;
    scu_i.h_a    = d_own ? dsp_o.hb_a[10:0] : ma[11:1];
    scu_i.h_d    = d_own ? dsp_o.hb_d : {mdo, mdo};
    scu_i.h_we   = d_own ? {2{d_we && d_spr}} : {2{m_mem && m_wr && wr_m && s_spr && !scu_o.busy}} & {ma[0], !ma[0]};
    scu_i.copy   = cp_go;
    scu_i.ha_q   = {pr_o[4].a_q, pr_o[3].a_q};
    scu_i.ra_q   = {pr_o[4].b_q, pr_o[3].b_q};
    scu_i.xofs   = 6'd32;
    scu_i.xofs_f = 6'd14;
    scu_i.base   = SCU_BASE;
    scu_i.ls     = s_ls;
    scu_i.ly     = s_ly;
    scu_i.rr_gnt = rr_gnt[0];
    scu_i.rr_rdy = rr_rdy[0];
    scu_i.rr_q   = rr_q;
    scu_i.lb_q   = pr_o[11].a_q[6];
end

/////////////////////////////  sound Z80  /////////////////////////////
logic [15:0] sa;
logic  [7:0] sdo;
wire         x_mem = !z80_1_o.mreq_n && z80_1_o.rfsh_n;
wire         x_io  = !z80_1_o.iorq_n && z80_1_o.m1_n;
wire         x_ym  = x_io && sa[7:1] == 7'd0;
wire         x_shr = sa[15:11] == 5'b11000;                 // C000-C7FF
wire         x_ram = sa[15:11] == 5'b11001;                 // C800-CFFF
wire         x_low = sa[15:7]  == 9'b1000_0000_0;           // 8000-807F
wire         x_we  = x_mem && !z80_1_o.wr_n && wr_s;
assign sa  = z80_1_o.a;
assign sdo = z80_1_o.dout;
assign rom1_a = sa[14:0];
always_comb begin
    z80_1_i         = '0;
    z80_1_i.reset_n = !reset;
    z80_1_i.ce      = c12 == 4'd6 && !pause;
    z80_1_i.wait_n  = 1'b1;
    z80_1_i.int_n   = ym3526_0_o.irq_n;
    z80_1_i.nmi_n   = 1'b1;
    z80_1_i.busrq_n = 1'b1;
    z80_1_i.di      = !z80_1_o.iorq_n ? (x_ym ? ym3526_0_o.dout : 8'hFF) :
                      !sa[15] ? rom1_d : x_shr ? pr_o[1].b_q : (x_ram || x_low) ? pr_o[2].a_q : 8'h00;

    ym3526_0_i      = '0;
    ym3526_0_i.rst  = reset;
    ym3526_0_i.ce   = ce_s;
    ym3526_0_i.cs_n = !x_ym;
    ym3526_0_i.we_n = z80_1_o.wr_n;
    ym3526_0_i.rd_n = z80_1_o.rd_n;
    ym3526_0_i.a0   = sa[0];
    ym3526_0_i.din  = sdo;
    ym3526_0_i.ic_n = 1'b1;
    ym3526_0_i.opl2 = 1'b1;
end
assign audio = ym3526_0_o.snd;

/////////////////////////////  video  /////////////////////////////
always_comb begin
    mc6845_0_i         = '0;
    mc6845_0_i.reset_n = !reset;
    mc6845_0_i.clken   = ce_c;
    mc6845_0_i.enable  = io_w && (ma[7:0] == 8'h00 || ma[7:0] == 8'h02);
    mc6845_0_i.r_nw    = 1'b0;
    mc6845_0_i.rs      = ma[1];
    mc6845_0_i.di      = mdo;
end

logic [13:0] bg_a, ch2_a;
logic [12:0] fg_a;
logic [11:0] tx_a, pal_a;
logic  [9:0] lb_wa, lf_wa, l_ra;
logic  [7:0] lb_wd, lf_wd;
logic        lb_we, lf_we;
logic  [1:0]       v_req;
logic  [1:0][24:0] v_addr;

wd_video video
(
    .clk(clk), .reset(reset), .ph(ph), .cpu_wr(wr_t), .c_hblank(mc6845_0_o.hblank), .c_vblank(vblank),
    .display_on(ml[6]), .game_flip(ml[3]), .crt_flip(crt_flip), .bg_bank(ml[4]), .fg_bank(ml[5]),
    .bg_sx(bg_sx), .bg_sy(bg_sy), .fg_sx(fg_sx), .fg_sy(fg_sy), .tx_sx(tx_sx), .tx_sy(tx_sy),
    .bg_a(bg_a), .bg_q(pr_o[5].b_q), .fg_a(fg_a), .fg_q(pr_o[6].b_q), .tx_a(tx_a), .tx_q(pr_o[7].b_q),
    .pal_a(pal_a), .pal_q(pr_o[9].b_q), .ch_a(rom5_a), .ch_d(rom5_d), .ch2_a(ch2_a), .ch2_d(rom3_d),
    .lb_wa(lb_wa), .lb_wd(lb_wd), .lb_we(lb_we), .lf_wa(lf_wa), .lf_wd(lf_wd), .lf_we(lf_we),
    .l_ra(l_ra), .lb_q(pr_o[8].b_q), .lf_q(pr_o[12].b_q),
    .s_ls(s_ls), .s_ly(s_ly), .s_half(s_half), .s_q({pr_o[11].b_q, pr_o[10].b_q}), .s_clr(s_clr),
    .rr_req(v_req), .rr_addr(v_addr), .rr_gnt(rr_gnt[2:1]), .rr_rdy(rr_rdy[2:1]), .rr_q(rr_q),
    .ce_pix(ce_pix), .video_r(video_r), .video_g(video_g), .video_b(video_b),
    .video_hblank(video_hblank), .video_vblank(video_vblank)
);
assign rom3_a  = {1'b0, ch2_a};
assign rr_req  = {1'b0, v_req, scu_o.rr_req};
assign rr_addr = {25'd0, v_addr, scu_o.rr_addr};

crtc_sync #(.HS(33)) sync
(
    .clk(clk), .reset(reset), .ce_pix(ph == 3'd5), .hblank(mc6845_0_o.hblank), .vblank(vblank), .hs_in(mc6845_0_o.hsync),
    .vs_in(mc6845_0_o.vsync), .h_adj(h_adj), .v_adj(v_adj), .hs(video_hs), .vs(video_vs)
);

/////////////////////////////  RAM pool  /////////////////////////////
wire m_we = m_mem && m_wr;
assign hs_data_out = pr_o[0].b_q;
always_comb begin
    pr_i = '0;
    pr_i[0].a_addr = {4'd0, d_own ? d_a : ma[11:0]};
    pr_i[0].a_d    = d_own ? d_wd : mdo;
    pr_i[0].a_we   = d_own ? d_we && d_wrk : m_we && wr_m && s_wrk;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};  pr_i[0].b_d = hs_data_in;  pr_i[0].b_we = hs_write;
    pr_i[1].a_addr = {5'd0, ma[10:0]};  pr_i[1].a_d = mdo;  pr_i[1].a_we = m_we && wr_h && s_shr;
    pr_i[1].b_addr = {5'd0, sa[10:0]};  pr_i[1].b_d = sdo;  pr_i[1].b_we = x_we && x_shr;
    pr_i[2].a_addr = {4'd0, x_low, sa[10:0]};  pr_i[2].a_d = sdo;  pr_i[2].a_we = x_we && (x_ram || x_low);
    pr_i[3].a_addr = {4'd0, scu_o.ha_a};  pr_i[3].a_d = scu_o.ha_d[7:0];   pr_i[3].a_we = scu_o.ha_we[0];
    pr_i[4].a_addr = {4'd0, scu_o.ha_a};  pr_i[4].a_d = scu_o.ha_d[15:8];  pr_i[4].a_we = scu_o.ha_we[1];
    pr_i[3].b_addr = {4'd0, scu_o.ra_a};
    pr_i[4].b_addr = {4'd0, scu_o.ra_a};
    pr_i[5].a_addr = {2'd0, ml[4], bg_o[11:0], ma[0]};  pr_i[5].a_d = mdo;  pr_i[5].a_we = io_w && ma[7:1] == 7'h31;
    pr_i[5].b_addr = {2'd0, bg_a};
    pr_i[6].a_addr = {3'd0, fg_o[11:0], ma[0]};         pr_i[6].a_d = mdo;  pr_i[6].a_we = io_w && ma[7:1] == 7'h32;
    pr_i[6].b_addr = {3'd0, fg_a};
    pr_i[7].a_addr = {4'd0, tx_o[10:0], ma[0]};         pr_i[7].a_d = mdo;  pr_i[7].a_we = io_w && ma[7:1] == 7'h30;
    pr_i[7].b_addr = {4'd0, tx_a};
    pr_i[8].a_addr = {6'd0, lb_wa};  pr_i[8].a_d = lb_wd;  pr_i[8].a_we = lb_we;
    pr_i[8].b_addr = {6'd0, l_ra};
    pr_i[9].a_addr = {4'd0, d_own ? d_a : ma[11:0]};
    pr_i[9].a_d    = d_own ? d_wd : mdo;
    pr_i[9].a_we   = d_own ? d_we && d_pal : m_we && wr_p && s_pal;
    pr_i[9].b_addr = {4'd0, pal_a};
    pr_i[10].a_addr = {6'd0, s_half, scu_o.lb_a};  pr_i[10].a_d = scu_o.lb_d[7:0];           pr_i[10].a_we = scu_o.lb_we;
    pr_i[11].a_addr = {6'd0, s_half, scu_o.lb_a};  pr_i[11].a_d = {1'b0, scu_o.lb_d[14:8]};  pr_i[11].a_we = scu_o.lb_we;
    pr_i[10].b_addr = {6'd0, l_ra};  pr_i[10].b_we = s_clr;
    pr_i[11].b_addr = {6'd0, l_ra};  pr_i[11].b_we = s_clr;
    pr_i[12].a_addr = {6'd0, lf_wa};  pr_i[12].a_d = lf_wd;  pr_i[12].a_we = lf_we;
    pr_i[12].b_addr = {6'd0, l_ra};
end

endmodule
