//============================================================================
//  board_template.sv - ToaplanZ80 board template (NOT in files.qip, never compiled).
//  Copyright (C) 2026 Rodimus
//
//  Boards never instantiate a CPU, sound chip, ROM store or board RAM. Drive the pool ports. Copy this file to start a board.
//  Pools: rtl/toaplanz80_dispatcher.sv (chip_pool_pkg slots, Shared ROM blocks, Shared RAM pool rpool).
//  Boards go in rtl/boards/<board>/; replace the board's tie-off in the dispatcher.
//  Pool slots, ROM ports (rom<n>_a / rom<n>_d) and RAM blocks: see the dispatcher's map comments. A chip the board does
//  not use keeps its bus at the dispatcher's idle value (held in reset), not '0.
//  CRT Flip is mandatory: crt_flip mirrors the picture 180 degrees inside the board (HDMI follows).
//============================================================================

module board_template
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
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
    output chip_pool_pkg::ym3526_i_t ym3526_0_i,
    input  chip_pool_pkg::ym3526_o_t ym3526_0_o,
    output chip_pool_pkg::mc68705p3_i_t mc68705p3_0_i,
    input  chip_pool_pkg::mc68705p3_o_t mc68705p3_0_o,
    output chip_pool_pkg::mc6845_i_t mc6845_0_i,
    input  chip_pool_pkg::mc6845_o_t mc6845_0_o,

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

    // Idle ROM blocks as video RAM (Mahjong Sisters only; delete these on every other board): rom0_we writes block A
    // 8000-FFFF at rom0_a, rom2_we writes block B at rom2_a, rom5 = second read port of block A 8000-FFFF
    output logic [14:0] rom5_a,
    input  logic  [7:0] rom5_d,
    output logic        rom0_we,
    output logic        rom2_we,
    output logic  [7:0] rom_wd,

    // DDR3 index-0 image: graphics rows through the dispatcher's shared rom_rows (rr_gnt / rr_rdy / rr_q), bytes
    // through ddr_byte_*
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

assign ce_pix       = 1'b0;
assign rom5_a = '0;
assign rom0_we = 1'b0;
assign rom2_we = 1'b0;
assign rom_wd = 8'd0;
assign z80_0_i = '0;
assign z80_1_i = '0;
assign ay8910_0_i = '0;
assign ay8910_1_i = '0;
assign ym3526_0_i = '0;
assign mc68705p3_0_i = '0;
assign mc6845_0_i = '0;
assign rom0_a = '0;
assign rom1_a = '0;
assign rom2_a = '0;
assign rom3_a = '0;
assign rom4_a = '0;
assign video_r      = 8'd0;
assign video_g      = 8'd0;
assign video_b      = 8'd0;
assign video_hs     = 1'b0;
assign video_vs     = 1'b0;
assign video_hblank = 1'b1;
assign video_vblank = 1'b1;
assign audio        = 16'sd0;
assign hs_data_out  = 8'd0;
assign rr_req       = '0;
assign rr_addr      = '0;
assign ddr_byte_en  = 1'b0;
assign ddr_byte_addr = 25'd0;
assign pr_i         = '0;

endmodule
