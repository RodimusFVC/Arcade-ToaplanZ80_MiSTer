//============================================================================
//  board_tb.sv - the real rtl/toaplanz80_dispatcher.sv driven from C++ (common/mister_sim.h).
//============================================================================
`default_nettype none

module board_tb
(
    input  wire        clk,
    input  wire        reset,
    input  wire  [7:0] in0, in1, in2, in3, in4, in5,
    input  wire [28:0] mjk,
    input  wire        crt_flip,
    input  wire  [7:0] variant,
    input  wire  [7:0] core_byte,
    input  wire  [7:0] flags2,

    input  wire [24:0] ioctl_addr,
    input  wire  [7:0] ioctl_dout,
    input  wire        ioctl_wr0,

    output wire  [7:0] video_r, video_g, video_b,
    output wire        video_hblank, video_vblank,
    output wire        ce_pix,
    output wire        video_hs, video_vs,
    output wire signed [15:0] audio,
    output wire signed [15:0] audio_r,

    output wire [15:0] cpu_addr,
    output wire        cpu_m1
);

    assign cpu_addr = dut.z80_0_o.a;
    assign cpu_m1   = !dut.z80_0_o.m1_n && !dut.z80_0_o.mreq_n;

    // DDR3 index-0 image (top level ddr_rom, ROM_DDR = 1); harmless when the dispatcher ties its ddr_* ports off
    wire         row_req, row_rdy, byte_rdy;
    wire  [24:0] row_addr, byte_addr;
    wire  [63:0] row_q;
    wire   [7:0] byte_q;
    ddr_rom_sim ddr
    (
        .clk(clk), .ioctl_wr0(ioctl_wr0), .ioctl_addr(ioctl_addr), .ioctl_dout(ioctl_dout),
        .row_req(row_req), .row_addr(row_addr), .row_q(row_q), .row_rdy(row_rdy),
        .byte_addr(byte_addr), .byte_q(byte_q), .byte_rdy(byte_rdy)
    );

    toaplanz80_dispatcher dut
    (
        .clk(clk), .reset(reset), .pause(1'b0), .variant(variant), .core_byte(core_byte), .game_flags2(flags2), .ce_pix(ce_pix),
        .mj_keys(mjk), .in_ports({in5, in4, in3, in2, in1, in0}),
        .ioctl_addr(ioctl_addr), .ioctl_dout(ioctl_dout), .ioctl_wr0(ioctl_wr0),
        .ddr_row_req(row_req), .ddr_row_addr(row_addr), .ddr_row_q(row_q), .ddr_row_rdy(row_rdy),
        .ddr_byte_en(), .ddr_byte_addr(byte_addr), .ddr_byte_q(byte_q), .ddr_byte_rdy(byte_rdy),
        .crt_flip(crt_flip), .h_adj(4'd0), .v_adj(4'd0),
        .video_r(video_r), .video_g(video_g), .video_b(video_b),
        .video_hs(video_hs), .video_vs(video_vs), .video_hblank(video_hblank), .video_vblank(video_vblank),
        .audio_l(audio), .audio_r(audio_r),
        .hs_address(16'd0), .hs_data_in(8'd0), .hs_data_out(), .hs_write(1'b0)
    );

    // +mcu=<frame>: print the Z80 <-> 68705 traffic from that frame on
    int fr = 0, mcu_from = -1;
    logic vb_q = 1'b0, w_q = 1'b0, r_q = 1'b0, m1_q = 1'b0;
    logic [7:0] pb_q = 8'hFF, in_q = 8'hFF;
    logic [15:0] pc = 16'd0;
    initial if (!$value$plusargs("mcu=%d", mcu_from)) mcu_from = -1;
    always_ff @(posedge clk) begin
        vb_q <= video_vblank;
        if (video_vblank && !vb_q) fr <= fr + 1;
        w_q <= dut.slapfight.prt_w;  r_q <= dut.slapfight.prt_r;  pb_q <= dut.slapfight.pb_pins;  m1_q <= cpu_m1;  in_q <= in1;
        if (cpu_m1 && !m1_q) pc <= cpu_addr;
        if (mcu_from >= 0 && fr >= mcu_from) begin
            if (dut.mc68705p3_0.we) $display("W %03x %02x", dut.mc68705p3_0.wa[10:0], dut.mc68705p3_0.wd);
            if (in1 != in_q) $display("f%0d IN1 %02X", fr, in1);
            if (dut.slapfight.prt_w && !w_q) $display("f%0d pc %04X Z80 -> %02X  (hostflag %b mcuflag %b)", fr, pc, dut.slapfight.mdo, dut.slapfight.host_flag, dut.slapfight.mcu_flag);
            if (dut.slapfight.prt_r && !r_q) $display("f%0d pc %04X Z80 <- %02X  (hostflag %b mcuflag %b)", fr, pc, dut.slapfight.prot_q, dut.slapfight.host_flag, dut.slapfight.mcu_flag);
            if (dut.slapfight.pb_pins != pb_q) $display("f%0d      MCU PB %02X PA %02X", fr, dut.slapfight.pb_pins, dut.slapfight.pa_pins);
        end
    end

    // +dsp=<frame>: print Wardner's control writes and DSP host accesses from that frame on (first 400 lines)
    int dsp_from = -1, dn = 0;
    logic iow_q = 1'b0, hq = 1'b0, ack_q = 1'b0;
    initial if (!$value$plusargs("dsp=%d", dsp_from)) dsp_from = -1;
    always_ff @(posedge clk) begin
        iow_q <= dut.wardner.io_w;  hq <= dut.toaplan_dsp_0_o.host_halt;  ack_q <= dut.wardner.d_ack;
        if (dsp_from >= 0 && fr >= dsp_from && dn < 400) begin
            if (dut.wardner.io_w && !iow_q && (cpu_addr[7:0] inside {8'h5A, 8'h5C, 8'h70})) begin
                $display("f%0d pc %04X io %02X <- %02X", fr, pc, cpu_addr[7:0], dut.wardner.mdo); dn <= dn + 1; end
            if (hq != dut.toaplan_dsp_0_o.host_halt) begin
                $display("f%0d host_halt %b  busak_n %b dsp pc %03X", fr, dut.toaplan_dsp_0_o.host_halt, dut.z80_0_o.busak_n, dut.dsp_rom_a); dn <= dn + 1; end
            if (dut.wardner.d_ack && !ack_q) begin
                $display("f%0d DSP %s seg %b a %04X d %04X q %04X pc %03X", fr, dut.dsp_hwe ? "W" : "R", dut.dsp_seg, dut.dsp_ha, dut.dsp_hd, dut.wardner.d_q, dut.dsp_rom_a); dn <= dn + 1; end
        end
    end

endmodule
`default_nettype wire
