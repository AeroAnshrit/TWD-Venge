================================================================================
TWD-Venge - README
================================================================================

OVERVIEW
--------
TWD-Venge is a customized LAN multiplayer FPS built on the
DarkPlaces engine (GPL-2.0+) and the Xonotic game codebase (GPL-3.0+).

It includes a custom Host Room menu with a 3-way Logic / Ruleset selector
placed before Mode and Map selection. Each logic preset defines its own
weapon loadout (guns), compatible game modes, player cap, pacing, and
camera settings.

NOTE: Both Godot projects listed below are Godot 4 (GDScript) reference
archives. GDScript cannot execute natively inside DarkPlaces/Xonotic, so
their gameplay styles are implemented here as native DarkPlaces/Xonotic
configuration presets (.cfg) and menu filters.


ENGINE & CODEBASE
-----------------
  * Engine:       DarkPlaces (source/darkplaces/) - GPL-2.0+
  * Game Logic:   Xonotic QuakeC (source/qcsrc/) - GPL-3.0+
  * Compiler:     GMQCC (source/gmqcc/)
  * Custom Layer: source/twd/ (room.qc menu, build scripts, branding)
  * Overrides:    data/zzz-twd-venge.pk3dir/ (menu.dat, logic-*.cfg, .mapinfo)


3-WAY LOGIC / RULESET SELECTOR
------------------------------
1. Godot Arena (Default / Priority 1)
   - Config:   data/zzz-twd-venge.pk3dir/logic-godot-arena.cfg
   - Reference: game-sample-godot-arena-shooter-main
                (Edgegap Arena Shooter / Super Star Fighter fork)
                Author: Dumpster Fire Labs | Engine: Godot 4.7.2 (GDScript)
                License: MIT License (see COPYING)
   - Players:  Up to 32
   - Guns:     g_weaponarena "hlac minelayer seeker arc electro"
               (infinite ammo, arena pickups & powerups enabled)
   - Modes:    DM, TDM, CTF, Clan Arena, Freeze Tag, Domination, Keepaway,
               Team Keepaway, Mayhem, Team Mayhem, Survival, Duel
   - Pacing:   Fast movement (sv_maxspeed 420), 150 HP / 100 Armor, 20 frags / 10m

2. Xonotic Classic (Priority 2)
   - Config:   data/zzz-twd-venge.pk3dir/logic-xonotic.cfg
   - Source:   Xonotic (https://xonotic.org/)
               Engine: DarkPlaces | License: GPL-3.0+ (DarkPlaces: GPL-2.0+)
   - Players:  Up to 64
   - Guns:     Full Xonotic arsenal via standard map pickups
   - Modes:    All 19 Xonotic modes
   - Pacing:   Default Xonotic physics, 100 HP / 0 Armor, 30 frags / 15m

3. Top-Down Core (Priority 3)
   - Config:   data/zzz-twd-venge.pk3dir/logic-topdown.cfg
   - Reference: top-down-shooter-core-main
                (Quiver Top-Down Shooter Template)
                Author: Quiver (https://quiver.dev) | Engine: Godot 4 (GDScript)
                License: No LICENSE file included in the reference archive
   - Players:  Up to 16
   - Guns:     g_weaponarena "shotgun machinegun rifle mortar"
   - Modes:    DM, TDM, CTF, Domination, Last Man Standing, Survival, Duel
   - Pacing:   Compact tactical pacing (sv_maxspeed 320), elevated chase camera
               (chase_active 1), 100 HP / 25 Armor, 15 frags / 10m


PROJECT STRUCTURE
-----------------
  /                         - Main project root (TWD-Venge.exe, licenses)
  README.txt                - Project overview and ruleset documentation
  COPYING                   - Third-party attributions and licenses
  GPL-2                     - Verbatim GNU General Public License v2.0 text
  GPL-3                     - Verbatim GNU General Public License v3.0 text
  bin64/                    - Runtime shared libraries (DLLs)
  data/                     - Game data archives (.pk3) and zzz-twd-venge.pk3dir/
  docs/                     - GitHub Pages hub
  source/darkplaces/        - DarkPlaces engine source
  source/qcsrc/             - Xonotic QuakeC game source
  source/gmqcc/             - GMQCC QuakeC compiler source
  source/twd/               - Custom TWD-Venge menu UI and build scripts


HOW TO HOST & JOIN
------------------
Host: Enter your name, select Host room, pick:
  1. Logic (Godot Arena, Xonotic Classic, or Top-Down Core)
  2. Mode  (filtered to compatible modes for the selected logic)
  3. Map   (filtered to compatible maps for the selected mode)
Then select Start match.

Join: Enter your name and the host's IPv4 address (shown as "Your IP" in the
host's menu), then select Join room. The game uses UDP port 26000 and only
accepts players on the same local network.


LAN ONLY
--------
The game is for players on the same local network. It has no public server
list, no web downloads and no internet matchmaking, and it ignores packets from
outside the local network. Remote console (rcon) is off while its password is
empty. Allow TWD-Venge.exe through the firewall on trusted networks only.


ANIME CHARACTERS
----------------
  Female: Sendagaya Shino, Sendagaya Shibu, HairSample_Female
  Male:   Sakurada Fumiriya (normal and blue hair)
Everyone starts as Erebus, the original character. To change, open Settings in
the menu, pick a Character with the arrows, then choose Back. During a match the
new character appears the next time you respawn. All PCs need the same build.
VRoid Studio sample characters by pixiv Inc., released under CC0 1.0 and
converted for this engine. See COPYING, item 6, for sources and licenses.

================================================================================
