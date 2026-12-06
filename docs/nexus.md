# FoliageAA - the Nexus page

Everything the upload form asks for (the layout of OBNG's `docs/nexusmods-page.md`). The description is BBCode in
`docs/nexus-description.bbcode` (rewritten 2026-12-06 from the Markdown text of 2026-11-03). Version 1.0 = plugin
version 2 (the leaves since October, the grass since 2026-11-03); the code has not changed since `5ce8b4d`, so
`dist/FoliageAA-1.0.zip` of 2026-11-03 is still the release. Nothing is published yet - the checklist at the end
says what is open.

## General

| Field | Value |
| --- | --- |
| Game | Oblivion (the 2006 game, not Remastered) |
| Name | `FoliageAA` |
| Category | Visuals and Graphics |
| Language | English |
| Version | 1.0 |
| Author | Naragorn |
| Classification | not adult |

## Summary (the one line under the title)

Leaves and grass that stop shimmering: real supersampling of the game's own
alpha-tested edges, for the flat game and for VR. An xOBSE plugin, no game
files touched.

## Files tab

`FoliageAA-1.0.zip` with `OBSE\Plugins\FoliageAA.dll`, `FoliageAA.ini`, the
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
| Film: a slow pan across far trees and grass, without and with, side by side, a crop enlarged | `artifacts/nexus/foliage-pan.mp4` | to make |
| The cost: frame time without and with at the release's settings (8x antialiasing, Passes 8 and 4) and at 2x with Passes 2 (OBVR's) | in the description | to measure |

The shimmer shows only in motion; a still shows it poorly and a GIF's 256 colours band the sky. The film is the main
proof, at a bit rate high enough that the encoder does not smooth the shimmer away (that has to be checked in the
encoded file, not only in the source).

## Changelog

- 1.0 (2026-11-03): the grass supersampled like the leaves; the toggle key
  of the beta removed.

## Publishing checklist

- [ ] The film, new pictures with the grass, and the cost (above).
- [ ] Decided: the release defaults stay Passes 8 / 4 (OBVR ships 2 / 2, and both games play at 2x antialiasing with
      2 / 2).
- [ ] Nadi's go for publishing.
- [ ] Draft created; short description and BBCode pasted; preview checked.
- [ ] Files, requirements, permissions, media as above.
- [ ] Publish. Then add the Nexus link to README.md and to OBVR's list of companion mods (OBVR's session).
