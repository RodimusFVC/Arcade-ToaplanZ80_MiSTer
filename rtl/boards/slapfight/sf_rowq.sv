//============================================================================
//  sf_rowq - ordered queue of 8-byte graphics rows from the dispatcher's rom_rows (up to 4 in flight or waiting)
//  Copyright (C) 2026 Rodimus
//
//  push with addr / meta while !full; the rows come out in push order with their meta: take one with pop while valid.
//============================================================================

module sf_rowq #(parameter int MW = 16)
(
    input  logic          clk,
    input  logic          reset,

    input  logic          push,
    input  logic   [24:0] push_addr,
    input  logic [MW-1:0] push_meta,
    output logic          full,

    output logic          rr_req,
    output logic   [24:0] rr_addr,
    input  logic          rr_gnt,
    input  logic          rr_rdy,
    input  logic   [63:0] rr_q,

    output logic          valid,
    output logic [MW-1:0] meta,
    output logic   [63:0] row,
    input  logic          pop
);

logic [MW-1:0] meta_q [0:3];
logic   [63:0] row_q  [0:3];
logic    [1:0] wp, dp, rp;                  // push, data, pop
logic    [2:0] used, ready;                 // entries pushed and not popped, entries with data
logic          asking;                      // rr_addr must hold until its gnt

assign full  = used == 3'd4 || asking;
assign valid = ready != 3'd0;
assign meta  = meta_q[rp];
assign row   = row_q[rp];

always_ff @(posedge clk) begin
    rr_req <= 1'b0;
    if (reset) begin
        wp <= 2'd0; dp <= 2'd0; rp <= 2'd0;
        used <= 3'd0; ready <= 3'd0; asking <= 1'b0;
    end else begin
        if (push) begin
            meta_q[wp] <= push_meta;
            wp         <= wp + 2'd1;
            rr_addr    <= push_addr;
            rr_req     <= 1'b1;
            asking     <= 1'b1;
        end else if (rr_gnt) asking <= 1'b0;
        if (rr_rdy) begin
            row_q[dp] <= rr_q;
            dp        <= dp + 2'd1;
        end
        if (pop) rp <= rp + 2'd1;
        used  <= used  + {2'd0, push}   - {2'd0, pop};
        ready <= ready + {2'd0, rr_rdy} - {2'd0, pop};
    end
end

endmodule
