# FoliageAA - the Nexus page

Everything the upload form asks for (the layout of OBNG's `docs/nexusmods-page.md`). The description is BBCode in
`docs/nexus-description.bbcode` (rewritten 2026-12-06 from the Markdown text of 2026-11-03). Version 1.1 = plugin
version 2 (the leaves since October, the grass since 2026-11-03), with Passes 2 / 2 as the default. Version 1.0 is the
GitHub release v1.0 of 2026-11-03 (sha256 44a45bb1..., `dist/FoliageAA-1.0.zip`), which has the earlier defaults; the
package of 2026-12-07 was first packed under the same name and is 1.1 since 2026-12-13 (Nadi: "joo 1.1 dann"), the
same bytes under the new name. The plugin's own number in the DLL stays 2: the DLL is the one played and bundled
with OBVR 0.3 (sha256 15e0bcc5...), and a rebuild for the number alone would be an unplayed one.

`dist/FoliageAA-1.1.zip` (sha256 cea30134...) was packed on 2026-12-07: Passes 2 / 2 is the default in the INI and in the code (the
fallback when the INI names no passes, Nadi 2026-12-07), the README of now, and a DLL built on Linux with clang-cl
(`tools/build-linux.sh`, md5 bedc17ed9ea2123e6e3d18625cee560d), deployed to both games the same day. Checked in one VR
run at 8x with an INI without the Passes keys (OBNG `artifacts/shadow/foliage-release-film/20261207-121359/`,
FoliageAA.log: "Passes=2 ... GrassPasses=2", the first leaf and grass draws "2 passes on a 8-sample target", the
scenario PASS). The films and the cost were measured with the MSVC build of 2026-11-03 (md5 0c62c77d, the same code
but for the fallback; the Windows game's copy 409ac7b8 differed from it only in two build time stamps). The zip of
2026-11-03 is kept as `dist/old/FoliageAA-1.0-2026-11-03.zip`. Nothing is published on Nexus yet - the checklist at the end
says what is open.

## General

| Field | Value |
| --- | --- |
| Game | Oblivion (the 2006 game, not Remastered) |
| Name | `FoliageAA` |
| Category | Visuals and Graphics |
| Language | English |
| Version | 1.1 |
| Author | Naragorn |
| Classification | not adult |

## Summary (the one line under the title)

Leaves and grass that stop shimmering: real supersampling of the game's own
alpha-tested edges, for the flat game and for VR. An xOBSE plugin, no game
files touched.

## Files tab

`FoliageAA-1.1.zip` with `OBSE\Plugins\FoliageAA.dll`, `FoliageAA.ini`, the
license and a README as text - Data-relative, so mod managers place it.

## Requirements tab

- Nexus: Oblivion Script Extender (xOBSE), mods/37952.

## Permissions tab

GPL-3.0: the source is on GitHub; others may use it under the GPL. Credit asked for.

## Media tab


| What | File | State |
| --- | --- | --- |
| Before/after crops of the far trees | `artifacts/nexus/FoliageAA-comparison.png`, `-comparison-2.png` (2026-10-08, the leaves only, beta) | old: no grass yet |
| Animated before/after of the far trees | `artifacts/nexus/FoliageAA-far-trees.gif` (2026-10-08) | old |
| Films in VR: the same spot without and with, side by side, a part of the right eye (0.40 x 0.40), 21 s: ten still, then a turn of 4.5 degrees a second; at 8x with Passes 8 / 4 and at 2x with 2 / 2 | OBNG `artifacts/release/plugins/FoliageAA/video/foliageaa-8x.mp4`, `foliageaa-2x.mp4` (previews beside them) | made 2026-12-06 |
| Films on a flat screen, the whole 2560 x 1440 window held at 60 fps for the recording, 21 s: at 8x with Passes 8 / 4 and at 2x with 2 / 2 | OBNG `.../FoliageAA/video/foliageaa-8x-flat.mp4`, `foliageaa-2x-flat.mp4` (previews beside them) | made 2026-12-07 (the 8x runs 2026-12-06 20:55, the 2x 2026-12-07 09:53) |
| The cost: charts | OBNG `.../FoliageAA/charts/cost-8x.png`, `cost-2x.png`, `cost-8x-default.png`, `cost-8x-flat.png`, `cost-2x-flat.png`, `cost-8x-default-flat.png` | made 2026-12-06, flat 2x 2026-12-07; numbers in the description |

The game scatters its grass anew on every start (read: the grass placement 0x004EA8A0 draws from the C runtime's
rand(), which RandomInt 0x0047E020 seeds with the time once), so the blades never stand in the same places in two
runs; the films say so on screen, the description too.

The cost (2026-12-06, flat 2x 2026-12-07; OBNG `tools/release/plugin-charts.py`, mark film to mark end, 19 s, without and with in turn,
each twice; AI off, the head turned by the clock; VR at the Dream Air's size and 90 Hz, flat at 2560 x 1440 uncapped):

| | without | with |
| --- | --- | --- |
| VR, 2x, Passes 2 / 2: frames a second | 88.8 | 87.6 |
| VR, 2x, 2 / 2: the GPU busy | 37 % | 48 % |
| VR, 2x, 2 / 2: beats missed | 1.2 % | 2.8 % |
| VR, 8x, Passes 2 / 2 (the default): frames a second | 77.6 | 57.7 |
| VR, 8x, 2 / 2: the GPU busy | 92 % | 97 % |
| VR, 8x, 2 / 2: beats missed | 16 % | 56 % |
| VR, 8x, Passes 8 / 4: frames a second | 84.6 | 26.2 |
| VR, 8x, 8 / 4: the GPU busy | 98 % | 100 % |
| Flat, 8x, 8 / 4: frames a second | 153 | 53 |
| Flat, 8x, 8 / 4: the slowest 1 % | 83 fps | 41 fps |
| Flat, 8x, Passes 2 / 2 (the default): frames a second | 165 | 133 |
| Flat, 8x, 2 / 2: the GPU busy | 72 % | 100 % |
| Flat, 8x, 2 / 2: the slowest 1 % | 93 fps | 83 fps |
| Flat, 2x, Passes 2 / 2: frames a second | 174 | 176 |
| Flat, 2x, 2 / 2: the GPU busy | 37 % | 53 % |
| Flat, 2x, 2 / 2: the slowest 1 % | 103 fps | 111 fps |

The 8x rows with 2 / 2 are of 2026-12-07 12:21-12:40 and 2026-12-08 09:06 (OBNG block-p7, the clang-cl DLL bedc17ed; the
other rows the MSVC DLL). Their rounds vary: VR with 51.5 and 63.9 fps, without 79.6 and 75.6 (84.6 on 2026-12-06);
flat with 120 and 147 (the second after a reboot). Not measured: 8 / 4 at 2x. The flat rounds without FoliageAA vary a lot (8x: 131 and 176 fps,
2x: 157 and 192); why is not checked (a guess: the grass, scattered anew each start).

The shimmer shows only in motion; a still shows it poorly and a GIF's 256 colours band the sky. The film is the main
proof, at a bit rate high enough that the encoder does not smooth the shimmer away (that has to be checked in the
encoded file, not only in the source).

## Changelog

- 1.1 (2026-12-07): 2 passes for the leaves and 2 for the grass by default, in the INI and when the INI names none.
- 1.0 (2026-11-03): the grass supersampled like the leaves; the toggle key
  of the beta removed.

## Publishing checklist

- [x] The films and the cost (above), 2026-12-06, the flat films and flat 2x 2026-12-07; new still pictures with the grass still to choose from the films.
- [x] Decided: the release defaults are Passes 2 / 2 for now (Nadi 2026-12-07; 8 / 4 costs two thirds of the frame
      rate at 8x even on a flat screen, 153 -> 53 fps; 2 / 2 at 2x about 1 % in VR and nothing measurable flat).
      FoliageAA.ini, the code's fallback, README, description and zip say so since 2026-12-07.
- [x] The cost of the default 2 / 2 at 8x (2026-12-07/08): VR 77.6 -> 57.7 fps, flat 165 -> 133; charts cost-8x-default.png, cost-8x-default-flat.png.
- [ ] Nadi's go for publishing.
- [ ] Draft created; short description and BBCode pasted; preview checked.
- [ ] Files, requirements, permissions, media as above.
- [ ] Publish. Then add the Nexus link to README.md and to OBVR's list of companion mods (OBVR's session).
