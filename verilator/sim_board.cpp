// ToaplanZ80 full-board sim. The shared driver (load, run, PPM capture, input map) is common/mister_sim.h;
// this file is the board_tb port wiring.
#include "Vboard_tb.h"
#include "common/mister_sim.h"

struct Core : ms::Board<Vboard_tb, Core> {
    static constexpr int  ports = 6, W = 320, H = 270;
    static constexpr long clk_hz = 48000000;                  // rtl/pll: outclk_0
    // as on MiSTer: index 0 (ROMs) is downloaded before index 1 sets the variant, so load with variant 0
    void pre_load(Vboard_tb *t, const ms::Bytes &cfg) { t->variant = 0; t->core_byte = cfg[64]; t->flags2 = cfg[3]; }
    void post_load(Vboard_tb *t, const ms::Bytes &cfg) { t->variant = cfg[0]; }
    void in_ports(Vboard_tb *t, const int *p)
    {
        t->in0 = p[0]; t->in1 = p[1]; t->in2 = p[2]; t->in3 = p[3]; t->in4 = p[4]; t->in5 = p[5];
    }
    // mahjong panel: --press=<100 + ctl_mahjong bit>@<frame>
    void frame_end(Vboard_tb *t, int f) { t->mjk = 0; for (int k = 0; k < 29; k++) if (pressed(100 + k, f)) t->mjk |= 1u << k; }
};

int main(int argc, char **argv) { Core c; return ms::run<Vboard_tb>(argc, argv, "tigerh", c); }
