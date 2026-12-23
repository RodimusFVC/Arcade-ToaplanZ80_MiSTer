<p align="center">
  <img src="Useful Information/Performan.png" width="260">
  <img src="Useful Information/TigerHeli.png" width="260">
  <img src="Useful Information/Alcon.png" width="260">
  <img src="Useful Information/Guardian.png" width="260">
  <img src="Useful Information/MahjongSisters.png" width="260">
  <img src="Useful Information/Wardner.png" width="260">
</p>

<h1 align="center">ToaplanZ80 FPGA Core</h1>

<p align="center">
  Arcade hardware implementation for MiSTer FPGA
</p>

---

## Overview

FPGA implementation of Toaplan's Z80 arcade boards: **Tiger-Heli (1985)**, Alcon / Slap Fight, Guardian / Get Star, Performan,
Mahjong Sisters and Wardner / Pyros. One core runs them all; the .mra you launch selects the game and its board.

This core targets MiSTer FPGA and aims for accurate gameplay behavior, video timing, and sound reproduction.

---

## Core Information

| Field        | Value |
|--------------|--------|
| Core Name    | ToaplanZ80 |
| Developer    | Toaplan |
| Players      | 1–2 alternating |

## Games

6 games, plus 19 other versions in `_alternatives`:

| Game | Year | Genre | MAME set | Other versions (`_alternatives`) |
|------|------|-------|----------|----------------------------------|
| Performan | 1985 | Action | `perfrman` | Performan (US) |
| Tiger-Heli | 1985 | Shooter | `tigerh` | Tiger-Heli (Japan), 5 bootlegs |
| Alcon | 1986 | Shooter | `alcon` | Slap Fight (Japan, A77 and A76 sets), 3 bootlegs |
| Guardian | 1986 | Action | `grdian` | Get Star (Japan), 2 bootlegs |
| Mahjong Sisters | 1986 | Mahjong | `mjsister` | – |
| Wardner | 1987 | Platform | `wardner` | Pyros (US), Wardner no Mori (Japan), 2 bootlegs |

---

## Controls

Default MiSTer gamepad mapping:

| Games | D-Pad / Joystick | A | B | Select | Start | Right Shoulder | Left Shoulder |
|-------|------------------|---|---|--------|-------|----------------|---------------|
| Performan, Tiger-Heli, Alcon, Guardian, Wardner | Move (8-way) | Button 1 | Button 2 | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| Mahjong Sisters | – | – | – | Insert Coin | 1 Player Start | – | Pause |

**Mahjong Sisters** is played on a keyboard: tiles **A–N** on the letter keys, Kan = left Ctrl, Pon = left Alt, Chi = Space,
Reach = left Shift, Ron = Z, Flip Flop = Y, Bet = 3, Take Score = right Ctrl, Double Up = right Shift, Big = Enter,
Small = Backspace, Last Chance = right Alt.

**Wardner:** the game tests its video RAM for about 25 seconds at power-on, as the original board does.

---

## Features

- Arcade-accurate CPU timing
- High score saving support
- Flip Screen option: the whole picture turned 180° in the core (HDMI and analog)
- MiSTer-compatible .mra provided
- Verified ROM definitions with checksums

---

## ROM Requirements

ROM files are **not included**.

To use this arcade core, you must provide legally obtained ROM files.

To simplify setup:

- `.mra` files are provided in the **Releases** section.
- The `.mra` specifies all required ROM files along with checksums.
- The ROM `.zip` filename corresponds to the naming convention used by the MAME project.

For setup instructions and environment configuration, refer to:

MiSTer Arcade ROM guide:  
https://github.com/MiSTer-devel/Main_MiSTer/wiki/Arcade-Roms

---

## Installation

1. Copy the core `.rbf` file to your MiSTer `/_Arcade/cores` folder.
2. Copy the `.mra` files to your MiSTer `/_Arcade` folder, including the `_alternatives` folder (other versions of
   the games).
3. Place the appropriate ROM `.zip` files in your `/games/mame` directory.
4. Launch the core from the MiSTer Arcade menu.

---

## Legal Notice

This project contains **no copyrighted game data**.

Users are responsible for obtaining and using ROM files in accordance with applicable laws.

Do not request ROM files in issues or discussions.

---

## Credits

FPGA core development: RodimusFVC  
Original arcade games © Toaplan / Taito / Data East
