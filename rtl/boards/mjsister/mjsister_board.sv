//============================================================================
//  mjsister_board - Mahjong Sisters (Toaplan 1986, variant 4)
//  Copyright (C) 2026 Rodimus
//
//  Based on MAME mjsister.cpp (Tomasz Slanina, David Haywood, BSD-3-Clause)
//
//  12 MHz crystal: Z80 6 MHz, HD6845S 3 MHz (one character = 2 pixels), AY-3-8910 1.5 MHz, 8-bit DAC fed from sample ROM
//  at 11.7 kHz, 6 MHz pixels. Two 4-bit bitmaps, 256 x 240, 32K each. clk = 48 MHz.
//
//  Video RAM = idle ROM blocks: background in block A 8000-FFFF (CPU rom0 port, renderer rom5), foreground in block B
//  (CPU rom2 port, renderer rom1). Program banks and samples come from DDR3 through the byte port. RAM pool: 0 work.
//============================================================================

module mjsister_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    output logic        ce_pix,

    input  logic [47:0] in_ports,           // IN0, DSW1, pad (bit 0: start, active low)
    input  logic [28:0] mj_keys,            // ctl_mahjong

    output chip_pool_pkg::z80r_i_t z80_0_i,
    input  chip_pool_pkg::z80r_o_t z80_0_o,
    output chip_pool_pkg::ay8910_i_t ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_0_o,
    output chip_pool_pkg::mc6845_i_t mc6845_0_i,
    input  chip_pool_pkg::mc6845_o_t mc6845_0_o,

    output logic [15:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [14:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [14:0] rom2_a,
    output logic [14:0] rom4_a,
    input  logic  [7:0] rom4_d,
    output logic [14:0] rom5_a,
    input  logic  [7:0] rom5_d,
    output logic        rom0_we,
    output logic        rom2_we,
    output logic  [7:0] rom_wd,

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
localparam [24:0] SMP_BASE  = 25'h060000;

/////////////////////////////  clock enables  /////////////////////////////
logic [4:0] div;
always_ff @(posedge clk) div <= reset ? 5'd0 : div + 5'd1;
wire [2:0] ph      = div[2:0];
wire       ce_m    = ph == 3'd0 && !pause;                  // 6 MHz
wire       ce_ay   = div == 5'd0 && !pause;                 // 1.5 MHz
wire       ce_char = div[3:0] == 4'd0;                      // 3 MHz
wire       wr_t    = ph == 3'd2;                            // CPU writes: one clock, away from the renderer's sample

/////////////////////////////  Z80  /////////////////////////////
logic [15:0] ma;
logic  [7:0] mdo, mdi, io_q;
logic        m_mem, m_io, m_rd, m_wr, irq, irq_tick;
logic [18:0] irq_cnt;
logic  [7:0] l1;                                            // LS259: 0 ROM bank high, 1 flip, 2-4 colours, 5 video on, 6 IRQ on, 7 VRAM bank
logic  [7:0] l2;                                            // LS259: 2 coin counter, 5 sample bank, 6 ROM bank low
logic  [5:0] key_sel;
assign ma    = z80_0_o.a;
assign mdo   = z80_0_o.dout;
assign m_mem = !z80_0_o.mreq_n && z80_0_o.rfsh_n;
assign m_io  = !z80_0_o.iorq_n && z80_0_o.m1_n;
assign m_rd  = !z80_0_o.rd_n;
assign m_wr  = !z80_0_o.wr_n;
wire   io_w   = m_io && m_wr && wr_t;
wire   mem_w  = m_mem && m_wr && wr_t;
wire   bank_r = m_mem && m_rd && ma[15];

logic smp_own;                                              // the byte port is reading a sample
always_comb begin
    z80_0_i         = '0;
    z80_0_i.reset_n = !reset;
    z80_0_i.ce      = ce_m;
    z80_0_i.wait_n  = !bank_r || (!smp_own && ddr_byte_rdy);
    z80_0_i.int_n   = !irq;
    z80_0_i.nmi_n   = 1'b1;
    z80_0_i.busrq_n = 1'b1;
    z80_0_i.di      = mdi;
end

assign irq_tick = irq_cnt == 19'd399999;                    // 120 Hz
always_ff @(posedge clk) begin
    if (!pause) irq_cnt <= irq_tick ? 19'd0 : irq_cnt + 19'd1;
    if (io_w && ma[7:0] == 8'h30) l1[mdo[3:1]] <= mdo[0];
    if (io_w && ma[7:0] == 8'h31) l2[mdo[3:1]] <= mdo[0];
    if (io_w && ma[7:0] == 8'h32) key_sel <= mdo[5:0];
    if (irq_tick && l1[6] && !pause) irq <= 1'b1;
    if (!l1[6]) irq <= 1'b0;
    if (reset) begin irq_cnt <= 19'd0; l1 <= 8'd0; l2 <= 8'd0; key_sel <= 6'd0; irq <= 1'b0; end
end

// key matrix: a row answers 1 when one of its selected keys is down
wire [5:0] k0 = {!in_ports[16], mj_keys[17], mj_keys[12], mj_keys[8],  mj_keys[4], mj_keys[0]};
wire [5:0] k1 = {mj_keys[23],   mj_keys[20], mj_keys[13], mj_keys[9],  mj_keys[5], mj_keys[1]};
wire [5:0] k2 = {1'b0,          mj_keys[21], mj_keys[19], mj_keys[10], mj_keys[6], mj_keys[2]};
wire [5:0] k3 = {1'b0,          1'b0,        mj_keys[18], mj_keys[11], mj_keys[7], mj_keys[3]};
wire [5:0] k4 = {mj_keys[27],   mj_keys[26], mj_keys[22], mj_keys[25], mj_keys[24], mj_keys[28]};
wire [4:0] keys = {|(k4 & key_sel), |(k3 & key_sel), |(k2 & key_sel), |(k1 & key_sel), |(k0 & key_sel)};

wire s_ay = m_io && ma[7:2] == 6'b000100;                   // 10-13
wire s_cr = m_io && ma[7:1] == 7'd0;                        // 00-01
always_comb begin
    case (ma[7:4])
        4'h0:    io_q = s_cr ? mc6845_0_o.dout : 8'h00;
        4'h1:    io_q = ay8910_0_o.dout;
        4'h2:    io_q = ma[3:0] == 4'd0 ? {3'd0, keys} : ma[3:0] == 4'd1 ? in_ports[7:0] : 8'h00;
        default: io_q = 8'h00;
    endcase
    if (!z80_0_o.iorq_n)           mdi = z80_0_o.m1_n ? io_q : 8'hFF;
    else if (ma[15])               mdi = ddr_byte_q;
    else if (ma[14:11] == 4'b1111) mdi = pr_o[0].a_q;
    else                           mdi = rom0_d;
end

always_comb begin
    mc6845_0_i         = '0;
    mc6845_0_i.reset_n = !reset;
    mc6845_0_i.clken   = ce_char;
    mc6845_0_i.enable  = s_cr && (m_rd || (m_wr && wr_t));
    mc6845_0_i.r_nw    = !m_wr;
    mc6845_0_i.rs      = ma[0];
    mc6845_0_i.di      = mdo;
end

assign rom0_a  = ma;
assign rom2_a  = ma[14:0];
assign rom_wd  = mdo;
assign rom0_we = mem_w && ma[15] && !l1[7];
assign rom2_we = mem_w && ma[15] && l1[7];

assign hs_data_out = pr_o[0].b_q;
always_comb begin
    pr_i = '0;
    pr_i[0].a_addr = {5'd0, ma[10:0]};
    pr_i[0].a_d    = mdo;
    pr_i[0].a_we   = mem_w && ma[15:11] == 5'b01111;
    pr_i[0].b_addr = {5'd0, hs_address[10:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
end

/////////////////////////////  sample player and byte port  /////////////////////////////
logic  [7:0] sm_s, sm_e, dac;
logic [15:0] sm_a;
logic [11:0] sm_t;
logic        sm_busy, sm_req;
wire  [15:0] sm_a1 = sm_a + 16'd1;
always_ff @(posedge clk) begin
    if (sm_busy && !sm_req && !pause) begin
        if (sm_t == 12'd0) sm_req <= 1'b1;
        else               sm_t   <= sm_t - 12'd1;
    end
    if (sm_req && !smp_own && !bank_r) smp_own <= 1'b1;     // never under a CPU read in progress
    if (smp_own && ddr_byte_rdy) begin
        dac     <= ddr_byte_q;
        smp_own <= 1'b0;
        sm_req  <= 1'b0;
        sm_a    <= sm_a1;
        sm_t    <= 12'd4095;                                // 12 MHz / 1024
        if (sm_a1[15:8] == sm_e) sm_busy <= 1'b0;
    end
    if (io_w && ma[7:0] == 8'h34) sm_s <= mdo;
    if (io_w && ma[7:0] == 8'h35) begin
        sm_e <= mdo;
        sm_a <= {sm_s, 8'd0};
        if (!sm_busy) sm_t <= 12'd0;
        sm_busy <= 1'b1;
    end
    if (reset) begin
        sm_s <= 8'd0; sm_e <= 8'd0; sm_a <= 16'd0; sm_t <= 12'd0; dac <= 8'h80;
        sm_busy <= 1'b0; sm_req <= 1'b0; smp_own <= 1'b0;
    end
end
assign ddr_byte_en   = !reset && (smp_own || bank_r);
assign ddr_byte_addr = smp_own ? SMP_BASE + {8'd0, l2[5], sm_a} : BANK_BASE + {8'd0, l1[0], l2[6], ma[14:0]};

/////////////////////////////  sound  /////////////////////////////
always_comb begin
    ay8910_0_i        = '0;
    ay8910_0_i.rst    = reset;
    ay8910_0_i.ce     = ce_ay;
    ay8910_0_i.sel    = 1'b1;
    ay8910_0_i.bc2    = 1'b1;
    ay8910_0_i.din    = mdo;
    ay8910_0_i.bdir   = s_ay && m_wr && !ma[0];
    ay8910_0_i.bc1    = s_ay && ((m_wr && ma[1:0] == 2'd0) || (m_rd && ma[1:0] == 2'd1));
    ay8910_0_i.ioa_in = in_ports[15:8];
    ay8910_0_i.iob_in = 8'hFF;
end

// AY 0.15, DAC 0.5 (full scale), DC removed
logic         [9:0] dc_div;
logic signed [24:0] ay_g;
logic signed [16:0] mix, mix_dc;
always_ff @(posedge clk) begin
    dc_div <= dc_div + 10'd1;
    ay_g   <= $signed(ay8910_0_o.mix) * 7'sd38;
    mix    <= $signed(ay_g[24:8]) + $signed({2'b00, dac, 7'd0});
    audio  <= mix_dc > 17'sd32767 ? 16'sd32767 : mix_dc < -17'sd32768 ? 16'sh8000 : mix_dc[15:0];
end
dc_block #(.DW(17), .K(13)) dc (.clk(clk), .cen(dc_div == 10'd0), .rst(reset), .din(mix), .dout(mix_dc));

/////////////////////////////  video  /////////////////////////////
// The CRTC counts 2-pixel characters: one byte per layer, low nibble first. The bytes read for a
// character are shown one character later, so the blanking is delayed by one too.
logic  [7:0] bg, fg, pen;
logic  [3:0] p_r, p_g;
logic        d_hb, d_vb, c_hb, c_vb;                    // c_*: the CRTC's blanking, one character later (with bg / fg)
wire         flip = l1[1] ^ crt_flip;
wire  [14:0] va   = {mc6845_0_o.ma[11:7], mc6845_0_o.ra[2:0], mc6845_0_o.ma[6:0]};
logic [14:0] va_r;
assign rom5_a = va_r;
assign rom1_a = va_r;
wire         right = div[3] ^ flip;                         // high nibble = right pixel
wire   [3:0] b_pix = right ? bg[7:4] : bg[3:0];
wire   [3:0] f_pix = right ? fg[7:4] : fg[3:0];
assign rom4_a = {5'b11000, ph == 3'd4 ? 2'd2 : ph == 3'd3 ? 2'd1 : 2'd0, pen};

function automatic logic [7:0] level(input logic [3:0] v);  // 4-bit resistor DAC
    level = (v[0] ? 8'h0E : 8'h00) + (v[1] ? 8'h1F : 8'h00) + (v[2] ? 8'h43 : 8'h00) + (v[3] ? 8'h8F : 8'h00);
endfunction

always_ff @(posedge clk) begin
    ce_pix <= ph == 3'd5;
    if (div[3:0] == 4'd1) va_r <= (flip ? 15'h77FF - va : va) + 15'h0400;
    if (ce_char) begin bg <= rom5_d; fg <= rom1_d; c_hb <= mc6845_0_o.hblank; c_vb <= mc6845_0_o.vblank; end
    case (ph)
        3'd1: begin
            pen  <= {l1[4:2], f_pix != 4'd0, f_pix != 4'd0 ? f_pix : b_pix};
            d_hb <= c_hb;
            d_vb <= c_vb;
        end
        3'd3: p_r <= rom4_d[3:0];
        3'd4: p_g <= rom4_d[3:0];
        3'd5: begin
            video_r      <= l1[5] ? level(p_r) : 8'd0;
            video_g      <= l1[5] ? level(p_g) : 8'd0;
            video_b      <= l1[5] ? level(rom4_d[3:0]) : 8'd0;
            video_hblank <= d_hb;
            video_vblank <= d_vb;
        end
        default: ;
    endcase
    if (reset) begin video_hblank <= 1'b1; video_vblank <= 1'b1; d_hb <= 1'b1; d_vb <= 1'b1; end
end

crtc_sync #(.HS(28)) sync
(
    .clk(clk), .reset(reset), .ce_pix(ph == 3'd5), .hblank(d_hb), .vblank(d_vb), .hs_in(mc6845_0_o.hsync),
    .vs_in(mc6845_0_o.vsync), .h_adj(h_adj), .v_adj(v_adj), .hs(video_hs), .vs(video_vs)
);

endmodule
