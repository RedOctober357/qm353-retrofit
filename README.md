# QM-353 CMM Retrofit

DIY retrofit of a Mitutoyo QM-353 manual CMM: a modern scale/probe reader (Raspberry Pi Pico 2 W running [OpenCMM](https://github.com/jlsmachine/OpenCMM)'s firmware) behind the machine's own SIC-1 scale board, and OpenCMM's desktop software, as an alternative to the ~$5k CMM-Manager retrofit.

## Start here

| If you want… | Read |
|---|---|
| Where the project stands, next actions, open questions | **[docs/current-state.md](docs/current-state.md)** |
| The build guide, one page per step | [docs/guide/](docs/guide/README.md) |
| Verified machine and board facts (test points, pins, power) | [docs/hardware-facts.md](docs/hardware-facts.md) |
| Every decision and why | [docs/decisions.md](docs/decisions.md) |
| What we reuse from OpenCMM and where we differ | [docs/opencmm-review.md](docs/opencmm-review.md) |
| Dated work log | [docs/log.md](docs/log.md) |

## Status

Steps 0–3 in progress, Step 4 done. The SIC-1 board powers up (12.00 V, 0.238 A, +5 V present) and the read heads are confirmed **analog sin/cos**, so the SIC-1 stays as the interpolator. Next: map the original cable plug (Step 2) and order the Step 5 reader parts (Pico 2 W + 3× AM26LV32E). Details in [docs/current-state.md](docs/current-state.md).

## Layout

| Path | Contents | Edited where |
|---|---|---|
| `docs/current-state.md` | Status, next actions, open questions | Generated from the vault |
| `docs/guide/` | Step pages 0–7 and their photos (`images/NN-step/`) | Generated from the vault |
| `docs/hardware-facts.md`, `docs/decisions.md`, `docs/log.md` | Facts, decisions, log | Generated from the vault |
| `docs/opencmm-review.md`, `docs/scale-interface-options.md`, `docs/mh20-head.md` | Current reference | Generated from the vault |
| `docs/feasibility.md` | Original study (historical) | Generated from the vault |
| `docs/test-plan.md`, `docs/phase2-pin-guide.md`, `docs/wiring-setup.md` | Superseded by the step pages, kept for history | Generated from the vault |
| `docs/pin-measurement-plan.md` | How to measure each 36-pin contact (continuity, then power-on), best-guess pinout | Generated from the vault |
| `hardware/pinout.md` | 36-pin cable map (fill-in) | Generated from the vault |
| `data/calibration/` | Recovered Mitutoyo calibration and compensation files | Here |
| `firmware/`, `software/`, `logs/` | Firmware notes, software, raw test data | Here |

Every generated Markdown file starts with YAML frontmatter: `tags`, `type` (state / step / reference / log), `status`, `updated` (and `step` on step pages).

## Machine (summary)

Mitutoyo QM-353, manual, air bearing · serial BD000030 (00D030 in the MCOSMOS files) · Renishaw MH20 head · SIC-1 scale board with 26C31 RS-422 outputs on a 36-pin Honda PCS-E36LMD. Full table in [docs/hardware-facts.md](docs/hardware-facts.md).

## License note

OpenCMM is GPL-3.0-or-later. Any OpenCMM code copied here keeps its license and notices.
