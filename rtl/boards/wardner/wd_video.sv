//============================================================================
//  wd_video - Wardner / Pyros video: background, foreground and text tilemaps, mixed with the SCU's sprites
//  Copyright (C) 2026 Rodimus
//
//  Based on MAME twincobr_v.cpp (Quench, BSD-3-Clause)
//
//  7 MHz pixels, clk = 42 MHz, 6 clocks per pixel (ph). The HD6845S makes the raster; this module counts its lines and
//  pixels. Background and foreground are drawn one line ahead into line buffers from DDR3 rows; text comes live from block
//  RAM (three planes: two in ROM port A, one in port C). The sprite line buffer is filled by the SCU, one line ahead.
//
//  hx / vy = beam. rx / ry = the board's screen (beam, mirrored by the OSD CRT flip). u / w = the tilemaps' screen (rx / ry,
//  mirrored by the game's flip bit; sprites are not).
//============================================================================

module wd_video
(
    input  logic        clk,
    input  logic        reset,
    input  logic  [2:0] ph,
    input  logic        cpu_wr,             // the CPU may write a RAM in this clock

    input  logic        c_hblank, c_vblank, // from the CRTC, change at a pixel boundary
    input  logic        display_on, game_flip, crt_flip,
    input  logic        bg_bank, fg_bank,
    input  logic [15:0] bg_sx, bg_sy, fg_sx, fg_sy, tx_sx, tx_sy,

    output logic [13:0] bg_a,               // byte addresses, one clock to q
    input  logic  [7:0] bg_q,
    output logic [12:0] fg_a,
    input  logic  [7:0] fg_q,
    output logic [11:0] tx_a,
    input  logic  [7:0] tx_q,
    output logic [11:0] pal_a,
    input  logic  [7:0] pal_q,
    output logic [14:0] ch_a,               // text ROM, planes 0 / 1
    input  logic  [7:0] ch_d,
    output logic [13:0] ch2_a,              // text ROM, plane 2
    input  logic  [7:0] ch2_d,

    output logic  [9:0] lb_wa, lf_wa, l_ra, // line buffers {half, rx}
    output logic  [7:0] lb_wd, lf_wd,
    output logic        lb_we, lf_we,
    input  logic  [7:0] lb_q, lf_q,

    output logic        s_ls,               // SCU: start drawing line s_ly into half s_half
    output logic  [8:0] s_ly,
    output logic        s_half,
    input  logic [15:0] s_q,                // sprite line buffer at l_ra: {taken, priority, 01, colour, pixel}
    output logic        s_clr,

    output logic  [1:0]       rr_req,       // 0 background, 1 foreground
    output logic  [1:0][24:0] rr_addr,
    input  logic  [1:0]       rr_gnt,
    input  logic  [1:0]       rr_rdy,
    input  logic [63:0]       rr_q,

    output logic        ce_pix,
    output logic  [7:0] video_r, video_g, video_b,
    output logic        video_hblank, video_vblank
);

localparam [24:0] FG_BASE = 25'h0A0000;
localparam [24:0] BG_BASE = 25'h0C0000;

/////////////////////////////  raster  /////////////////////////////
logic       hb_q, vb_q;
logic [8:0] hx, vy, vbn, vb_len;            // vbn: blank lines so far, vb_len: blank lines of the last frame
wire        px_end = ph == 3'd5;
wire        l_start = px_end && hb_q && !c_hblank;          // first pixel of a line, blank lines too
wire  [8:0] vy_n   = vb_q ? 9'd0 : vy + 9'd1;
wire        first  = c_vblank && vbn + 9'd1 == vb_len;      // last blank line: prepare line 0
logic       go;
logic [7:0] nl;                             // line being prepared

always_ff @(posedge clk) begin
    go <= 1'b0;
    if (px_end) begin
        hb_q <= c_hblank;
        hx   <= c_hblank ? 9'd0 : hb_q ? 9'd0 : hx + 9'd1;
        if (l_start) begin
            vb_q <= c_vblank;
            if (c_vblank) vbn <= vb_q ? vbn + 9'd1 : 9'd1;
            else begin
                vy <= vy_n;
                if (vb_q) vb_len <= vbn + 9'd1;
            end
            if (first || (!c_vblank && vy_n < 9'd239)) begin
                go <= 1'b1;
                nl <= first ? 8'd0 : vy_n[7:0] + 8'd1;
            end
        end
    end
    if (reset) begin
        hb_q <= 1'b1; vb_q <= 1'b1; hx <= 9'd0; vy <= 9'd0; vbn <= 9'd0; vb_len <= 9'd0; go <= 1'b0; nl <= 8'd0;
    end
end

wire  [8:0] rx  = crt_flip ? 9'd319 - hx : hx;
wire  [7:0] ry  = crt_flip ? 8'd239 - vy[7:0] : vy[7:0];
wire  [8:0] u   = game_flip ? 9'd319 - rx : rx;
wire  [7:0] w   = game_flip ? 8'd239 - ry : ry;
wire  [7:0] nry = crt_flip ? 8'd239 - nl : nl;
wire  [7:0] nw  = game_flip ? 8'd239 - nry : nry;
wire  [8:0] dx  = game_flip ? 9'd134 : 9'd55;
wire  [8:0] dy  = game_flip ? 9'd243 : 9'd30;
wire        half = nl[0];
assign s_ls   = go;
assign s_ly   = {1'b0, nry};
assign s_half = half;

/////////////////////////////  background and foreground  /////////////////////////////
wire [14:0] bg_ta, fg_ta;
assign bg_a = {bg_bank, bg_ta[12:0]};
assign fg_a = fg_ta[12:0];

wd_layer bg_layer
(
    .clk(clk), .reset(reset), .go(go), .half(half), .cpu_wr(cpu_wr), .flip(game_flip), .base(BG_BASE), .bank(1'b0),
    .mx(dx + bg_sx[8:0]), .my({1'b0, nw} + dy + bg_sy[8:0]),
    .ram_a(bg_ta), .ram_q(bg_q), .lb_a(lb_wa), .lb_d(lb_wd), .lb_we(lb_we),
    .rr_req(rr_req[0]), .rr_addr(rr_addr[0]), .rr_gnt(rr_gnt[0]), .rr_rdy(rr_rdy[0]), .rr_q(rr_q)
);
wd_layer fg_layer
(
    .clk(clk), .reset(reset), .go(go), .half(half), .cpu_wr(cpu_wr), .flip(game_flip), .base(FG_BASE), .bank(fg_bank),
    .mx(dx + fg_sx[8:0]), .my({1'b0, nw} + dy + fg_sy[8:0]),
    .ram_a(fg_ta), .ram_q(fg_q), .lb_a(lf_wa), .lb_d(lf_wd), .lb_we(lf_we),
    .rr_req(rr_req[1]), .rr_addr(rr_addr[1]), .rr_gnt(rr_gnt[1]), .rr_rdy(rr_rdy[1]), .rr_q(rr_q)
);

/////////////////////////////  pixel  /////////////////////////////
// ph 0 / 1 text RAM low / high byte, 2 / 3 / 4 text ROM; next pixel: 0 pick the pen, 1 / 2 palette low / high, 4 output.
// The text's 8-pixel tile is read again for every pixel, so any scroll and both flips need nothing special.
wire  [8:0] tmx = u + dx + tx_sx[8:0];
wire  [7:0] tmy = w + dy[7:0] + tx_sy[7:0];
logic [7:0] t_lo;
logic [15:0] t_w;
logic [2:0] t_b;
logic       t_p0, t_p1, t_p2;
logic [7:0] pb, pf;
logic [15:0] ps;
logic       v1_hb, v1_vb, v2_hb, v2_vb;
logic [10:0] pen;
logic [7:0] c_lo;
wire  [2:0] tpix = {t_p0, t_p1, t_p2};
wire  [1:0] spri = ps[14] ? ps[13:12] : 2'd0;

assign tx_a  = {tmy[7:3], tmx[8:3], ph != 3'd0};
assign ch_a  = {ph == 3'd4, t_w[10:0], tmy[2:0]};
assign ch2_a = {t_w[10:0], tmy[2:0]};
assign l_ra  = {vy[0], rx};
assign s_clr = ph == 3'd4 && !hb_q && !vb_q;                // read at ph 0-3, cleared on the same port
assign pal_a = {pen, ph != 3'd1};

always_ff @(posedge clk) begin
    ce_pix <= 1'b0;
    case (ph)
        3'd0: begin                                         // pen of the previous pixel
            pen <= spri == 2'd3        ? {1'b0, ps[9:0]} :
                   tpix != 3'd0        ? {3'b110, t_w[15:11], tpix} :
                   spri == 2'd2        ? {1'b0, ps[9:0]} :
                   pf[3:0] != 4'd0     ? {3'b101, pf} :
                   spri == 2'd1        ? {1'b0, ps[9:0]} : {3'b100, pb};
            v2_hb <= v1_hb;
            v2_vb <= v1_vb;
        end
        3'd1: t_lo <= tx_q;
        3'd2: begin t_w <= {tx_q, t_lo}; c_lo <= pal_q; end
        3'd3: begin
            ce_pix       <= 1'b1;
            video_r      <= display_on ? {c_lo[4:0], c_lo[4:2]} : 8'd0;
            video_g      <= display_on ? {pal_q[1:0], c_lo[7:5], pal_q[1:0], c_lo[7]} : 8'd0;
            video_b      <= display_on ? {pal_q[6:2], pal_q[6:4]} : 8'd0;
            video_hblank <= v2_hb;
            video_vblank <= v2_vb;
            pb <= lb_q;
            pf <= lf_q;
            ps <= s_q;
            t_b <= 3'd7 - tmx[2:0];
        end
        3'd4: begin t_p0 <= ch_d[t_b]; t_p2 <= ch2_d[t_b]; end
        default: begin                                      // ph 5
            t_p1  <= ch_d[t_b];
            v1_hb <= hb_q;
            v1_vb <= vb_q;
        end
    endcase
    if (reset) begin v1_hb <= 1'b1; v1_vb <= 1'b1; v2_hb <= 1'b1; v2_vb <= 1'b1; video_hblank <= 1'b1; video_vblank <= 1'b1; end
end

endmodule

// One 64 x 64 tilemap of 8 x 8 x 4 bpp tiles: draw 320 pixels of one line into a line buffer half.
module wd_layer
(
    input  logic        clk,
    input  logic        reset,
    input  logic        go,
    input  logic        half,
    input  logic        cpu_wr,
    input  logic        flip,
    input  logic [24:0] base,
    input  logic        bank,
    input  logic  [8:0] mx, my,             // map position of the first pixel
    output logic [14:0] ram_a,
    input  logic  [7:0] ram_q,
    output logic  [9:0] lb_a,
    output logic  [7:0] lb_d,
    output logic        lb_we,
    output logic        rr_req,
    output logic [24:0] rr_addr,
    input  logic        rr_gnt,
    input  logic        rr_rdy,
    input  logic [63:0] rr_q
);

logic  [8:0] bx, by;
logic  [5:0] bk;                            // tile 0-40 across the line
logic        run, hi, rd, q_hi;             // rd: the RAM output is the byte asked for (q_hi: the high one)
logic  [7:0] lo;
wire   [5:0] col = bx[8:3] + bk;
assign ram_a = {2'b00, by[8:3], col, hi};

logic        push, full, valid, pop;
logic [16:0] meta;                          // half, y bit 0, colour, first pixel (11 bits)
logic [63:0] row;
wire  [15:0] tw = {ram_q, lo};
wire signed [10:0] u0 = $signed({2'b00, bk, 3'b000}) - $signed({8'd0, bx[2:0]});
assign push = run && rd && q_hi && !full && !go;

sf_rowq #(.MW(17)) rows
(
    .clk(clk), .reset(reset),
    .push(push), .push_addr(base + {7'd0, bank, tw[11:0], by[2:0], 2'b00}), .push_meta({half, by[0], tw[15:12], u0}),
    .full(full),
    .rr_req(rr_req), .rr_addr(rr_addr), .rr_gnt(rr_gnt), .rr_rdy(rr_rdy), .rr_q(rr_q),
    .valid(valid), .meta(meta), .row(row), .pop(pop)
);

always_ff @(posedge clk) begin
    rd   <= run && !cpu_wr && !push;
    q_hi <= hi;
    if (rd && !q_hi && !hi) begin lo <= ram_q; hi <= 1'b1; rd <= 1'b0; end
    if (push) begin
        hi <= 1'b0;
        bk <= bk + 6'd1;
        if (bk == 6'd40) run <= 1'b0;
    end
    if (go) begin bx <= mx; by <= my; bk <= 6'd0; hi <= 1'b0; run <= 1'b1; rd <= 1'b0; end
    if (reset) begin run <= 1'b0; rd <= 1'b0; hi <= 1'b0; end
end

logic  [2:0] i;
wire         ok = meta[16] == half;                         // a row that came too late for its line is dropped
wire signed [10:0] u = $signed(meta[10:0]) + $signed({8'd0, i});
wire   [8:0] x  = flip ? 9'd319 - u[8:0] : u[8:0];
wire   [2:0] b  = 3'd7 - i;
wire  [31:0] w  = meta[15] ? row[63:32] : row[31:0];
assign pop   = valid && (!ok || i == 3'd7);
assign lb_a  = {half, x};
assign lb_d  = {meta[14:11], w[{2'd0, b}], w[{2'd1, b}], w[{2'd2, b}], w[{2'd3, b}]};
assign lb_we = valid && ok && u >= 11'sd0 && u < 11'sd320;
always_ff @(posedge clk) begin
    if (reset || !valid || pop) i <= 3'd0;
    else                        i <= i + 3'd1;
end

endmodule
