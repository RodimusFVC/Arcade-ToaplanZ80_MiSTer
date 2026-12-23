//============================================================================
//  slapfight_board - Performan (pf, variant 1), Tiger-Heli, Alcon / Slap Fight, Guardian / Get Star (variant 2)
//  Copyright (C) 2026 Rodimus
//
//  Based on MAME slapfght.cpp, slapfght_m.cpp (K.Wilkins, Stephane Humbert, BSD-3-Clause)
//  Based on MAME taito68705.cpp (David Haywood, Vas Crabb, BSD-3-Clause)
//
//  36 MHz crystal: main Z80 6 MHz, sound Z80 3 MHz, 68705 3 MHz, 2 x AY-3-8910 1.5 MHz, 6 MHz pixels. clk = 48 MHz.
//  Performan: 16 MHz crystal, main 4 MHz, sound 2 MHz, AYs 2 MHz, 5.33 MHz pixels; its tile RAM uses blocks 7 / 8.
//
//  sub (game-ID byte 64): 0 tigerh  1 tigerhb1  2 tigerhb2  3 slapfigh  4 slapfigha  5 slapfighb1  6 slapfighb2
//                         7 getstarb1  8 getstarb2  9 tigerhb4
//  RAM pool blocks: 0 work  1 shared with sound  2 sound RAM  3 sprite RAM  4 sprite buffer  5 / 6 tile code / attribute
//                   7 / 8 text code / attribute  10 sprite line buffer  11 tile line buffer
//============================================================================

module slapfight_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic        pf,
    input  logic  [3:0] sub,
    output logic        ce_pix,

    input  logic [47:0] in_ports,

    output chip_pool_pkg::z80r_i_t z80_0_i,
    input  chip_pool_pkg::z80r_o_t z80_0_o,
    output chip_pool_pkg::z80r_i_t z80_1_i,
    input  chip_pool_pkg::z80r_o_t z80_1_o,
    output chip_pool_pkg::ay8910_i_t ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_0_o,
    output chip_pool_pkg::ay8910_i_t ay8910_1_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_1_o,
    output chip_pool_pkg::mc68705p3_i_t mc68705p3_0_i,
    input  chip_pool_pkg::mc68705p3_o_t mc68705p3_0_o,

    output logic [15:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [14:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [14:0] rom2_a,
    input  logic  [7:0] rom2_d,
    output logic [14:0] rom3_a,
    input  logic  [7:0] rom3_d,
    output logic [14:0] rom4_a,
    input  logic  [7:0] rom4_d,

    output logic  [3:0]       rr_req,
    output logic  [3:0][24:0] rr_addr,
    input  logic  [3:0]       rr_gnt,
    input  logic  [3:0]       rr_rdy,
    input  logic [63:0]       rr_q,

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

wire is_tiger = !pf && (sub < 4'd3 || sub == 4'd9);
wire has_mcu  = (sub == 4'd0 && !pf) || sub == 4'd3 || sub == 4'd4;

/////////////////////////////  clock enables  /////////////////////////////
// CPU writes reach the RAMs in one or two clocks of the CPU cycle, away from every read that counts (the other CPU's
// sample clock, the text read at ph 0; the renderers skip cpu_wr clocks).
logic [4:0] div;                                            // 0-31, pf 0-23
logic [3:0] ph9;
always_ff @(posedge clk) begin
    div <= (pf && div == 5'd23) ? 5'd0 : div + 5'd1;
    ph9 <= ph9 == 4'd8 ? 4'd0 : ph9 + 4'd1;
    if (reset) begin div <= 5'd0; ph9 <= 4'd0; end
end
wire [3:0] ph     = pf ? ph9 : {1'b0, div[2:0]};
wire [3:0] cd     = !pf ? {1'b0, div[2:0]} : div >= 5'd12 ? 4'(div - 5'd12) : div[3:0];   // main CPU cycle
wire       ce_m   = cd == 4'd0 && !pause;                                           // 6 MHz, pf 4 MHz
wire       ce_s   = (pf ? div == 5'd8 : div[3:0] == 4'd4) && !pause;                // 3 MHz, pf 2 MHz
wire       ce_mcu = div[3:0] == 4'd12 && !pause;                                    // 3 MHz
wire       ce_ay  = div == 5'd0 && !pause;                                          // 1.5 MHz, pf 2 MHz
wire       wr_m   = pf ? (cd == 4'd2 || cd == 4'd3) && ph9 != 4'd0 : cd == 4'd2;
wire       wr_s   = pf ? div == 5'd18 : div[2:0] == 3'd6;

/////////////////////////////  main Z80  /////////////////////////////
logic [15:0] ma;
logic  [7:0] mdo, mdi;
logic        m_mem, m_io, m_rd, m_wr;
assign ma    = z80_0_o.a;
assign mdo   = z80_0_o.dout;
assign m_mem = !z80_0_o.mreq_n && z80_0_o.rfsh_n;
assign m_io  = !z80_0_o.iorq_n && z80_0_o.m1_n;
assign m_rd  = !z80_0_o.rd_n;
assign m_wr  = !z80_0_o.wr_n;

logic irq_m;
always_comb begin
    z80_0_i         = '0;
    z80_0_i.reset_n = !reset;
    z80_0_i.ce      = ce_m;
    z80_0_i.wait_n  = 1'b1;
    z80_0_i.int_n   = !irq_m;
    z80_0_i.nmi_n   = 1'b1;
    z80_0_i.busrq_n = 1'b1;
    z80_0_i.di      = mdi;
end

logic  [6:0] latch;                                         // LS259: 0 sound run, 1 flip off, 3 IRQ enable, 4 ROM bank, 6 pf palette bank
wire         latch_w = m_io && m_wr && wr_m && ma[7:4] == 4'd0;
wire         sel_e8  = !pf && ma[15:11] == 5'b11101;        // E800-EFFF
wire         sel_reg = sel_e8 && ma[10:2] == 9'd0;          // E800-E803
wire         sel_prt = sel_reg && ma[1:0] == 2'd3;          // E803

// RAM selects: 0 work, 1 shared, 3 sprites, 5 / 6 tiles, 7 / 8 text (pf: tiles)
logic  [8:0] msel;
always_comb begin
    msel = 9'd0;
    if (pf) case (ma[15:11])
        5'b10000: msel[0] = 1'b1;
        5'b10001: msel[1] = 1'b1;
        5'b10010: msel[7] = 1'b1;
        5'b10011: msel[8] = 1'b1;
        5'b10100: msel[3] = 1'b1;
        default: ;
    endcase else case (ma[15:11])
        5'b11000: msel[0] = 1'b1;
        5'b11001: msel[1] = 1'b1;
        5'b11010: msel[5] = 1'b1;
        5'b11011: msel[6] = 1'b1;
        5'b11100: msel[3] = 1'b1;
        5'b11110: msel[7] = 1'b1;
        5'b11111: msel[8] = 1'b1;
        default: ;
    endcase
end

logic [15:0] scroll_x;
logic  [7:0] scroll_y;
logic        vblank, vblank_start;

always_ff @(posedge clk) begin
    if (latch_w && ma[3:1] != 3'd7) latch[ma[3:1]] <= ma[0];
    if (reset) latch <= 7'd0;

    if (vblank_start && latch[3]) irq_m <= 1'b1;
    if (reset || !latch[3])       irq_m <= 1'b0;
end

assign rom0_a = {ma[15], ma[15] ? ma[14] | (latch[4] & !is_tiger) : ma[14], ma[13:0]};
assign rom2_a = {3'b010, ma[11:0]};

// 68705 (Taito interface): each side has a data latch and a "full" flag
logic  [7:0] host_latch, mcu_latch, pa_pins, pb_pins, pb_was, pa_was;
logic        host_flag, mcu_flag;
wire         prt_w  = m_mem && m_wr && sel_prt && wr_m;
wire         prt_r  = m_mem && m_rd && sel_prt;
logic        prt_r_was;

assign pb_pins = mc68705p3_0_o.pb_out | ~mc68705p3_0_o.pb_ddr;
assign pa_pins = mc68705p3_0_o.pa_out & (pb_pins[1] ? 8'hFF : host_latch);

always_ff @(posedge clk) begin
    pb_was    <= pb_pins;
    pa_was    <= pa_pins;
    prt_r_was <= prt_r;
    if (pb_pins[1] && !pb_was[1]) host_flag <= 1'b0;        // PB1 rising: MCU has taken the byte
    if (prt_r_was && !prt_r)      mcu_flag  <= 1'b0;
    if (!pb_pins[2] && pb_was[2]) begin                     // PB2 falling: byte for the Z80
        mcu_flag  <= 1'b1;
        mcu_latch <= pa_was;
    end
    if (prt_w) begin
        host_latch <= mdo;
        host_flag  <= 1'b1;
    end
    if (reset) begin
        host_flag <= 1'b0; mcu_flag <= 1'b0; host_latch <= 8'hFF; mcu_latch <= 8'hFF;
        pb_was <= 8'hFF; prt_r_was <= 1'b0;
    end
end

always_comb begin
    mc68705p3_0_i       = '0;
    mc68705p3_0_i.reset = reset || !has_mcu;
    mc68705p3_0_i.ce_4m = ce_mcu;
    mc68705p3_0_i.irq_n = !host_flag;
    mc68705p3_0_i.pa_in = pb_pins[1] ? 8'hFF : host_latch;
    mc68705p3_0_i.pb_in = 8'hFF;
    mc68705p3_0_i.pc_in = {6'h3F, !mcu_flag ^ is_tiger, host_flag ^ is_tiger};
    mc68705p3_0_i.pd_in = 8'hFF;
    mc68705p3_0_i.an_in = '1;
end

// Scroll: CPU registers, or PB3 / PB4 of the MCU (Slap Fight)
always_ff @(posedge clk) begin
    if (m_mem && m_wr && wr_m && sel_reg)
        case (ma[1:0])
            2'd0: if (sub == 4'd6) scroll_x[15:8] <= mdo; else scroll_x[7:0] <= mdo;
            2'd1: if (sub != 4'd6) scroll_x[15:8] <= mdo;
            2'd2: scroll_y <= mdo;
            2'd3: if (sub == 4'd6) scroll_x[7:0] <= mdo;
        endcase
    if (sub == 4'd3 || sub == 4'd4) begin
        if (!pb_pins[3] && pb_was[3]) scroll_x[7:0]  <= pa_was;
        if (!pb_pins[4] && pb_was[4]) scroll_x[15:8] <= pa_was;
    end
    if (reset) begin scroll_x <= 16'd0; scroll_y <= 8'd0; end
end

wire game_flip = (is_tiger || pf || sub == 4'd4) ? !latch[1] : sub == 4'd3 ? !pb_pins[7] : 1'b0;

// Bootleg protection. tigerhb1: hardware test 73 -> 83. tigerhb4: always ready, E803 reads back the last byte written
// (the program expects 73 -> 73; the 68705 program dumped with it answers 83, so that chip stays in reset). Get Star bootlegs: the program loops on port 0 / E803 until it
// has seen a fixed series of values, so a value stepped by each read answers it.
logic  [7:0] prot_cmd, prot_q;
logic  [1:0] st_step, pr_step;
logic  [7:0] st_q;
logic        st_r_was;
wire         st_r = m_io && m_rd && ma[7:0] == 8'd0;
always_ff @(posedge clk) begin
    if (prt_w) prot_cmd <= mdo;
    st_r_was <= st_r;
    if (st_r_was && !st_r) st_step <= (sub == 4'd8 && st_step == 2'd2) ? 2'd0 : st_step + 2'd1;
    if (!z80_0_o.m1_n && m_mem && ma == 16'h056E) pr_step <= 2'd0;
    else if (prt_r_was && !prt_r)                 pr_step <= pr_step + 2'd1;
    if (reset) begin prot_cmd <= 8'd0; st_step <= 2'd0; pr_step <= 2'd0; st_r_was <= 1'b0; end
end
always_comb begin
    case (sub)
        4'd7:    st_q = {5'd0, st_step == 2'd1 || st_step == 2'd3, st_step == 2'd1 || st_step == 2'd2, 1'b0};  // 0 6 2 4
        4'd9:    st_q = {5'd0, 1'b0, 1'b1, vblank};
        4'd8:    st_q = st_step == 2'd0 ? 8'hC7 : st_step == 2'd1 ? 8'h55 : 8'h00;
        default: st_q = has_mcu ? {5'd0, !mcu_flag, !host_flag, vblank} : {7'd0, vblank};
    endcase
    case (sub)
        4'd9:    prot_q = prot_cmd;
        4'd1:    prot_q = prot_cmd == 8'h73 ? 8'h83 : 8'h00;
        4'd8:    prot_q = pr_step == 2'd0 ? 8'h00 : pr_step == 2'd1 ? 8'h01 : 8'h53;
        default: prot_q = has_mcu ? mcu_latch : 8'h00;
    endcase
end

always_comb begin
    mdi = 8'h00;
    if (!z80_0_o.iorq_n) mdi = !z80_0_o.m1_n ? 8'hFF : st_q;
    else if (msel[0]) mdi = pr_o[0].a_q;
    else if (msel[1]) mdi = pr_o[1].a_q;
    else if (msel[3]) mdi = pr_o[3].a_q;
    else if (msel[5]) mdi = pr_o[5].a_q;
    else if (msel[6]) mdi = pr_o[6].a_q;
    else if (msel[7]) mdi = pr_o[7].a_q;
    else if (msel[8]) mdi = pr_o[8].a_q;
    else if (sel_e8)  mdi = sel_prt ? prot_q : (sub == 4'd6 && ma[10]) ? rom2_d : 8'h00;
    else if (pf)      mdi = ma[15] ? 8'h00 : rom0_d;
    else              mdi = (sub == 4'd7 && ma == 16'h6D56) ? 8'hC3 : rom0_d;       // getstarb1: ROM test fails on the known dump
end

/////////////////////////////  sound Z80  /////////////////////////////
logic [15:0] sa;
logic  [7:0] sdo;
logic        s_mem, s_rd, s_wr, nmi_en;
logic [18:0] nmi_cnt;
logic  [6:0] nmi_low;
wire         snd_reset = reset || !latch[0];
wire  [18:0] nmi_top   = pf ? 19'd199999 : is_tiger ? 19'd133332 : 19'd266666;   // music tempo: 240 / 360 / 180 Hz
assign sa    = z80_1_o.a;
assign sdo   = z80_1_o.dout;
assign s_mem = !z80_1_o.mreq_n && z80_1_o.rfsh_n;
assign s_rd  = !z80_1_o.rd_n;
assign s_wr  = !z80_1_o.wr_n;

wire sel_a0 = sa[15:8] == 8'hA0;
wire s_ay0  = s_mem && sel_a0 && sa[7:4] == 4'h8 && sa[3:2] == 2'd0;
wire s_shr  = sa[15:11] == (pf ? 5'b10001 : 5'b11001);       // RAM shared with the main CPU
wire s_ram  = !pf && sa[15:12] >= 4'hD;
wire s_ay1  = s_mem && sel_a0 && sa[7:4] == 4'h9 && sa[3:2] == 2'd0;

always_ff @(posedge clk) begin
    if (!pause) begin
        nmi_cnt <= nmi_cnt == nmi_top ? 19'd0 : nmi_cnt + 19'd1;
        if (nmi_cnt == nmi_top && nmi_en) nmi_low <= 7'd127;
        else if (nmi_low != 7'd0)         nmi_low <= nmi_low - 7'd1;
    end
    if (s_mem && s_wr && wr_s && sa[15:5] == 11'b1010_0000_111 && sa[3:0] == 4'd0) nmi_en <= !sa[4];
    if (snd_reset) begin nmi_en <= 1'b0; nmi_low <= 7'd0; end
    if (reset) nmi_cnt <= 19'd0;
end

always_comb begin
    z80_1_i         = '0;
    z80_1_i.reset_n = !snd_reset;
    z80_1_i.ce      = ce_s;
    z80_1_i.wait_n  = 1'b1;
    z80_1_i.int_n   = 1'b1;
    z80_1_i.nmi_n   = nmi_low == 7'd0;
    z80_1_i.busrq_n = 1'b1;
    z80_1_i.di      = sa[15:13] == 3'd0           ? rom1_d :
                      s_shr                       ? pr_o[1].b_q :
                      s_ram                       ? pr_o[2].a_q :
                      (sel_a0 && sa[4])           ? ay8910_1_o.dout :
                      sel_a0                      ? ay8910_0_o.dout : 8'h00;
end
assign rom1_a = {2'b00, sa[12:0]};

always_comb begin
    ay8910_0_i        = '0;
    ay8910_0_i.rst    = reset;
    ay8910_0_i.ce     = ce_ay;
    ay8910_0_i.sel    = 1'b1;
    ay8910_0_i.bc2    = 1'b1;
    ay8910_0_i.din    = sdo;
    ay8910_0_i.bdir   = s_ay0 && s_wr && !sa[0];
    ay8910_0_i.bc1    = s_ay0 && ((s_wr && sa[1:0] == 2'd0) || (s_rd && sa[1:0] == 2'd1));
    ay8910_0_i.ioa_in = in_ports[7:0];
    ay8910_0_i.iob_in = in_ports[15:8];
    ay8910_1_i        = '0;
    ay8910_1_i.rst    = reset;
    ay8910_1_i.ce     = ce_ay;
    ay8910_1_i.sel    = 1'b1;
    ay8910_1_i.bc2    = 1'b1;
    ay8910_1_i.din    = sdo;
    ay8910_1_i.bdir   = s_ay1 && s_wr && !sa[0];
    ay8910_1_i.bc1    = s_ay1 && ((s_wr && sa[1:0] == 2'd0) || (s_rd && sa[1:0] == 2'd1));
    ay8910_1_i.ioa_in = in_ports[23:16];
    ay8910_1_i.iob_in = in_ports[31:24];
end

// Both chips at 0.25 into one speaker, DC removed (well under 1 Hz), clipped to 16 bits
logic        [9:0] dc_div;
logic signed [18:0] ay_sum;
logic signed [16:0] ay_dc;
always_ff @(posedge clk) begin
    dc_div <= dc_div + 10'd1;
    ay_sum <= $signed(ay8910_0_o.mix) + $signed(ay8910_1_o.mix);
    audio  <= ay_dc > 17'sd32767 ? 16'sd32767 : ay_dc < -17'sd32768 ? 16'sh8000 : ay_dc[15:0];
end
dc_block #(.DW(17), .K(13)) dc (.clk(clk), .cen(dc_div == 10'd0), .rst(reset), .din(ay_sum[18:2]), .dout(ay_dc));

/////////////////////////////  video  /////////////////////////////
logic [10:0] bg_a, tx_a, spr_a, buf_wa, buf_ra;
logic  [7:0] buf_wd, ls_wd, lb_wd;
logic        buf_we, ls_we, ls_clr, lb_we, lb_clr;
logic  [9:0] ls_wa, ls_ra, lb_wa, lb_ra;
logic  [1:0]       v_req;
logic  [1:0][24:0] v_addr;

sf_video video
(
    .clk(clk), .reset(reset), .pf(pf), .ph(ph), .cpu_wr(wr_m), .pal_bank(latch[6]),
    .big_gfx(!is_tiger && !pf), .game_flip(game_flip), .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .scroll_x(scroll_x), .scroll_y(scroll_y), .vblank(vblank), .vblank_start(vblank_start),
    .bg_a(bg_a), .bg_code(pr_o[5].b_q), .bg_attr(pr_o[6].b_q),
    .tx_a(tx_a), .tx_code(pr_o[7].b_q), .tx_attr(pr_o[8].b_q),
    .spr_a(spr_a), .spr_q(pr_o[3].b_q),
    .buf_wa(buf_wa), .buf_wd(buf_wd), .buf_we(buf_we), .buf_ra(buf_ra), .buf_q(pr_o[4].b_q),
    .ls_wa(ls_wa), .ls_wd(ls_wd), .ls_we(ls_we), .ls_ra(ls_ra), .ls_clr(ls_clr), .ls_q(pr_o[10].b_q),
    .lb_wa(lb_wa), .lb_wd(lb_wd), .lb_we(lb_we), .lb_ra(lb_ra), .lb_clr(lb_clr), .lb_q(pr_o[11].b_q),
    .tx_rom_a(rom3_a), .tx_rom_d(rom3_d), .prom_a(rom4_a), .prom_d(rom4_d),
    .rr_req(v_req), .rr_addr(v_addr), .rr_gnt(rr_gnt[1:0]), .rr_rdy(rr_rdy[1:0]), .rr_q(rr_q),
    .ce_pix(ce_pix), .video_r(video_r), .video_g(video_g), .video_b(video_b),
    .video_hs(video_hs), .video_vs(video_vs), .video_hblank(video_hblank), .video_vblank(video_vblank)
);
assign rr_req  = {2'b00, v_req};
assign rr_addr = {50'd0, v_addr};

/////////////////////////////  RAM pool  /////////////////////////////
wire m_we = m_mem && m_wr && wr_m;
wire s_we = s_mem && s_wr && wr_s;
assign hs_data_out = pr_o[0].b_q;

always_comb begin
    pr_i = '0;
    pr_i[0].a_addr = {5'd0, ma[10:0]};  pr_i[0].a_d = mdo;  pr_i[0].a_we = m_we && msel[0];
    pr_i[0].b_addr = {5'd0, hs_address[10:0]};  pr_i[0].b_d = hs_data_in;  pr_i[0].b_we = hs_write;
    pr_i[1].a_addr = {5'd0, ma[10:0]};  pr_i[1].a_d = mdo;  pr_i[1].a_we = m_we && msel[1];
    pr_i[1].b_addr = {5'd0, sa[10:0]};  pr_i[1].b_d = sdo;  pr_i[1].b_we = s_we && s_shr;
    pr_i[2].a_addr = {2'd0, sa[13:0]};  pr_i[2].a_d = sdo;  pr_i[2].a_we = s_we && s_ram;
    pr_i[3].a_addr = {5'd0, ma[10:0]};  pr_i[3].a_d = mdo;  pr_i[3].a_we = m_we && msel[3];
    pr_i[3].b_addr = {5'd0, spr_a};
    pr_i[4].a_addr = {5'd0, buf_wa};    pr_i[4].a_d = buf_wd;  pr_i[4].a_we = buf_we;
    pr_i[4].b_addr = {5'd0, buf_ra};
    pr_i[5].a_addr = {5'd0, ma[10:0]};  pr_i[5].a_d = mdo;  pr_i[5].a_we = m_we && msel[5];
    pr_i[5].b_addr = {5'd0, bg_a};
    pr_i[6].a_addr = {5'd0, ma[10:0]};  pr_i[6].a_d = mdo;  pr_i[6].a_we = m_we && msel[6];
    pr_i[6].b_addr = {5'd0, bg_a};
    pr_i[7].a_addr = {5'd0, ma[10:0]};  pr_i[7].a_d = mdo;  pr_i[7].a_we = m_we && msel[7];
    pr_i[7].b_addr = {5'd0, tx_a};
    pr_i[8].a_addr = {5'd0, ma[10:0]};  pr_i[8].a_d = mdo;  pr_i[8].a_we = m_we && msel[8];
    pr_i[8].b_addr = {5'd0, tx_a};
    pr_i[10].a_addr = {6'd0, ls_wa};    pr_i[10].a_d = ls_wd;  pr_i[10].a_we = ls_we;
    pr_i[10].b_addr = {6'd0, ls_ra};    pr_i[10].b_d = 8'd0;   pr_i[10].b_we = ls_clr;
    pr_i[11].a_addr = {6'd0, lb_wa};    pr_i[11].a_d = lb_wd;  pr_i[11].a_we = lb_we;
    pr_i[11].b_addr = {6'd0, lb_ra};    pr_i[11].b_d = 8'd0;   pr_i[11].b_we = lb_clr;
end

endmodule
