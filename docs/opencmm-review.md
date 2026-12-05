---
tags: [cmm, reference, research]
type: reference
status: current
date: 2026-12-05
updated: 2026-12-05
---
# OpenCMM review (what to borrow)

[OpenCMM](https://github.com/jlsmachine/OpenCMM) is an open-source manual-CMM retrofit by JLS Machine LLC: a Raspberry Pi Pico 2 reads the scales and probe, and a Windows C++ desktop app does the metrology. Reviewed 2026-12-05 at commit 97c0f1c (2026-12-03). It is new and moving fast.

## What it is

| Part | What it does |
|---|---|
| Target machine | Helmel Checkmaster 112-102 with **Renishaw digital optical scales** (RS-422 A/B, DB15) and a Renishaw touch-trigger probe (DB9) |
| Firmware | MicroPython on a Pico 2 (RP2350). One PIO state machine per axis does 4× Gray-code quadrature decoding. Probe on a hard IRQ latches all three counts into a ring buffer, with 60 ms refractory and release-gated re-arm. Streams NDJSON over USB serial at 115200 baud, 60 Hz (`{"type":"dro",...}`, `{"type":"hit",...}`; commands `PING`, `ZERO`). |
| Wiring | Scale +5 V from USB VBUS; only **A+ and B+** used, single-ended into Pico GPIO with pull-ups; shield to ground at the Pico end only. Probe NC contact between GND and GP14. |
| Software | C++20, Qt6, Open CASCADE, Eigen, ~18k lines. 3D viewport with STEP import, DRO, least-squares sphere/plane/circle/cylinder/line/slot fits, 3-2-1 and best-fit alignment, master-ball stylus qualification (effective radius), GD&T evaluator, DMIS 5.3 read/write, QIF/PDF/CSV/HTML reports, offline CAD programming, machine packages (`.cmm` = zip of JSON + STEP meshes + DMIS `.chf`), and an MCP plugin so an AI assistant can drive it. Unit tests for the math and the DMIS parser. Windows-only build (Visual Studio + vcpkg). |
| Scale factor | 0.0005 mm per count, same as the QM-353 is expected to be. |
| License | **GPL-3.0-or-later** (code); machine packages CC-BY-4.0. |

## Does it fit the QM-353?

- **Directly on the Mitutoyo scales: no.** It expects digital A/B. The QM-353 heads are analog sin/cos (confirmed by scope 2026-12-05: clean ~1.76 Vpp sine on TP5 moving X), interpolated by the SIC-1 (see Scale Interface Options). OpenCMM has no analog front end or interpolation.
- **Behind the SIC-1: yes, almost as-is.** The SIC-1 outputs RS-422 through 26C31 drivers. Put AM26C32 receivers between the 36-pin Honda connector and the Pico (don't feed RS-422 straight into GPIO), map A/B per axis to GP2/3, 6/7, 10/11, and the probe to GP14. Then the firmware and the desktop app work unchanged, apart from a QM-353 machine package.

## What to borrow

1. **Use the software instead of writing it.** It already covers most of the planned Step 7 scope (fits, alignment, sphere qualification, reports) and goes further (CAD, DMIS, GD&T). That could cut the ~115–225 h software estimate down to configuration, testing and contributions. Best path: run it, and contribute a QM-353 machine package and fixes upstream.
2. **The serial protocol.** Make our firmware speak the same NDJSON `dro`/`hit` messages and `PING`/`ZERO` commands, so OpenCMM (and any of our own tools) can talk to it.
3. **Pico 2 PIO quadrature decoder.** Cheaper and simpler than the Teensy 4.1 plan. 4× decoding in PIO, all three axes, plus probe IRQ latching. Good starting point for Step 5.
4. **Machine package format.** Write `QM-353.cmm` (axis travel ~450 × 500 × 300 mm, 0.0005 mm/count, axis signs, kinematic chain, optional STEP meshes) to get the 3D digital twin.
5. **Stylus qualification and math.** Its master-ball effective-radius routine and least-squares fits match what Step 6 needs; the unit tests are a useful check for our own work.

## Gaps for our machine (add these ourselves)

- **Differential receivers.** Reading only A+/B+ single-ended throws away RS-422 noise immunity. Use AM26C32 (or similar) on all three axes and the probe.
- **Power.** USB VBUS can't power the SIC-1. It needs its own current-limited 12 V supply.
- **Reference marks / homing.** No index/reference handling, so the machine zero changes every power-up. Fine for part-relative work; needed for any error map.
- **Geometry error compensation.** No squareness or 21-parameter error map. The QM-353's `CMMCOMP.DAT` compensation would have to be added (or refit) on top.
- **Probe latch timing.** MicroPython IRQ latency (tens of µs) is about 0.1–0.5 µm at 10 mm/s, acceptable for manual use. A Teensy hardware latch is tighter if needed.
- **60 Hz stream** is fine for a DRO; hit points are latched separately, so this is OK.

## Alignment with our plan (Ryan, 2026-12-05: keep OpenCMM in mind for every decision)

| Area | OpenCMM | Our plan | Same or different, and why |
|---|---|---|---|
| Microcontroller | Pico 2 (RP2350), MicroPython | Pico 2 W (was Teensy 4.1; W chosen 2026-12-05) | **Same.** Changed to match. Teensy kept only as a fallback if IRQ latch timing isn't good enough. |
| Firmware and serial protocol | PIO 4× decoder, hard-IRQ probe latch, NDJSON `dro`/`hit`, `PING`/`ZERO`, 115200 baud | Start from it | **Same.** Lets the OpenCMM app run unchanged. |
| Pin map | X GP2/3, Y GP6/7, Z GP10/11, probe GP14 | Same pins | **Same.** |
| PC link | USB serial (COM port) only; the app has no network code | USB first; wireless later via the Pico 2 W (TCP + virtual COM bridge, or a TCP option added to the app) | **Addition (future).** Same firmware and pins; probe latching stays on the Pico, so accuracy is unchanged. Reason for wireless: (add reason) |
| Scale signal input | A+/B+ single-ended into GPIO with pull-ups | AM26LV32 (3.3 V) RS-422 receivers on A/B (and probe/reference) | **Different.** Our source is the SIC-1's 26C31 RS-422 outputs; receivers keep the noise immunity and keep 5 V differential levels off the Pico pins. |
| Cabling and enclosure | Scale DB15 / probe DB9 cables straight to the Pico; USB-powered | Enclosure below the SIC-1, short E36 jumper, one 12 V input (fused, switched) powering the SIC-1 and the Pico via a buck; USB/Wi-Fi out | **Different by necessity.** All our signals come off the SIC-1's one 36-pin connector, and the SIC-1 needs 12 V. Ryan's design (2026-12-05). |
| Scales | Renishaw digital readheads, wired straight to the Pico | Mitutoyo heads, analog sin/cos (confirmed 2026-12-05), read through the SIC-1 | **Different by necessity.** The heads are analog, so the SIC-1 stays as the interpolator (OpenCMM can't read sin/cos). |
| Scale power | USB VBUS 5 V | Separate current-limited 12 V supply for the SIC-1 | **Different.** The SIC-1 needs 12 V (COSEL 12→5 V converter). |
| Pico power | USB VBUS | 12→5 V buck from the SIC-1's 12 V supply into VSYS through a Schottky diode | **Different.** One supply powers everything, and the Pico doesn't depend on the PC's USB port. |
| Analog heads (SRD 908926; confirmed 2026-12-05: ~1.76 Vpp sine on TP5, X axis) | Not handled (Renishaw digital heads) | Keep the SIC-1; if removed, a Heidenhain IBV/EXE box or iC-Haus interpolator per axis, not ADC on the Pico (LinuxCNC forum experience) | **Different by necessity.** OpenCMM has no analog front end; whatever we add should output A/B into the same Pico pins so the firmware stays the same. |
| Reference marks | Not used | Capture if the SIC-1 outputs them | **Addition.** Needed for a repeatable machine zero and an error map; offer upstream. |
| Desktop software | OpenCMM Studio (Qt/OCCT, Windows) | Use it (Step 7) | **Same.** Replaces most of our own 2.5D software plan. |
| Error compensation | None | Add (decode `CMMCOMP.DAT` or refit) | **Addition.** The QM-353 had a Mitutoyo error map; offer upstream. |
| Machine definition | `.cmm` package (JSON + STEP + DMIS `.chf`) | Make `QM-353.cmm` | **Same.** |
| License | GPL-3.0-or-later | Keep copied code GPL with notices; prefer contributing upstream | Required by the license. |

## License note

GPL-3.0-or-later. Using it as-is or modifying it privately is unrestricted. Copying its code into the public `qm353-retrofit` repo (or shipping it in a product) means that code must stay GPL-3.0 and keep the copyright notices. Linking to it or contributing upstream avoids mixing licenses. Ideas and protocols (not copied code) can be reused freely.
