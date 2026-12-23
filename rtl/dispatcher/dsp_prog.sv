//============================================================================
//  dsp_prog - TMS320C10 program store, 2 banks of 2K x 16 as four nibble-wide RAMs, one clock to q
//  Copyright (C) 2026 Rodimus
//
//  Loads either image: wr_w = the 16-bit ROM as bytes, high byte first; wr_n = the bootleg boards' eight nibble PROMs.
//  Every download writes both areas (the unused one is padding), so each format has its own bank; nib picks the one read.
//  wr_n order: one PROM after the other (four 1K: bits 15-12, 11-8, 7-4, 3-0 of words 000-3FF; four 512: the same for words 400-5FF).
//============================================================================

module dsp_prog
(
    input  logic        clk,
    input  logic        wr_w,
    input  logic        wr_n,
    input  logic [12:0] wr_a,
    input  logic  [7:0] wr_d,
    input  logic        nib,
    input  logic [10:0] rd_a,
    output logic [15:0] q
);

wire [10:0] wa   = wr_n ? (wr_a[12] ? {2'b10, wr_a[8:0]} : {1'b0, wr_a[9:0]}) : wr_a[11:1];
wire  [1:0] lane = wr_a[12] ? wr_a[10:9] : wr_a[11:10];     // nibble PROMs: 0 = bits 15-12
wire  [3:0] we;
wire        w_ok = wr_w && !wr_a[12];                       // the MRA pads both images to 8K: ignore the padding
wire        n_ok = wr_n && !(wr_a[12] && wr_a[11]);
genvar i;
generate
    for (i = 0; i < 4; i = i + 1) begin : lanes
        logic [3:0] mem [0:4095];
        logic [3:0] nq;
        wire        hi = i == 0 || i == 2;
        assign we[i] = (w_ok && wr_a[0] == (i >= 2)) || (n_ok && lane == i);
        always_ff @(posedge clk) begin
            if (we[i]) mem[{wr_n, wa}] <= wr_w && hi ? wr_d[7:4] : wr_d[3:0];
            nq <= mem[{nib, rd_a}];
        end
        assign q[15 - 4 * i -: 4] = nq;
    end
endgenerate

endmodule
