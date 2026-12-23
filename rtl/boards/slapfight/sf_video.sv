//============================================================================
//  sf_video - Tiger-Heli / Slap Fight / Guardian: scrolling 8x8 tiles, 16x16 sprites, fixed text
//             Performan (pf): one fixed 3-plane tile layer between two sprite layers
//  Copyright (C) 2026 Rodimus
//
//  Based on MAME slapfght_v.cpp (K.Wilkins, BSD-3-Clause)
//
//  6 MHz pixels, 388 x 270, 296 x 240 visible (pf: 5.33 MHz, 344 x 270, 256 x 240). clk = 48 MHz, 8 (pf: 9) clocks per
//  pixel (ph). Tiles and sprites are drawn for the next line into two line
//  buffers (pool blocks, one half shown while the other is drawn) from DDR3 rows; text is read live from block RAM.
//
//  Coordinates: hc / vc = beam. rx / ry = the board's own screen (beam, mirrored by the OSD CRT flip).
//  u / w = the tilemaps' screen (rx / ry, mirrored by the game's flip bit). Sprites work in rx / ry.
//============================================================================

module sf_video
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pf,
    input  logic  [3:0] ph,
    input  logic        cpu_wr,             // the CPU may write a RAM in this clock
    input  logic        pal_bank,           // pf: sprite colour bank

    input  logic        big_gfx,            // Slap Fight / Guardian: 4096 tiles, 1024 sprites (Tiger-Heli: half)
    input  logic        game_flip,
    input  logic        crt_flip,
    input  logic  [3:0] h_adj,
    input  logic  [3:0] v_adj,
    input  logic [15:0] scroll_x,
    input  logic  [7:0] scroll_y,

    output logic        vblank,             // lines 240-269
    output logic        vblank_start,       // one clock

    // RAM reads (one clock to q)
    output logic [10:0] bg_a,
    input  logic  [7:0] bg_code, bg_attr,
    output logic [10:0] tx_a,
    input  logic  [7:0] tx_code, tx_attr,
    output logic [10:0] spr_a,              // sprite RAM (copy source)
    input  logic  [7:0] spr_q,
    output logic [10:0] buf_wa,             // sprite buffer
    output logic  [7:0] buf_wd,
    output logic        buf_we,
    output logic [10:0] buf_ra,
    input  logic  [7:0] buf_q,

    // line buffers {half, rx}
    output logic  [9:0] ls_wa, ls_ra,
    output logic  [7:0] ls_wd,
    output logic        ls_we, ls_clr,
    input  logic  [7:0] ls_q,
    output logic  [9:0] lb_wa, lb_ra,
    output logic  [7:0] lb_wd,
    output logic        lb_we, lb_clr,
    input  logic  [7:0] lb_q,

    output logic [14:0] tx_rom_a,
    input  logic  [7:0] tx_rom_d,
    output logic [14:0] prom_a,
    input  logic  [7:0] prom_d,

    output logic  [1:0]       rr_req,       // 0 sprites, 1 tiles
    output logic  [1:0][24:0] rr_addr,
    input  logic  [1:0]       rr_gnt,
    input  logic  [1:0]       rr_rdy,
    input  logic [63:0]       rr_q,

    output logic        ce_pix,
    output logic  [7:0] video_r, video_g, video_b,
    output logic        video_hs, video_vs, video_hblank, video_vblank
);

localparam [24:0] SPR_BASE  = 25'h060000;
localparam [24:0] TILE_BASE = 25'h0A0000;

/////////////////////////////  raster  /////////////////////////////
logic [8:0] hc, vc;
wire        ph_end   = ph == (pf ? 4'd8 : 4'd7);
wire  [8:0] h_vis_n  = pf ? 9'd256 : 9'd296;
wire  [8:0] h_mir    = h_vis_n - 9'd1;
wire        h_end    = hc == (pf ? 9'd343 : 9'd387);
wire        line_end = ph_end && h_end;

always_ff @(posedge clk) begin
    if (ph_end)     hc <= h_end ? 9'd0 : hc + 9'd1;
    if (line_end)   vc <= vc == 9'd269 ? 9'd0 : vc + 9'd1;
    if (reset) begin hc <= 9'd0; vc <= 9'd0; end
end

assign vblank       = vc >= 9'd240;
assign vblank_start = line_end && vc == 9'd239;

wire [8:0] hs_at = (pf ? 9'd274 : 9'd320) + {{5{h_adj[3]}}, h_adj};
wire [8:0] vs_at = 9'd251 + {{5{v_adj[3]}}, v_adj};

wire       h_vis = hc < h_vis_n;
wire [8:0] rx    = crt_flip ? h_mir - hc : hc;
wire [8:0] u     = game_flip ? h_mir - rx : rx;
wire [7:0] ry    = crt_flip ? 8'd239 - vc[7:0] : vc[7:0];
wire [7:0] w     = game_flip ? 8'd239 - ry : ry;

// line drawn now, shown next
wire [8:0] nl      = vc == 9'd269 ? 9'd0 : vc + 9'd1;
wire       nl_vis  = nl < 9'd240;
wire [7:0] nry     = crt_flip ? 8'd239 - nl[7:0] : nl[7:0];
wire [7:0] nw      = game_flip ? 8'd239 - nry : nry;
wire       half    = nl[0];
logic      go;
always_ff @(posedge clk) go <= ph == 4'd0 && hc == 9'd0 && nl_vis && !reset;

/////////////////////////////  sprite buffer copy (line 268)  /////////////////////////////
// The sprites shown in a frame are those in RAM at the end of vblank. Line 0 is drawn in line 269, so copy in line 268.
// No read in a clock the CPU may write, so the two block ports never meet.
logic [11:0] cp;
logic        cp_v;
logic [10:0] cp_a;
wire         cp_rd = vc == 9'd268 && !cp[11] && !cpu_wr;
assign spr_a  = cp[10:0];
assign buf_wa = cp_a;
assign buf_wd = spr_q;
assign buf_we = cp_v;
always_ff @(posedge clk) begin
    cp_v <= cp_rd;
    cp_a <= cp[10:0];
    if (vc != 9'd268) cp <= 12'd0;
    else if (cp_rd)   cp <= cp + 12'd1;
end

/////////////////////////////  sprites  /////////////////////////////
// Scan the 512 entries (y first, one entry per clock), queue the DDR3 rows of those on the line, draw them in order.
// pf: attribute bits 7:6 = layer (7: above the tiles) and order inside it (6), so two passes over the list; the layers go
// to their own line buffers. A pf row is 3 reads (one per bitplane).
typedef enum logic [2:0] {S_IDLE, S_Y, S_TEST, S_CODE, S_X, S_ATTR, S_PUSH} sst_t;
sst_t        ss;
logic  [8:0] sn;
logic  [1:0] sb, s_pl;
logic        s_pass;
logic  [3:0] s_row;
logic  [7:0] s_code, s_x, s_at;
logic        s_new;                         // attribute on the RAM output (first S_PUSH clock), held in s_at_r after that
logic  [7:0] s_at_r;
assign s_at   = s_new ? buf_q : s_at_r;
wire   [8:0] sn1 = sn + 9'd1;
assign buf_ra = {ss == S_TEST ? sn1 : sn, sb};

// top line of the sprite, -17..238 (flipped: (223 - y) & FF, above 248 = -8..-1)
wire signed [9:0] sy0 = game_flip ? $signed({2'b00, 8'd223 - buf_q}) : $signed({2'b00, buf_q}) - 10'sd17;
wire signed [9:0] sy  = (sy0 > 10'sd248 && !pf) ? sy0 - 10'sd256 : sy0;
wire signed [9:0] sdy = $signed({2'b00, nry}) - sy;

wire signed [10:0] x9  = $signed({2'b00, s_at[0] & !pf, s_x});
wire signed [10:0] sx  = game_flip ? 11'sd297 - x9 : x9 - 11'sd13;
wire         [9:0] scode = {s_at[7] & big_gfx, s_at[6], s_code};
wire         [3:0] scol  = pf ? {pal_bank, s_at[0], s_at[2:1]} : s_at[4:1];
wire               s_skip = pf && s_at[6] != s_pass;

logic        sq_push, sq_full, sq_valid, sq_pop;
logic [20:0] sq_meta;                       // plane, row, layer, half, colour, x
logic [63:0] sq_row;
wire  [24:0] s_addr = pf ? SPR_BASE + {10'd0, s_pl, s_code, s_row, 1'b0} : SPR_BASE + {8'd0, scode, s_row, 3'b000};
assign sq_push = ss == S_PUSH && !s_skip && !sq_full && !go;

sf_rowq #(.MW(21)) spr_rows
(
    .clk(clk), .reset(reset),
    .push(sq_push), .push_addr(s_addr), .push_meta({s_pl, s_row[1:0], s_at[7] & pf, half, scol, sx}),
    .full(sq_full),
    .rr_req(rr_req[0]), .rr_addr(rr_addr[0]), .rr_gnt(rr_gnt[0]), .rr_rdy(rr_rdy[0]), .rr_q(rr_q),
    .valid(sq_valid), .meta(sq_meta), .row(sq_row), .pop(sq_pop)
);

wire s_last = &sn && (!pf || s_pass);
always_ff @(posedge clk) begin
    case (ss)
        S_Y:    ss <= S_TEST;                               // y read issued
        S_TEST:
            if (sdy >= 10'sd0 && sdy < 10'sd16) begin
                s_row <= game_flip ? 4'd15 - sdy[3:0] : sdy[3:0];
                sb    <= 2'd0;
                ss    <= S_CODE;
            end else begin
                sn <= sn1;
                if (&sn)    s_pass <= 1'b1;
                if (s_last) ss <= S_IDLE;
            end
        S_CODE: begin sb <= 2'd1; ss <= S_X;    end         // code read issued
        S_X:    begin s_code <= buf_q; sb <= 2'd2; ss <= S_ATTR; end
        S_ATTR: begin s_x <= buf_q; sb <= 2'd3; ss <= S_PUSH; s_new <= 1'b1; s_pl <= 2'd0; end
        S_PUSH: begin
            s_new <= 1'b0;
            if (sq_push) s_pl <= s_pl + 2'd1;
            if (s_skip || (sq_push && (!pf || s_pl == 2'd2))) begin
                sn <= sn1;
                if (&sn) s_pass <= 1'b1;
                ss <= s_last ? S_IDLE : S_Y;
            end
        end
        default: ;
    endcase
    if (s_new) s_at_r <= buf_q;
    if (go) begin ss <= S_Y; sn <= 9'd0; sb <= 2'd3; s_pass <= 1'b0; s_new <= 1'b0; end
    if (reset) begin ss <= S_IDLE; s_new <= 1'b0; end
end

// draw: 16 pixels a row, one per clock, later sprites over earlier ones
logic  [3:0] sd_i;
logic [15:0] sd_p0, sd_p1;                  // pf: planes already received
wire         sd_ok  = sq_meta[15] == half && nl_vis;        // a row that came too late for its line is dropped
wire         sd_hold = pf && sq_meta[20:19] != 2'd2;        // pf plane 0 / 1: keep it, nothing to draw yet
wire   [3:0] sd_p   = game_flip ? 4'd15 - sd_i : sd_i;
wire signed [10:0] sd_x = $signed(sq_meta[10:0]) + $signed({7'd0, sd_i});
wire   [2:0] sd_b   = 3'd7 - sd_p[2:0];
wire  [31:0] sd_w   = sd_p[3] ? sq_row[63:32] : sq_row[31:0];
wire  [15:0] sd_h   = sq_row[{sq_meta[18:17], 4'd0} +: 16];
wire   [3:0] sd_hb  = {sd_p[3], sd_b};
wire   [3:0] sd_pix = pf ? {1'b0, sd_p0[sd_hb], sd_p1[sd_hb], sd_h[sd_hb]} :
                           {sd_w[{2'd0, sd_b}], sd_w[{2'd1, sd_b}], sd_w[{2'd2, sd_b}], sd_w[{2'd3, sd_b}]};
wire         sd_we  = sq_valid && sd_ok && !sd_hold && sd_pix != 4'd0 && sd_x >= 11'sd0 && sd_x < $signed({2'b00, h_vis_n});
wire   [7:0] sd_d   = pf ? {1'b1, sq_meta[14:11], sd_pix[2:0]} : {sq_meta[14:11], sd_pix};
assign sq_pop = sq_valid && (!sd_ok || sd_hold || sd_i == 4'd15);
assign ls_wa  = {half, sd_x[8:0]};
assign ls_wd  = sd_d;
assign ls_we  = sd_we && !sq_meta[16];
always_ff @(posedge clk) begin
    if (sq_valid && sd_hold) begin
        if (sq_meta[19]) sd_p1 <= sd_h; else sd_p0 <= sd_h;
    end
    if (reset || !sq_valid || sq_pop) sd_i <= 4'd0;
    else                              sd_i <= sd_i + 4'd1;
end

/////////////////////////////  scrolling tiles  /////////////////////////////
logic  [8:0] bx;                            // scroll_x taken at the line start
logic  [7:0] by;
logic  [5:0] bk;                            // tile 0-37 across the line
logic        b_run, b_rd;                   // b_rd: the RAM output is tile bk's
assign bg_a = {by[7:3], bx[8:3] + bk};

wire  [11:0] bcode = {bg_attr[3] & big_gfx, bg_attr[2:0], bg_code};
logic        bq_push, bq_full, bq_valid, bq_pop;
logic [14:0] bq_meta;                       // half, colour, first pixel (u)
logic [63:0] bq_row;
wire signed [9:0] bu = $signed({1'b0, bk, 3'b000}) - $signed({7'd0, bx[2:0]});
assign bq_push = b_run && b_rd && !bq_full && !go;

sf_rowq #(.MW(15)) bg_rows
(
    .clk(clk), .reset(reset),
    .push(bq_push), .push_addr(TILE_BASE + {8'd0, bcode, by[2:0], 2'b00}), .push_meta({half, bg_attr[7:4], bu}),
    .full(bq_full),
    .rr_req(rr_req[1]), .rr_addr(rr_addr[1]), .rr_gnt(rr_gnt[1]), .rr_rdy(rr_rdy[1]), .rr_q(rr_q),
    .valid(bq_valid), .meta(bq_meta), .row(bq_row), .pop(bq_pop)
);

always_ff @(posedge clk) begin
    b_rd <= b_run && !cpu_wr && !bq_push;
    if (bq_push) begin
        bk <= bk + 6'd1;
        if (bk == 6'd37) b_run <= 1'b0;
    end
    if (go) begin
        bx    <= scroll_x[8:0];
        by    <= nw + scroll_y + (game_flip ? 8'd1 : 8'd17);
        bk    <= 6'd0;
        b_run <= !pf;
        b_rd  <= 1'b0;
    end
    if (reset) begin b_run <= 1'b0; b_rd <= 1'b0; end
end

logic  [2:0] bd_i;
wire         bd_ok = bq_meta[14] == half && nl_vis;
wire signed [9:0] bd_u = $signed(bq_meta[9:0]) + $signed({7'd0, bd_i});
wire   [8:0] bd_x  = game_flip ? 9'd295 - bd_u[8:0] : bd_u[8:0];
wire   [2:0] bd_b  = 3'd7 - bd_i;
wire  [31:0] bd_w  = by[0] ? bq_row[63:32] : bq_row[31:0];
assign bq_pop = bq_valid && (!bd_ok || bd_i == 3'd7);
assign lb_wa  = pf ? ls_wa : {half, bd_x};              // pf: the sprite layer above the tiles
assign lb_wd  = pf ? sd_d : {bq_meta[13:10], bd_w[{2'd0, bd_b}], bd_w[{2'd1, bd_b}], bd_w[{2'd2, bd_b}], bd_w[{2'd3, bd_b}]};
assign lb_we  = pf ? sd_we && sq_meta[16] : bq_valid && bd_ok && bd_u >= 10'sd0 && bd_u < 10'sd296;
always_ff @(posedge clk) begin
    if (reset || !bq_valid || bq_pop) bd_i <= 3'd0;
    else                              bd_i <= bd_i + 3'd1;
end

/////////////////////////////  pixel  /////////////////////////////
// ph 0 RAM / line buffer read, 1 latch, 2-3 (pf 2-4) text ROM planes, 4 (5) pick the pen, 5-7 (6-8) PROMs R G B,
// 0 output (one pixel late)
wire  [7:0] ty = w + (game_flip ? 8'd0 : 8'd16);
logic [7:0] t_code, t_attr, spix, bpix, pen;
logic [1:0] t_hi;
logic [3:0] p_r, p_g;
logic       d_hb, d_vb;
wire  [3:0] pp = pf ? ph - 4'd1 : ph;       // phase of the pen / PROM steps

assign tx_a     = {ty[7:3], u[8:3]};
assign tx_rom_a = {ph == 4'd4, ph == 4'd3, t_attr[1:0], t_code, ty[2:0]};
assign prom_a   = {5'b11000, pp == 4'd7 ? 2'd2 : pp == 4'd6 ? 2'd1 : 2'd0, pen};
assign ls_ra    = {vc[0], rx};
assign lb_ra    = {vc[0], rx};
assign ls_clr   = ph == 4'd4 && h_vis && !vblank;           // read at ph 0, cleared on the same port
assign lb_clr   = ls_clr && pf;

wire        t_lo = tx_rom_d[3'd7 - u[2:0]];
wire  [2:0] pt   = {t_hi, t_lo};
// 4-bit resistor DAC: 0E 1F 43 8F
function automatic logic [7:0] dac(input logic [3:0] v);
    dac = (v[0] ? 8'h0E : 8'h00) + (v[1] ? 8'h1F : 8'h00) + (v[2] ? 8'h43 : 8'h00) + (v[3] ? 8'h8F : 8'h00);
endfunction

always_ff @(posedge clk) begin
    ce_pix <= 1'b0;
    if (ph == 4'd1) begin
        t_code <= tx_code; t_attr <= tx_attr;
        spix   <= ls_q;    bpix   <= lb_q;
    end
    if (ph == 4'd3 || (pf && ph == 4'd4)) t_hi <= {t_hi[0], t_lo};      // first ROM = highest plane
    if (pp == 4'd4) begin
        if (pf) pen <= bpix[2:0] != 3'd0 ? bpix : pt != 3'd0 ? {1'b0, t_attr[6:3], pt} :
                       spix[2:0] != 3'd0 ? spix : {1'b0, t_attr[6:3], 3'd0};
        else    pen <= pt[1:0] != 2'd0 ? {t_attr[7:2], pt[1:0]} : spix[3:0] != 4'd0 ? spix : bpix;
    end
    if (pp == 4'd6) p_r <= prom_d[3:0];
    if (pp == 4'd7) p_g <= prom_d[3:0];
    if (ph == 4'd0) begin
        ce_pix       <= 1'b1;
        video_r      <= dac(p_r);
        video_g      <= dac(p_g);
        video_b      <= dac(prom_d[3:0]);
        video_hblank <= d_hb;
        video_vblank <= d_vb;
        video_hs     <= hc >= hs_at && hc < hs_at + (pf ? 9'd25 : 9'd28);
        video_vs     <= vc >= vs_at && vc < vs_at + 9'd3;
    end
    if (ph_end) begin d_hb <= !h_vis; d_vb <= vblank; end
    if (reset) begin d_hb <= 1'b1; d_vb <= 1'b1; video_hblank <= 1'b1; video_vblank <= 1'b1; end
end

endmodule
