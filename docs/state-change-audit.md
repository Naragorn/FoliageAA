# State-change audit (2026-11-28)

A code read against the rule set "State changes without glitches or side effects" (claude-md-state-changes.md): every visible state change happens as specified, nothing in a wrong state for even a frame, render state the plugin sets is fully reset. FoliageAA has no UI: no menu, no hotkey since version 2 (`src/PluginEntry.h:31`), set up once at game start. Only its render-state switches were checked. Nothing was built or run.

| # | Transition | Rule | What happens | Evidence | Label | Suggested fix |
|---|---|---|---|---|---|---|
| 1 | A device `Reset` (alt-tab out of fullscreen, a mode change) | Render state fully reset; no wrong state for a frame | `Reset` is not hooked, so the shadow (`alphaTestEnable`, `multiSampleMask`, the clip rows) keeps the values from before the reset while the device has its defaults. After a supersampled leaf or grass draw the plugin restores the shadow's multisample mask and, on AMD, writes `A2M1` from the stale alpha-test flag. If the engine's own state cache does not write those states again after the reset, alpha-to-coverage stays on for draws that do not alpha-test (particles, overlays) until the engine next writes `D3DRS_ALPHATESTENABLE`. NVIDIA's ATOC heals at the next `BeginScene`; the shadow does not. | `src/DeviceHook.h:55-66` (no Reset slot); `src/Setup.cpp:253-256`, `:330-333`; `src/Coverage.cpp:137-148`; `src/Coverage.h:79-81` | derived; guessed (that the engine skips writes its cache believes are set) | Hook `Reset` (slot 16) and set the shadow to D3D9's defaults after it, as `SetupDevice` does at the start. |

Mapped to the rule file's principles: 1 P8 (render state not fully reset after a reset).

Not verified: nothing was run, and no device reset was provoked. A run that alt-tabs out of fullscreen on an AMD card with `[Debug]` logging of the shadow against the device's states after the reset would settle it. None of the rule file's mandatory checks were made: no stress run (low frame rate, reload, key spam, abort midway) and no per-frame state log or frame-by-frame test; until they are, every finding stays open.
