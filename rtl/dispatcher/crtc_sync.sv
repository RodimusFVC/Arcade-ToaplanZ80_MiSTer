//============================================================================
//  crtc_sync - OSD H / V position for boards whose sync comes from a CRT controller
//  Copyright (C) 2026 Rodimus
//
//  Measures where the CRTC puts its syncs (pixels after hblank starts, lines after vblank starts) and makes them again
//  at that place plus the OSD offset, HS pixels / 3 lines wide.
//============================================================================

module crtc_sync #(parameter int HS = 28)
(
    input  logic       clk,
    input  logic       reset,
    input  logic       ce_pix,
    input  logic       hblank, vblank, hs_in, vs_in,
    input  logic [3:0] h_adj, v_adj,
    output logic       hs, vs
);

logic       hb_q, vb_q, hs_q, vs_q;
logic [8:0] hcnt, vcnt, hpos, vpos;
logic [5:0] hw;
wire signed [9:0] h_at = $signed({1'b0, hpos}) + $signed({{6{h_adj[3]}}, h_adj});
wire signed [9:0] v_at = $signed({1'b0, vpos}) + $signed({{6{v_adj[3]}}, v_adj});
wire signed [9:0] h_go = h_at < 10'sd2 ? 10'sd2 : h_at;     // stay behind the start of blanking
wire signed [9:0] v_go = v_at < 10'sd1 ? 10'sd1 : v_at;
wire signed [9:0] v_in = $signed({1'b0, vcnt}) - v_go;

always_ff @(posedge clk) if (ce_pix) begin
    hb_q <= hblank;  vb_q <= vblank;  hs_q <= hs_in;  vs_q <= vs_in;
    hcnt <= (hblank && !hb_q) ? 9'd0 : &hcnt ? hcnt : hcnt + 9'd1;
    if (vblank && !vb_q)      vcnt <= 9'd0;
    else if (hblank && !hb_q) vcnt <= &vcnt ? vcnt : vcnt + 9'd1;
    if (hs_in && !hs_q) hpos <= hcnt;
    if (vs_in && !vs_q) vpos <= vcnt;
    if ({1'b0, hcnt} == h_go) begin hs <= 1'b1; hw <= 6'(HS - 1); end
    else if (hw != 6'd0) hw <= hw - 6'd1;
    else hs <= 1'b0;
    vs <= vblank && v_in >= 10'sd0 && v_in < 10'sd3;
    if (reset) begin hs <= 1'b0; vs <= 1'b0; hw <= 6'd0; hcnt <= 9'd0; vcnt <= 9'd0; hpos <= 9'd20; vpos <= 9'd8; end
end

endmodule
