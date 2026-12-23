#!/usr/bin/env python3
"""Generate MRAs for the ToaplanZ80 core straight from MAME source. Engine: RodimusCoresMaster_MiSTer/tools/mra_lib.py
(its docstring has the release layout, the ioctl index map and the game-ID block).

Usage:
    gen_mra.py <releases_dir> [set ...]      (no sets: every supported set)
    gen_mra.py --check                       every GAME() in DRIVERS accounted for, every ROM_START parsed

Index-0 map = the dispatcher's Shared ROM blocks (address-only decode, same for every variant):
    00000 main CPU program (block A; 8000 Wardner text)        10000 sound CPU program (block B)      18000 text tiles (block C)
    1E000 colour / priority PROMs (block C) 20000 MC68705 EPROM (inside the MCU)   22000 TMS320C10 program (inside the DSP)
    24000 the same, bootleg nibble PROMs    30000 Wardner banked main ROM (DDR3)   60000 sprites (DDR3)
    A0000 scroll tiles (DDR3)
Game-ID byte 64 = machine sub-configuration (SUPPORTED below).
"""
import re
import sys
sys.path.insert(0, "/Work/Projects/RodimusCoresMaster_MiSTer/tools")
import mra_lib

SF, WD, MJ, MS = "slapfght.cpp", "wardner.cpp", "mjsister.cpp", "slapfght_ms.cpp"


class Core(mra_lib.Core):
    RBF = "ToaplanZ80"
    DRIVERS = [SF, WD, MJ, MS]
    PER_DRIVER = True
    MACRO_HEADERS = ["toaplipt.h"]
    # planned core clocks: 48 MHz (Performan / Tiger-Heli / Slap Fight / Guardian / Mahjong Sisters), 42 MHz (Wardner)
    CLK_HZ, FRAME_HZ = 48_000_000, 6_000_000 / (388 * 270)
    ART_NATIVE = (296, 240)         # alcon artwork set (the only zip)
    ROM_PARALLEL = {
        "audiocpu": "sound Z80 fetches while the main Z80 fetches (block B)",
        "chars01": "text planes 0 / 1 read with plane 2 while both Z80s fetch (block A, idle half)",
        "chars2": "text plane 2 read with planes 0 / 1 (block C)",
        "gfx1": "text layer renderer reads while both Z80s fetch (block C)",
        "proms": "colour lookup on every pixel (block C port B)",
        "bmcu:mcu": "EPROM inside mc68705p3, fetched while both Z80s fetch",
        "dsp:dsp": "program store inside the TMS320C10",
        "dsp_nib": "bootleg DSP program as its nibble PROMs (merged into the DSP store on load)",
    }
    ROM_OFFCHIP = {
        "mainbank": "Wardner 8000-FFFF banks (b25-18 / 19 / 30): DDR3, main Z80 waits",
        "gfx3": "Slap Fight family sprites: DDR3 row port",
        "scu": "Wardner sprites: DDR3 row port",
        "gfx2": "Slap Fight family scroll tiles: DDR3 row port",
        "pf_sprites": "Performan sprites (its gfx2, 3 planes): DDR3 row port",
        "fg_tiles": "Wardner FG tiles: DDR3 row port",
        "bg_tiles": "Wardner BG tiles: DDR3 row port",
        "banked": "Mahjong Sisters 8000-FFFF banks: DDR3, main Z80 waits",
        "samples": "Mahjong Sisters DAC samples (11.7 kHz): DDR3 byte port",
    }
    REGIONS = {                     # region -> (index 0 base, size)
        "maincpu": (0x00000, 0x10000),
        "audiocpu": (0x10000, 0x8000),
        "gfx1": (0x18000, 0x6000),
        "proms": (0x1E000, 0x1000),
        "bmcu:mcu": (0x20000, 0x800),
        "dsp:dsp": (0x22000, 0x2000),
        "dsp_nib": (0x24000, 0x2000),
        "chars01": (0x08000, 0x8000),       # text planes 0 / 1 and 2 in ROM space Wardner leaves idle
        "chars2": (0x18000, 0x4000),
        "mainbank": (0x30000, 0x30000),
        "gfx3": (0x60000, 0x40000),
        "pf_sprites": (0x60000, 0x40000),
        "scu": (0x60000, 0x40000),
        "gfx2": (0xA0000, 0x40000),
        "fg_tiles": (0xA0000, 0x20000),
        "bg_tiles": (0xC0000, 0x20000),
        "banked": (0x30000, 0x20000),
        "samples": (0x60000, 0x20000),
    }
    # 4 bitplanes side by side in DDR3: one 8-byte row = a whole 16-pixel sprite line, or two 8-pixel tile lines
    INTERLEAVE = {(SF, "gfx2"): 4, (SF, "gfx3"): 4, (WD, "scu"): 4, (WD, "fg_tiles"): 4, (WD, "bg_tiles"): 4}
    IGNORED_REGIONS = {"plds", "proms2", "user1", "cpu2", "mcu"}
    # (driver, machine, init) -> (board variant, sub-configuration)
    SUPPORTED = {
        (SF, "perfrman", "empty_init"): (1, 0),
        (SF, "tigerh", "empty_init"): (2, 0),
        (SF, "tigerhb1", "empty_init"): (2, 1),
        (SF, "tigerhb2", "empty_init"): (2, 2),
        (SF, "tigerhb4", "empty_init"): (2, 9),
        (SF, "slapfigh", "empty_init"): (2, 3),
        (SF, "slapfigha", "empty_init"): (2, 4),
        (SF, "slapfighb1", "empty_init"): (2, 5),
        (SF, "slapfighb2", "empty_init"): (2, 6),
        (SF, "getstarb1", "init_getstarb1"): (2, 7),
        (SF, "getstarb2", "init_getstarb2"): (2, 8),
        (WD, "wardner", "empty_init"): (3, 0),
        (MJ, "mjsister", "empty_init"): (4, 0),
    }
    NIBBLE_PROMS = {"dsp:dsp": "dsp_nib"}       # Wardner bootlegs: DSP program as 8 nibble PROMs, sent as they are
    WORKING_HERE = {"tigerhb4"}     # MAME flags it NOT_WORKING: its protection is not emulated there, it is on our board
    SKIP = {
        "slapfighm": "out of scope: modular bootleg, MACHINE_NOT_WORKING + MACHINE_NO_SOUND in MAME",
    }
    PORTS = [("IN0",), ("IN1",), ("DSW1",), ("DSW2",), ("NONE4",), ("NONE5",)]
    PORTS_BY_MACHINE = {"wardner": [("P1",), ("P2",), ("SYSTEM",), ("DSWA",), ("DSWB",), ("NONE5",)],
                        # the mahjong panel (KEY0-4) comes from ctl_mahjong in the board, not from the input map
                        "mjsister": [("IN0",), ("DSW1",), ("PAD",), ("NONE3",), ("NONE4",), ("NONE5",)]}
    # wardner: "Skip Video RAM Tests" is wired to player 1 button 3; the cabinet Test Switch is latching (id 37)
    CTL_BY_NAME = {"wardner": {("OTHER", 0, "Skip Video RAM Tests"): 7, ("OTHER", 0, "Test Switch"): 37},
                   # operator inputs the game only reads in its service mode: idle (id 0); Test Switch latches (37)
                   "mjsister": {("SERVICE", 0, None): 37, ("SERVICE3", 0, "Memory Reset 1"): 0, ("SERVICE4", 0, "Memory Reset 2"): 0,
                                ("GAMBLE_BOOK", 0, "Analyzer"): 0, ("GAMBLE_PAYOUT", 0, None): 0, ("OTHER", 0, "Hopper"): 0}}
    # frame each default score table is complete (MAME, no input). wardner: 1714 at 54.88 Hz / 42 MHz, given here in the
    # 57.27 Hz / 48 MHz frames of CLK_HZ / FRAME_HZ (its video RAM test comes first)
    HISCORE_INIT_FRAME = {"perfrman": 64, "tigerh": 28, "alcon": 207, "slapfigh": 1037, "slapfigha": 1038, "slapfighb1": 1025,
                          "slapfighb2": 712, "slapfighb3": 992, "grdian": 48, "wardner": 1565}
    HISCORE_OWN_FIRST = True
    HISCORE_FROM = {"slapfigha": "slapfigh", "tigerhbt": "tigerh", "tigerhb4": "tigerh"}
    CATEGORY_BY_PARENT = {"perfrman": "Action", "tigerh": "Shooter", "alcon": "Shooter", "grdian": "Action", "wardner": "Platform",
                          "mjsister": "Mahjong"}
    FOUR_PLAYERS = True             # the top level feeds players 3 / 4 (joystick_2 / joystick_3, 7-bit control ids)
    PORT_SLOTS = 6                  # input port slots in the game-ID block: 8 with top level NP = 8 (README)

    def load_source(self, files=None):
        """Mahjong Sisters: the shared key matrix is wired in the board from ctl_mahjong; only Start stays on the pad."""
        return super().load_source(files).replace("PORT_INCLUDE(mahjong_matrix_1p_bet_wup)",
                                                  'PORT_START("PAD") PORT_BIT( 0x01, IP_ACTIVE_LOW, IPT_START1 )')

    def input_config(self, g, ports):
        """Wardner's P1 / P2 ports are active high: bits with no control idle at 0, not 1."""
        r = super().input_config(g, ports)
        if g["machine"] == "wardner":
            idle, imap = r[0], r[2]
            for p in (0, 1):
                idle[p] &= sum(1 << b for b in range(8) if imap[p * 8 + b])
        return r

    def index0(self, segs, g, variant):
        nib = variant[0] == 3 and any(s["region"] == "dsp_nib" for s in segs)     # Wardner bootlegs: DSP program = nibble PROMs
        return segs, [1 if nib else variant[1]]

    def pre_place(self, segs, g, variant):
        out = []
        for s in segs:
            if s["region"] == "maincpu" and variant[0] == 3 and s["dst"] >= 0x10000:
                s = dict(s, region="mainbank", dst=s["dst"] - 0x10000)
            elif s["region"] == "chars":
                s = dict(s, region="chars2", dst=s["dst"] - 0x8000) if s["dst"] >= 0x8000 else dict(s, region="chars01")
            elif s["region"] == "proms" and variant[0] == 3:
                continue                                        # sprite / priority control PROMs: not used by the core
            elif s["region"] == "maincpu" and variant[0] == 2 and s["dst"] >= 0x10000:
                s = dict(s, dst=s["dst"] - 0x8000)              # 2 x 16K banks right after the fixed 32K
            elif s["region"] == "gfx2" and variant[0] == 1:
                s = dict(s, region="pf_sprites")
            elif s["region"] == "maincpu" and g["name"] == "slapfighb3" and s["dst"] == 0xE000:
                s = dict(s, region="audiocpu", dst=0x2000)      # logo copy read by the main CPU at EC00-EFFF
            out.append(s)
        return out


if __name__ == "__main__":
    Core().main(sys.argv)
