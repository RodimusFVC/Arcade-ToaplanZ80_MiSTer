//============================================================================
//  toaplanz80_dispatcher - ToaplanZ80 shared pools and board select
//  Copyright (C) 2026 Rodimus
//============================================================================

module toaplanz80_dispatcher
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic  [7:0] core_byte,
    input  logic  [7:0] game_flags2,
    output logic        ce_pix,

    input  logic [47:0] in_ports,
    input  logic [28:0] mj_keys,             // mahjong panel (ctl_mahjong)

    input  logic [24:0] ioctl_addr,
    input  logic  [7:0] ioctl_dout,
    input  logic        ioctl_wr0,

    // DDR3 index-0 image (top level ddr_rom, ROM_DDR = 1): row port (graphics) and byte port (samples); mux the
    // boards' requests by variant. Unused (ROM_DDR = 0): leave the tie-offs below.
    output logic        ddr_row_req,
    output logic [24:0] ddr_row_addr,
    input  logic [63:0] ddr_row_q,
    input  logic        ddr_row_rdy,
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

    output logic signed [15:0] audio_l,
    output logic signed [15:0] audio_r,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write
);

wire is_sf = variant == 8'd1 || variant == 8'd2;
wire is_wd = variant == 8'd3;
wire is_mj = variant == 8'd4;

/////////////////////////////  Shared CPU / sound chip pool  /////////////////////////////
chip_pool_pkg::z80r_i_t z80_0_i;
chip_pool_pkg::z80r_o_t z80_0_o;
chip_pool_pkg::z80r_i_t z80_1_i;
chip_pool_pkg::z80r_o_t z80_1_o;
chip_pool_pkg::ay8910_i_t ay8910_0_i;
chip_pool_pkg::ay8910_o_t ay8910_0_o;
chip_pool_pkg::ay8910_i_t ay8910_1_i;
chip_pool_pkg::ay8910_o_t ay8910_1_o;
chip_pool_pkg::ym3526_i_t ym3526_0_i;
chip_pool_pkg::ym3526_o_t ym3526_0_o;
chip_pool_pkg::mc68705p3_i_t mc68705p3_0_i;
chip_pool_pkg::mc68705p3_o_t mc68705p3_0_o;
chip_pool_pkg::mc6845_i_t mc6845_0_i;
chip_pool_pkg::mc6845_o_t mc6845_0_o;

// z80_0: main CPU - Performan, Tiger-Heli / Slap Fight / Guardian, Wardner, Mahjong Sisters
t80sv_z80r #(.WAIT_PIN(1'b1), .BUSRQ_PIN(1'b1)) z80_0 (.clk(clk), .i(z80_0_i), .o(z80_0_o));

// z80_1: sound CPU - Performan, Tiger-Heli / Slap Fight / Guardian, Wardner
t80sv_z80r z80_1 (.clk(clk), .i(z80_1_i), .o(z80_1_o));

// ay8910_0 / ay8910_1: Performan, Tiger-Heli / Slap Fight / Guardian Mahjong Sisters (ay8910_0 only)
ay8910sv_fleet #(.PORTA_PINS(1'b1), .PORTB_PINS(1'b1)) ay8910_0 (.clk(clk), .i(ay8910_0_i), .o(ay8910_0_o));
ay8910sv_fleet #(.PORTA_PINS(1'b1), .PORTB_PINS(1'b1)) ay8910_1 (.clk(clk), .i(ay8910_1_i), .o(ay8910_1_o));

// ym3526_0: YM3812 (TYPE 1) - Wardner
ym3526sv_fleet #(.TYPE(1)) ym3526_0 (.clk(clk), .i(ym3526_0_i), .o(ym3526_0_o));

// mc68705p3_0: MC68705P5 - Tiger-Heli, Alcon / Slap Fight, Guardian / Get Star (bootlegs run without it)
// The EPROM load (index 0 at MCU_BASE) is merged in here; the other fields come from the board.
logic [7:0] mcu_pa_out, mcu_pa_latch, mcu_pb_out, mcu_pb_ddr;
logic [3:0] mcu_pc_out, mcu_pc_ddr;
logic       mcu_pa_stb;

mc68705p3 mc68705p3_0
(
    .clk(clk), .ce_4m(mc68705p3_0_i.ce_4m), .reset(mc68705p3_0_i.reset), .irq_n(mc68705p3_0_i.irq_n),
    .pa_in(mc68705p3_0_i.pa_in), .pa_out(mcu_pa_out), .pa_latch_out(mcu_pa_latch), .pa_wr_stb(mcu_pa_stb),
    .pb_in(mc68705p3_0_i.pb_in), .pb_out(mcu_pb_out), .pb_ddr(mcu_pb_ddr),
    .pc_in(mc68705p3_0_i.pc_in[3:0]), .pc_out(mcu_pc_out), .pc_ddr(mcu_pc_ddr),
    .rom_wr(mc68705p3_0_i.rom_wr), .rom_addr(mc68705p3_0_i.rom_addr[10:0]), .rom_data(mc68705p3_0_i.rom_data),
    .pd_in(mc68705p3_0_i.pd_in), .an_in(mc68705p3_0_i.an_in)
);

assign mc68705p3_0_o.pa_out       = mcu_pa_out;
assign mc68705p3_0_o.pa_latch_out = mcu_pa_latch;
assign mc68705p3_0_o.pa_wr_stb    = mcu_pa_stb;
assign mc68705p3_0_o.pb_out       = mcu_pb_out;
assign mc68705p3_0_o.pb_ddr       = mcu_pb_ddr;
assign mc68705p3_0_o.pc_out       = {4'hF, mcu_pc_out};
assign mc68705p3_0_o.pc_ddr       = {4'h0, mcu_pc_ddr};

// mc6845_0: HD6845S - Wardner, Mahjong Sisters
logic  [7:0] crtc_do;
logic        crtc_vs, crtc_hs, crtc_vb, crtc_hb, crtc_de;
logic [13:0] crtc_ma;
logic  [4:0] crtc_ra;

crtc6845sv_hd6845s mc6845_0
(
    .CLOCK(clk), .CLKEN(mc6845_0_i.clken), .nRESET(mc6845_0_i.reset_n), .ENABLE(mc6845_0_i.enable),
    .R_nW(mc6845_0_i.r_nw), .RS(mc6845_0_i.rs), .DI(mc6845_0_i.di), .DO(crtc_do), .VSYNC(crtc_vs),
    .HSYNC(crtc_hs), .VBLANK(crtc_vb), .HBLANK(crtc_hb), .DE(crtc_de), .CURSOR(), .LPSTB(1'b0), .MA(crtc_ma),
    .RA(crtc_ra)
);

assign mc6845_0_o.dout   = crtc_do;
assign mc6845_0_o.vsync  = crtc_vs;
assign mc6845_0_o.hsync  = crtc_hs;
assign mc6845_0_o.vblank = crtc_vb;
assign mc6845_0_o.hblank = crtc_hb;
assign mc6845_0_o.de     = crtc_de;
assign mc6845_0_o.ma     = crtc_ma;
assign mc6845_0_o.ra     = crtc_ra;

// toaplan_dsp_0: TMS320C10 with the host interface - Wardner. Its program store and data RAM sit next to it.
chip_pool_pkg::toaplan_dsp_i_t toaplan_dsp_0_i;
chip_pool_pkg::toaplan_dsp_o_t toaplan_dsp_0_o;
logic        dsp_halt, dsp_hreq, dsp_hwe, dsp_rwe;
logic  [2:0] dsp_seg;
logic [12:0] dsp_ha;
logic [15:0] dsp_hd, dsp_rd, dsp_ram_q, dsp_rom_q;
logic [11:0] dsp_rom_a;
logic  [7:0] dsp_ra;

toaplan_dsp #(.ROM_WAIT(1)) toaplan_dsp_0
(
    .clk(clk), .reset(toaplan_dsp_0_i.rst), .ce(toaplan_dsp_0_i.ce), .on_we(toaplan_dsp_0_i.on_we), .on(toaplan_dsp_0_i.on),
    .host_halt(dsp_halt), .exec_seg(toaplan_dsp_0_i.exec_seg), .hb_req(dsp_hreq), .hb_we(dsp_hwe), .hb_seg(dsp_seg),
    .hb_a(dsp_ha), .hb_d(dsp_hd), .hb_q(toaplan_dsp_0_i.hb_q), .hb_ack(toaplan_dsp_0_i.hb_ack), .rom_a(dsp_rom_a),
    .rom_q(dsp_rom_q), .ram_a(dsp_ra), .ram_we(dsp_rwe), .ram_d(dsp_rd), .ram_q(toaplan_dsp_0_i.ram_q)
);
assign toaplan_dsp_0_o.host_halt = dsp_halt;
assign toaplan_dsp_0_o.hb_req    = dsp_hreq;
assign toaplan_dsp_0_o.hb_we     = dsp_hwe;
assign toaplan_dsp_0_o.hb_seg    = dsp_seg;
assign toaplan_dsp_0_o.hb_a      = dsp_ha;
assign toaplan_dsp_0_o.hb_d      = dsp_hd;
assign toaplan_dsp_0_o.ram_a     = dsp_ra;
assign toaplan_dsp_0_o.ram_we    = dsp_rwe;
assign toaplan_dsp_0_o.ram_d     = dsp_rd;

dsp_prog dsp_prog_0
(
    .clk(clk), .wr_w(ioctl_wr0 && ioctl_addr[24:13] == 12'h011), .wr_n(ioctl_wr0 && ioctl_addr[24:13] == 12'h012),
    .wr_a(ioctl_addr[12:0]), .wr_d(ioctl_dout), .nib(core_byte[0]), .rd_a(dsp_rom_a[10:0]), .q(dsp_rom_q)
);
dpram_dc #(.widthad_a(8)) dsp_ram_lo
(
    .clock_a(clk), .address_a(dsp_ra), .data_a(dsp_rd[7:0]), .wren_a(dsp_rwe), .q_a(dsp_ram_q[7:0]),
    .clock_b(clk), .address_b(8'd0), .data_b(8'd0), .wren_b(1'b0), .q_b()
);
dpram_dc #(.widthad_a(8)) dsp_ram_hi
(
    .clock_a(clk), .address_a(dsp_ra), .data_a(dsp_rd[15:8]), .wren_a(dsp_rwe), .q_a(dsp_ram_q[15:8]),
    .clock_b(clk), .address_b(8'd0), .data_b(8'd0), .wren_b(1'b0), .q_b()
);

// toaplan_scu_0: sprites - Wardner (sprite RAM in RAM pool blocks 3 / 4)
chip_pool_pkg::toaplan_scu_i_t toaplan_scu_0_i;
chip_pool_pkg::toaplan_scu_o_t toaplan_scu_0_o;
logic        scu_busy, scu_rreq, scu_lwe, scu_late;
logic  [1:0] scu_hwe;
logic  [8:0] scu_la;
logic [11:0] scu_haa, scu_raa;
logic [14:0] scu_ld;
logic [15:0] scu_hq, scu_had;
logic [24:0] scu_rra;

toaplan_scu toaplan_scu_0
(
    .clk(clk), .reset(toaplan_scu_0_i.rst), .h_a(toaplan_scu_0_i.h_a), .h_we(toaplan_scu_0_i.h_we), .h_d(toaplan_scu_0_i.h_d),
    .h_q(scu_hq), .copy(toaplan_scu_0_i.copy), .busy(scu_busy), .ha_a(scu_haa), .ha_we(scu_hwe), .ha_d(scu_had),
    .ha_q(toaplan_scu_0_i.ha_q), .ra_a(scu_raa), .ra_q(toaplan_scu_0_i.ra_q), .xofs(toaplan_scu_0_i.xofs),
    .xofs_f(toaplan_scu_0_i.xofs_f), .mirror(toaplan_scu_0_i.mirror), .base(toaplan_scu_0_i.base), .ls(toaplan_scu_0_i.ls),
    .ly(toaplan_scu_0_i.ly), .rr_req(scu_rreq), .rr_addr(scu_rra), .rr_gnt(toaplan_scu_0_i.rr_gnt),
    .rr_rdy(toaplan_scu_0_i.rr_rdy), .rr_q(toaplan_scu_0_i.rr_q), .lb_a(scu_la), .lb_we(scu_lwe), .lb_d(scu_ld),
    .lb_q(toaplan_scu_0_i.lb_q), .late(scu_late)
);
assign toaplan_scu_0_o.h_q     = scu_hq;
assign toaplan_scu_0_o.busy    = scu_busy;
assign toaplan_scu_0_o.ha_a    = scu_haa;
assign toaplan_scu_0_o.ha_we   = scu_hwe;
assign toaplan_scu_0_o.ha_d    = scu_had;
assign toaplan_scu_0_o.ra_a    = scu_raa;
assign toaplan_scu_0_o.rr_req  = scu_rreq;
assign toaplan_scu_0_o.rr_addr = scu_rra;
assign toaplan_scu_0_o.lb_a    = scu_la;
assign toaplan_scu_0_o.lb_we   = scu_lwe;
assign toaplan_scu_0_o.lb_d    = scu_ld;
assign toaplan_scu_0_o.late    = scu_late;

/////////////////////////////  Shared ROM blocks  /////////////////////////////

// Index 0 map (address-only decode, same for every variant; tools/gen_mra.py REGIONS):
//   00000-0FFFF  block A (64K): main CPU program            port B rom0: main CPU
//   10000-17FFF  block B (32K): sound CPU program           port B rom1: sound CPU
//                (slapfighb3 logo copy at 12000)            port A rom2: main CPU
//   18000-1FFFF  block C (32K): text tiles, PROMs at 1E000  port A rom3: text layer   port B rom4: PROMs
//   20000-207FF  MC68705 EPROM (inside mc68705p3_0)
//   22000-23FFF  TMS320C10 program, 24000-25FFF the same as nibble PROMs (bootlegs): dsp_prog_0
//   30000-       DDR3 only (ddr_row / ddr_byte ports): Wardner main banks 30000,
//                sprites 60000, scroll tiles A0000; Mahjong Sisters main banks 30000, samples 60000
// Mahjong Sisters has no sound CPU and a 32K program, so its 64K video RAM uses idle ROM blocks (no extra M10K):
//   block A 8000-FFFF  VRAM bank 0 (background)   port B: CPU writes (rom0_we)   port A rom5: renderer
//   block B            VRAM bank 1 (foreground)   port A: CPU writes (rom2_we)   port B rom1: renderer
// Wardner's 48K of text tiles sit in idle ROM space too: planes 0 / 1 block A 8000-FFFF (rom5), plane 2 block C 0000-3FFF (rom3).
// Only variant 4 can write, and never below block A 8000 (the program).
logic [15:0] rom0_a;
logic [14:0] rom1_a, rom2_a, rom3_a, rom4_a, rom5_a;
logic  [7:0] rom0_d, rom1_d, rom2_d, rom3_d, rom4_d, rom5_d;
logic        rom0_we, rom2_we;
logic  [7:0] rom_wd;

wire ld_a   = ioctl_wr0 && ioctl_addr[24:16] == 9'h000;
wire ld_b   = ioctl_wr0 && ioctl_addr[24:15] == 10'h002;
wire ld_c   = ioctl_wr0 && ioctl_addr[24:15] == 10'h003;
wire ld_mcu = ioctl_wr0 && ioctl_addr[24:11] == 14'h0040;

dpram_dc #(.widthad_a(16)) rom_a_blk
(
    .clock_a(clk), .address_a(ld_a ? ioctl_addr[15:0] : {1'b1, rom5_a}), .data_a(ioctl_dout), .wren_a(ld_a), .q_a(rom5_d),
    .clock_b(clk), .address_b(rom0_a), .data_b(rom_wd), .wren_b(rom0_we & rom0_a[15]), .q_b(rom0_d)
);

dpram_dc #(.widthad_a(15)) rom_b_blk
(
    .clock_a(clk), .address_a(ld_b ? ioctl_addr[14:0] : rom2_a), .data_a(ld_b ? ioctl_dout : rom_wd), .wren_a(ld_b | rom2_we), .q_a(rom2_d),
    .clock_b(clk), .address_b(rom1_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom1_d)
);

dpram_dc #(.widthad_a(15)) rom_c_blk
(
    .clock_a(clk), .address_a(ld_c ? ioctl_addr[14:0] : rom3_a), .data_a(ioctl_dout), .wren_a(ld_c), .q_a(rom3_d),
    .clock_b(clk), .address_b(rom4_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom4_d)
);

// DDR3 row port: one rom_rows shared by the boards' graphics layers
//   client   SF / Performan    Wardner
//     0      sprites           sprites
//     1      scroll tiles      BG tiles
//     2      -                 FG tiles
//     3      -                 text tiles
localparam int ROWS_N = 4;

logic [ROWS_N-1:0]       rr_req, rr_gnt, rr_rdy;
logic [ROWS_N-1:0][24:0] rr_addr;
logic [63:0]             rr_q;

rom_rows #(.N(ROWS_N), .INFL(4)) rom_rows
(
    .clk(clk), .reset(reset), .req(rr_req), .addr(rr_addr), .gnt(rr_gnt), .rdy(rr_rdy), .q(rr_q),
    .row_req(ddr_row_req), .row_addr(ddr_row_addr), .row_q(ddr_row_q), .row_rdy(ddr_row_rdy)
);

/////////////////////////////  Shared RAM pool  /////////////////////////////

// block  size  Performan              Tiger-Heli / Slap Fight    Wardner                          ports (A / B)
//   0    4K    work 2K                work 2K                    work 4K                          main CPU (+DSP) / hiscore
//   1    2K    main-sound shared 2K   main-sound shared 2K       main-sound shared 2K             main CPU / sound CPU
//   2    16K   -                      sound RAM D000-FFFF 12K    sound RAM 2K + 128               sound CPU / -
//   3    4K    sprite RAM 2K          sprite RAM 2K              sprite RAM low 4K (live + copy)  main CPU, DSP, SCU / SCU
//   4    4K    sprite buffer 2K       sprite buffer 2K           sprite RAM high 4K               buffer copy / renderer, SCU
//   5    16K   -                      BG code 2K                 BG video RAM 16K                 CPU / renderer
//   6    8K    -                      BG colour 2K               FG video RAM 8K                  CPU / renderer
//   7    4K    tile code 2K           text code 2K               TX video RAM 4K                  CPU / renderer
//   8    2K    tile colour 2K         text colour 2K             BG line buffer 1K                        CPU / renderer
//   9    4K    -                      -                          palette 4K                       CPU / video out
//  10    1K    sprites under tiles    sprite line buffer         sprite line buffer, low byte     renderer
//  11    1K    sprites over tiles     tile line buffer           sprite line buffer, high byte    renderer
//  12    1K    -                      -                          foreground line buffer           renderer
localparam int RAM_BLOCKS = 13;

ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] sf_pr_i, wd_pr_i, mj_pr_i, pool_i;
ram_pool_pkg::pram_o_t [RAM_BLOCKS-1:0] pool_o;

always_comb begin
    pool_i = '0;
    if (is_sf) pool_i = sf_pr_i;
    else if (is_wd) pool_i = wd_pr_i;
    else if (is_mj) pool_i = mj_pr_i;
end

function automatic int ram_aw(input int n);
    case (n)
        1, 8:    ram_aw = 11;
        2, 5:    ram_aw = 14;
        6:       ram_aw = 13;
        10, 11, 12: ram_aw = 10;
        default: ram_aw = 12;
    endcase
endfunction

genvar pn;
generate
    for (pn = 0; pn < RAM_BLOCKS; pn = pn + 1) begin : rpool
        localparam int AW = ram_aw(pn);
        dpram_dc #(.widthad_a(AW)) ram
        (
            .clock_a(clk), .address_a(pool_i[pn].a_addr[AW-1:0]), .data_a(pool_i[pn].a_d), .wren_a(pool_i[pn].a_we),
            .q_a(pool_o[pn].a_q),
            .clock_b(clk), .address_b(pool_i[pn].b_addr[AW-1:0]), .data_b(pool_i[pn].b_d), .wren_b(pool_i[pn].b_we),
            .q_b(pool_o[pn].b_q)
        );
    end
endgenerate

/////////////////////////////  Boards  /////////////////////////////

// Idle chip buses: every chip held in reset.
chip_pool_pkg::z80r_i_t      z80_idle;
chip_pool_pkg::ay8910_i_t    ay_idle;
chip_pool_pkg::ym3526_i_t    ym_idle;
chip_pool_pkg::mc68705p3_i_t mcu_idle;
chip_pool_pkg::mc6845_i_t    crtc_idle;

always_comb begin
    z80_idle = '0;                                  // reset_n = 0
    ay_idle = '0;    ay_idle.rst = 1'b1;
    ym_idle = '0;    ym_idle.rst = 1'b1;    ym_idle.cs_n = 1'b1;    ym_idle.we_n = 1'b1;    ym_idle.rd_n = 1'b1;
    ym_idle.ic_n = 1'b1;    ym_idle.opl2 = 1'b1;
    mcu_idle = '0;   mcu_idle.reset = 1'b1; mcu_idle.irq_n = 1'b1;  mcu_idle.pd_in = 8'hFF; mcu_idle.an_in = '1;
    crtc_idle = '0;                                 // reset_n = 0
end

// ---- sf: Performan / Tiger-Heli / Slap Fight / Guardian (variants 1, 2)
chip_pool_pkg::z80r_i_t sf_z80_0_i;
chip_pool_pkg::z80r_i_t sf_z80_1_i;
chip_pool_pkg::ay8910_i_t sf_ay8910_0_i;
chip_pool_pkg::ay8910_i_t sf_ay8910_1_i;
chip_pool_pkg::ym3526_i_t sf_ym3526_0_i;
chip_pool_pkg::mc68705p3_i_t sf_mc68705p3_0_i;
chip_pool_pkg::mc6845_i_t sf_mc6845_0_i;
logic [15:0] sf_rom0_a;
logic [14:0] sf_rom1_a;
logic [14:0] sf_rom2_a;
logic [14:0] sf_rom3_a;
logic [14:0] sf_rom4_a;
logic sf_ce_pix;
logic [7:0] sf_video_r;
logic [7:0] sf_video_g;
logic [7:0] sf_video_b;
logic sf_video_hs;
logic sf_video_vs;
logic sf_video_hblank;
logic sf_video_vblank;
logic signed [15:0] sf_audio_l;
logic signed [15:0] sf_audio_r;
logic [7:0] sf_hs_data_out;
logic [ROWS_N-1:0] sf_rr_req;
logic [ROWS_N-1:0][24:0] sf_rr_addr;
logic sf_ddr_byte_en;
logic [24:0] sf_ddr_byte_addr;

slapfight_board slapfight
(
    .clk(clk), .reset(reset | !is_sf), .pause(pause), .pf(variant == 8'd1), .sub(core_byte[3:0]), .ce_pix(sf_ce_pix), .in_ports(in_ports),
    .z80_0_i(sf_z80_0_i), .z80_0_o(z80_0_o), .z80_1_i(sf_z80_1_i), .z80_1_o(z80_1_o),
    .ay8910_0_i(sf_ay8910_0_i), .ay8910_0_o(ay8910_0_o), .ay8910_1_i(sf_ay8910_1_i), .ay8910_1_o(ay8910_1_o),
    .mc68705p3_0_i(sf_mc68705p3_0_i), .mc68705p3_0_o(mc68705p3_0_o),
    .rom0_a(sf_rom0_a), .rom0_d(rom0_d), .rom1_a(sf_rom1_a), .rom1_d(rom1_d), .rom2_a(sf_rom2_a), .rom2_d(rom2_d),
    .rom3_a(sf_rom3_a), .rom3_d(rom3_d), .rom4_a(sf_rom4_a), .rom4_d(rom4_d),
    .rr_req(sf_rr_req), .rr_addr(sf_rr_addr), .rr_gnt(rr_gnt), .rr_rdy(rr_rdy), .rr_q(rr_q),
    .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .video_r(sf_video_r), .video_g(sf_video_g), .video_b(sf_video_b), .video_hs(sf_video_hs), .video_vs(sf_video_vs),
    .video_hblank(sf_video_hblank), .video_vblank(sf_video_vblank), .audio(sf_audio_l),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(sf_hs_data_out), .hs_write(hs_write),
    .pr_i(sf_pr_i), .pr_o(pool_o)
);
assign sf_audio_r       = sf_audio_l;
assign sf_ym3526_0_i    = ym_idle;
assign sf_mc6845_0_i    = crtc_idle;
assign sf_ddr_byte_en   = 1'b0;
assign sf_ddr_byte_addr = 25'd0;

// ---- wd: Wardner (variant 3)
chip_pool_pkg::z80r_i_t wd_z80_0_i;
chip_pool_pkg::z80r_i_t wd_z80_1_i;
chip_pool_pkg::ay8910_i_t wd_ay8910_0_i;
chip_pool_pkg::ay8910_i_t wd_ay8910_1_i;
chip_pool_pkg::ym3526_i_t wd_ym3526_0_i;
chip_pool_pkg::mc68705p3_i_t wd_mc68705p3_0_i;
chip_pool_pkg::mc6845_i_t wd_mc6845_0_i;
logic [15:0] wd_rom0_a;
logic [14:0] wd_rom1_a;
logic [14:0] wd_rom2_a;
logic [14:0] wd_rom3_a;
logic [14:0] wd_rom4_a;
logic [14:0] wd_rom5_a;
logic wd_ce_pix;
logic [7:0] wd_video_r;
logic [7:0] wd_video_g;
logic [7:0] wd_video_b;
logic wd_video_hs;
logic wd_video_vs;
logic wd_video_hblank;
logic wd_video_vblank;
logic signed [15:0] wd_audio_l;
logic signed [15:0] wd_audio_r;
logic [7:0] wd_hs_data_out;
logic [ROWS_N-1:0] wd_rr_req;
logic [ROWS_N-1:0][24:0] wd_rr_addr;
logic wd_ddr_byte_en;
logic [24:0] wd_ddr_byte_addr;

chip_pool_pkg::toaplan_dsp_i_t wd_dsp_i;

wardner_board wardner
(
    .clk(clk), .reset(reset | !is_wd), .pause(pause), .ce_pix(wd_ce_pix), .in_ports(in_ports),
    .z80_0_i(wd_z80_0_i), .z80_0_o(z80_0_o), .z80_1_i(wd_z80_1_i), .z80_1_o(z80_1_o),
    .ym3526_0_i(wd_ym3526_0_i), .ym3526_0_o(ym3526_0_o), .mc6845_0_i(wd_mc6845_0_i), .mc6845_0_o(mc6845_0_o),
    .dsp_i(wd_dsp_i), .dsp_o(toaplan_dsp_0_o), .scu_i(toaplan_scu_0_i), .scu_o(toaplan_scu_0_o),
    .rom0_a(wd_rom0_a), .rom0_d(rom0_d), .rom1_a(wd_rom1_a), .rom1_d(rom1_d), .rom3_a(wd_rom3_a), .rom3_d(rom3_d),
    .rom5_a(wd_rom5_a), .rom5_d(rom5_d),
    .rr_req(wd_rr_req), .rr_addr(wd_rr_addr), .rr_gnt(rr_gnt), .rr_rdy(rr_rdy), .rr_q(rr_q),
    .ddr_byte_en(wd_ddr_byte_en), .ddr_byte_addr(wd_ddr_byte_addr), .ddr_byte_q(ddr_byte_q), .ddr_byte_rdy(ddr_byte_rdy),
    .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .video_r(wd_video_r), .video_g(wd_video_g), .video_b(wd_video_b), .video_hs(wd_video_hs), .video_vs(wd_video_vs),
    .video_hblank(wd_video_hblank), .video_vblank(wd_video_vblank), .audio(wd_audio_l),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(wd_hs_data_out), .hs_write(hs_write),
    .pr_i(wd_pr_i), .pr_o(pool_o)
);
always_comb begin
    toaplan_dsp_0_i       = wd_dsp_i;
    toaplan_dsp_0_i.ram_q = dsp_ram_q;
end
assign wd_audio_r       = wd_audio_l;
assign wd_ay8910_0_i    = ay_idle;
assign wd_ay8910_1_i    = ay_idle;
assign wd_mc68705p3_0_i = mcu_idle;
assign wd_rom2_a        = '0;
assign wd_rom4_a        = '0;

// ---- mj: Mahjong Sisters (variant 4)
chip_pool_pkg::z80r_i_t mj_z80_0_i;
chip_pool_pkg::z80r_i_t mj_z80_1_i;
chip_pool_pkg::ay8910_i_t mj_ay8910_0_i;
chip_pool_pkg::ay8910_i_t mj_ay8910_1_i;
chip_pool_pkg::ym3526_i_t mj_ym3526_0_i;
chip_pool_pkg::mc68705p3_i_t mj_mc68705p3_0_i;
chip_pool_pkg::mc6845_i_t mj_mc6845_0_i;
logic [15:0] mj_rom0_a;
logic [14:0] mj_rom1_a;
logic [14:0] mj_rom2_a;
logic [14:0] mj_rom3_a;
logic [14:0] mj_rom4_a;
logic [14:0] mj_rom5_a;
logic mj_rom0_we;
logic mj_rom2_we;
logic [7:0] mj_rom_wd;
logic mj_ce_pix;
logic [7:0] mj_video_r;
logic [7:0] mj_video_g;
logic [7:0] mj_video_b;
logic mj_video_hs;
logic mj_video_vs;
logic mj_video_hblank;
logic mj_video_vblank;
logic signed [15:0] mj_audio_l;
logic signed [15:0] mj_audio_r;
logic [7:0] mj_hs_data_out;
logic [ROWS_N-1:0] mj_rr_req;
logic [ROWS_N-1:0][24:0] mj_rr_addr;
logic mj_ddr_byte_en;
logic [24:0] mj_ddr_byte_addr;

mjsister_board mjsister
(
    .clk(clk), .reset(reset | !is_mj), .pause(pause), .ce_pix(mj_ce_pix), .in_ports(in_ports), .mj_keys(mj_keys),
    .z80_0_i(mj_z80_0_i), .z80_0_o(z80_0_o), .ay8910_0_i(mj_ay8910_0_i), .ay8910_0_o(ay8910_0_o),
    .mc6845_0_i(mj_mc6845_0_i), .mc6845_0_o(mc6845_0_o),
    .rom0_a(mj_rom0_a), .rom0_d(rom0_d), .rom1_a(mj_rom1_a), .rom1_d(rom1_d), .rom2_a(mj_rom2_a),
    .rom4_a(mj_rom4_a), .rom4_d(rom4_d), .rom5_a(mj_rom5_a), .rom5_d(rom5_d),
    .rom0_we(mj_rom0_we), .rom2_we(mj_rom2_we), .rom_wd(mj_rom_wd),
    .ddr_byte_en(mj_ddr_byte_en), .ddr_byte_addr(mj_ddr_byte_addr), .ddr_byte_q(ddr_byte_q), .ddr_byte_rdy(ddr_byte_rdy),
    .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .video_r(mj_video_r), .video_g(mj_video_g), .video_b(mj_video_b), .video_hs(mj_video_hs), .video_vs(mj_video_vs),
    .video_hblank(mj_video_hblank), .video_vblank(mj_video_vblank), .audio(mj_audio_l),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(mj_hs_data_out), .hs_write(hs_write),
    .pr_i(mj_pr_i), .pr_o(pool_o)
);
assign mj_audio_r       = mj_audio_l;
assign mj_z80_1_i       = z80_idle;
assign mj_ay8910_1_i    = ay_idle;
assign mj_ym3526_0_i    = ym_idle;
assign mj_mc68705p3_0_i = mcu_idle;
assign mj_rom3_a        = '0;
assign mj_rr_req        = '0;
assign mj_rr_addr       = '0;

// ---- variant muxes
chip_pool_pkg::mc68705p3_i_t mcu_mux;

assign z80_0_i = is_sf ? sf_z80_0_i : is_wd ? wd_z80_0_i : is_mj ? mj_z80_0_i : z80_idle;
assign z80_1_i = is_sf ? sf_z80_1_i : is_wd ? wd_z80_1_i : is_mj ? mj_z80_1_i : z80_idle;
assign ay8910_0_i = is_sf ? sf_ay8910_0_i : is_wd ? wd_ay8910_0_i : is_mj ? mj_ay8910_0_i : ay_idle;
assign ay8910_1_i = is_sf ? sf_ay8910_1_i : is_wd ? wd_ay8910_1_i : is_mj ? mj_ay8910_1_i : ay_idle;
assign ym3526_0_i = is_sf ? sf_ym3526_0_i : is_wd ? wd_ym3526_0_i : is_mj ? mj_ym3526_0_i : ym_idle;
assign mcu_mux = is_sf ? sf_mc68705p3_0_i : is_wd ? wd_mc68705p3_0_i : is_mj ? mj_mc68705p3_0_i : mcu_idle;
assign mc6845_0_i = is_sf ? sf_mc6845_0_i : is_wd ? wd_mc6845_0_i : is_mj ? mj_mc6845_0_i : crtc_idle;

always_comb begin
    mc68705p3_0_i = mcu_mux;
    mc68705p3_0_i.rom_wr   = ld_mcu;
    mc68705p3_0_i.rom_addr = {1'b0, ioctl_addr[10:0]};
    mc68705p3_0_i.rom_data = ioctl_dout;
end

assign rom0_a = is_sf ? sf_rom0_a : is_wd ? wd_rom0_a : is_mj ? mj_rom0_a : '0;
assign rom1_a = is_sf ? sf_rom1_a : is_wd ? wd_rom1_a : is_mj ? mj_rom1_a : '0;
assign rom2_a = is_sf ? sf_rom2_a : is_wd ? wd_rom2_a : is_mj ? mj_rom2_a : '0;
assign rom3_a = is_sf ? sf_rom3_a : is_wd ? wd_rom3_a : is_mj ? mj_rom3_a : '0;
assign rom4_a = is_sf ? sf_rom4_a : is_wd ? wd_rom4_a : is_mj ? mj_rom4_a : '0;
assign rom5_a  = is_mj ? mj_rom5_a : is_wd ? wd_rom5_a : '0;
assign rom0_we = is_mj & mj_rom0_we & ~reset;
assign rom2_we = is_mj & mj_rom2_we & ~reset;
assign rom_wd  = mj_rom_wd;

assign ce_pix = is_sf ? sf_ce_pix : is_wd ? wd_ce_pix : is_mj ? mj_ce_pix : 1'b0;
assign video_r = is_sf ? sf_video_r : is_wd ? wd_video_r : is_mj ? mj_video_r : 8'd0;
assign video_g = is_sf ? sf_video_g : is_wd ? wd_video_g : is_mj ? mj_video_g : 8'd0;
assign video_b = is_sf ? sf_video_b : is_wd ? wd_video_b : is_mj ? mj_video_b : 8'd0;
assign video_hs = is_sf ? sf_video_hs : is_wd ? wd_video_hs : is_mj ? mj_video_hs : 1'b0;
assign video_vs = is_sf ? sf_video_vs : is_wd ? wd_video_vs : is_mj ? mj_video_vs : 1'b0;
assign video_hblank = is_sf ? sf_video_hblank : is_wd ? wd_video_hblank : is_mj ? mj_video_hblank : 1'b1;
assign video_vblank = is_sf ? sf_video_vblank : is_wd ? wd_video_vblank : is_mj ? mj_video_vblank : 1'b1;
assign audio_l = is_sf ? sf_audio_l : is_wd ? wd_audio_l : is_mj ? mj_audio_l : 16'sd0;
assign audio_r = is_sf ? sf_audio_r : is_wd ? wd_audio_r : is_mj ? mj_audio_r : 16'sd0;
assign hs_data_out = is_sf ? sf_hs_data_out : is_wd ? wd_hs_data_out : is_mj ? mj_hs_data_out : 8'd0;
assign rr_req  = is_sf ? sf_rr_req : is_wd ? wd_rr_req : is_mj ? mj_rr_req : '0;
assign rr_addr = is_sf ? sf_rr_addr : is_wd ? wd_rr_addr : is_mj ? mj_rr_addr : '0;
assign ddr_byte_en = is_sf ? sf_ddr_byte_en : is_wd ? wd_ddr_byte_en : is_mj ? mj_ddr_byte_en : 1'b0;
assign ddr_byte_addr = is_sf ? sf_ddr_byte_addr : is_wd ? wd_ddr_byte_addr : is_mj ? mj_ddr_byte_addr : 25'd0;

endmodule
