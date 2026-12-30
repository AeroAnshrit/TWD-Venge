================================================================================
GAME MERGE PROJECT - README
================================================================================

OVERVIEW
--------
This project is a browser/multiplayer FPS and battle-royale game that combines
original development with design, weapon, character, and architecture references
from multiple open-source game repositories.

Third-party references are prioritized by GitHub star count so the highest-
starred codebase serves as the primary base tier, with smaller repositories
acting as add-on references.


PROJECT STRUCTURE
-----------------
  /                  - Main project root
  README.txt         - Project overview and quick reference (this file)
  COPYING            - Full licensing grant & star-prioritized attributions
  GPL-2              - Verbatim GNU General Public License v2.0 text
  GPL-3              - Verbatim GNU General Public License v3.0 text
  AGPL-3.0           - Verbatim GNU Affero GPL v3.0 text (if Hypersomnia
                       code/assets are included)
  assets/            - 3D models, weapons, characters, textures, audio
  src/               - Game client, simulation, and rendering code
  server/            - Multiplayer server logic (if applicable)


REFERENCE PRIORITY TIERS (BY GITHUB STARS)
------------------------------------------
Tier 1 - Primary Base Reference
  * Hypersomnia (~1.7k-1.8k stars)
    Repo: https://github.com/TeamHypersomnia/Hypersomnia
    License: AGPL-3.0
    Focus: C++ multiplayer shooter architecture, tactical bomb-defusal logic,
           and deterministic simulation references.

Tier 2 - Secondary Base Reference
  * Suroi (527 stars)
    Repo: https://github.com/HasangerGames/suroi
    License: GPL-3.0
    Focus: TypeScript/PixiJS web battle-royale architecture, weapon systems,
           and active community PR workflows.

Tier 3 - Add-On Reference Repositories
  * Kong Royale (77 stars)
    Repo: https://github.com/MaximilianHansen/kongroyale
    License: MIT (note: Kong Royale name/logo are excluded from MIT grant)
    Focus: Three.js browser BR, shared client/server sim, Node/WebSockets.

  * Tiny Strike (8 stars)
    Repo: https://github.com/guyz/tinystrike
    License: ISC
    Focus: Tactical CS-style browser FPS (economy, rounds, bomb defusal).

  * Cordon (7 stars)
    Repo: https://github.com/chaxus/cordon
    License: MIT
    Focus: Raw WebGPU/WGSL browser FPS rendering without Three.js.

  * Instagib Arena (6 stars)
    Repo: https://github.com/8tp/instagib-arena
    License: Verify repository LICENSE file before copying code/assets.

  * The Legend of Zelda: Battle Royale (4 stars)
    Repo: https://github.com/gamemaker19/ZeldaBattleRoyale
    License: MIT (note: original Nintendo Zelda IP is excluded).

  * Xo-Beta (0 stars)
    Repo: https://github.com/TKY-27/Xo-Beta
    License: Verify repository LICENSE file before copying code/assets.

  * Xonotic (reference)
    Repo: git://git.xonotic.org/xonotic/
    License: GPL-3.0+ (DarkPlaces engine: GPL-2.0+)

  * Ravok / Dropzone (unindexed stars)
    Repos: https://github.com/mshaheerz/ravok
           https://github.com/thecraftman/dropzone
    License: Verify repository LICENSE file before copying code/assets.


LICENSING & COMPLIANCE SUMMARY
------------------------------
1. Original inspiration (re-implementing mechanics or creating your own models
   and code from scratch) does not trigger copyleft requirements.
2. Incorporating actual code or assets from Hypersomnia (AGPL-3.0) requires
   releasing the combined network-accessible work under AGPL-3.0 and offering
   source code to networked users.
3. Excluding AGPL-3.0 material and incorporating code/assets from Suroi or
   Xonotic (GPL-3.0) requires releasing the combined work under GPL-3.0+.
4. Do not combine GPL-2-only code directly with GPL-3.0 code; only combine when
   the GPL-2 component allows "or any later version" (GPL-2+).
5. See the `COPYING` file for full attribution details and `GPL-2`, `GPL-3`, and
   `AGPL-3.0` for verbatim license texts.


GETTING STARTED
---------------
1. Clone this repository and verify all verbatim license files (`GPL-2`, `GPL-3`,
   and `AGPL-3.0` if applicable) are present in the root directory.
2. Install dependencies for your chosen stack (e.g., Node/Bun/WebGL or C++/Godot)
   and run your local build.
3. Keep all third-party attributions updated in `COPYING` whenever you add or
   adapt new models, textures, sounds, or code modules.


CONTRIBUTING
------------
By submitting commits or assets to this repository, contributors agree to
license their additions under the project's applicable license listed in
`COPYING` and confirm they hold the rights to contribute that material.

================================================================================