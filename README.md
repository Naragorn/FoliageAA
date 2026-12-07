# FoliageAA

Tree leaves shimmering in the distance in Oblivion (2006), grass flickering
in the wind? This little xOBSE plugin supersamples them: the game's own leaf
and grass edges, antialiased for real, the way "Transparency Supersampling"
in the graphics driver used to do it. Works flat and in VR.

**Like it? Buy me a coffee on [Ko-fi](https://ko-fi.com/somadb).** (somadb is a
different project I work on, but I confirm this Ko-fi link goes to me, the one
who made FoliageAA.)

## Install

Needs [xOBSE](https://github.com/llde/xOBSE) and antialiasing on in the
Oblivion launcher (any level). Drop `FoliageAA.dll` and
`FoliageAA.ini` into `Data\OBSE\Plugins\`. To remove it, delete them.

Works with the plain Direct3D 9 of Windows and with [DXVK](https://github.com/doitsujin/dxvk).

## What it does

Oblivion draws leaves with an alpha test: every pixel is either leaf or not.
Far away, that flips back and forth as you move, which is the shimmer.

The plugin draws each tree's leaves several times (the passes), each time
writing only a share of the antialiasing samples and shifted so the game's own
alpha test is evaluated where that share sits. That is transparency
supersampling, the thing NVIDIA's driver used to offer for Direct3D 9: with
8x antialiasing and 8 passes every pixel gets eight real leaf-or-not decisions
instead of one, the edges come out smooth and stay put when you move your
head. No game files are touched; the plugin only hooks the Direct3D device
Oblivion made.

The grass gets the same treatment since 2026-11-03: its blades are alpha-tested
too and move in the wind, so their edges flickered even with your head still
(measured frame by frame in a headset: the tall grass changed twice as much
between frames as with the passes on). Each grass draw goes out once per
pass, the grass shader's own alpha cut evaluated where that pass's samples
sit. Leaves and grass both default to 2 passes; `[Grass] Method=off` draws
the grass as the game does.

There is also an alpha-to-coverage mode (`Method=coverage`), cheaper, which
uses the vendor back doors Direct3D 9 has for it (NVIDIA/Intel `ATOC`, AMD
`A2M1`). Under DXVK on NVIDIA that coverage is dithered, and in a VR headset
the dither glitters, so supersampling is the default.

## Settings

`FoliageAA.ini` next to the DLL:

- `[Main] Enable=1` turns it on, `0` makes the plugin do nothing - the switch
  for comparing with and without.
- `[Leaves] Method=supersample` (default), `coverage` or `off`.
- `[Leaves] Passes=2` is how many passes a leaf draw gets, 1 to 8. 2 on 2x
  antialiasing gives every sample its own alpha test, and so does 8 on 8x, at
  a much higher cost.
- `[Leaves] SharpenLeaves=1`, `Threshold=engine`, `Steepness=4.0` belong to
  the coverage method: the leaf shaders get a copy that sharpens the alpha
  around the engine's own threshold, or distant leaves go see-through.
- `[Grass] Method=supersample` (default) or `off`, and `[Grass] Passes=2`: the
  grass draws in passes like the leaves, 1 to 8.
- `[Coverage] Enable=0` would turn alpha-to-coverage on for everything else
  that is alpha-tested (grass, hair, fences). Off by default because of the
  dither; try it on a monitor if you like.
- `[Main] Mode=auto` picks the vendor route for coverage by what the driver
  reports; `nvidia`, `amd` force one.
- `[Diagnostics] DumpShaders=1` writes every pixel shader the engine sets
  into `FoliageAA-shaders\` once and logs the render states of that moment.
  For finding out which shader draws what; off for play.

`FoliageAA.log` in the game folder says what the plugin found and did.

## Heads up

- Without antialiasing there are no samples to work with, so nothing changes.
  The log says so.
- Supersampling costs the leaf and grass drawing `Passes` times over. The
  default 2 passes cost little (in VR at 2x antialiasing: 89 fps without, 88
  with); 8 and 4 passes at 8x took a forest in VR from 85 fps to 26. If the
  frame rate drops, lower the passes first.
- Only the game's own leaf shaders are recognised. A mod that replaces them
  ([Oblivion Reloaded](https://www.nexusmods.com/oblivion/mods/52191) and the like) leaves the trees as that mod draws them.
- Oblivion 1.2.416 only. The plugin reads the renderer through an address of
  that build and does nothing on any other.

## Building

32-bit MSVC, CMake 3.20+:

```
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release .
cmake --build build
ctest --test-dir build
```

Two of the tests create a real Direct3D 9 device on the build machine.

On Linux, `tools/build-linux.sh` builds the DLL with clang-cl and lld-link
against a Windows SDK laid out by [xwin](https://github.com/Jake-Shadle/xwin)
(`cmake/toolchain-linux-clang-cl.cmake` says how to set it up), after running
the tests that need no Windows natively (`tests/CMakeLists.txt`).

## License

GPL-3.0, see LICENSE.
