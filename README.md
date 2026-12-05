# QM-353 CMM Retrofit

DIY retrofit of a Mitutoyo QM-353 manual CMM: a modern scale/probe interface and simple 2.5D measurement software, as an alternative to the ~$5k CMM-Manager retrofit.

## Guide

**Step-by-step build guide: [docs/guide/](docs/guide/README.md)** — one page per step with procedure, pass criteria and results.

## Status

Discovery. Steps 0–3 in progress, Step 4 done; next is ordering the Step 5 reader parts (Pico 2 + AM26LV32). The SIC-1 scale board powers up at 12 V / 0.24 A with +5 V present. Calibration floppy files are backed up in `data/calibration/00D030/`. Serial BD000030, Renishaw MH20 head, 36-pin Honda PCS-E36LMD cable connector with 26C31 RS-422 drivers. Scope confirms the read heads are analog sin/cos (TP5 = X: ~1.76 Vpp sine), interpolated by the SIC-1.

## Machine

| Item | Value |
|---|---|
| Model | Mitutoyo QM-353 (manual, air bearing) |
| Serial | BD000030 (nameplate); 00D030 in the MCOSMOS files |
| Envelope | ~450 × 500 × 300 mm (from qmm353.ELE) |
| Original software | MCOSMOS 3 |
| Original interface | ISA counter card, QMM-300 series, 0x300 / IRQ5 |
| Probe head | Renishaw MH20 (confirmed, not MH20i) |
| Probe | TP20 (confirm) |

## Layout

| Folder | Contents |
|---|---|
| `docs/` | Feasibility, test plan, Phase 2 pin guide, wiring setup, MH20 head notes |
| `hardware/` | Pinout log, equipment list, interface design |
| `firmware/` | Scale counter / probe latch firmware (Teensy 4.1 planned) |
| `software/` | 2.5D measurement software |
| `data/calibration/` | Recovered Mitutoyo calibration and compensation files |
| `logs/` | Signal and accuracy test results |

## Decision gate

Build the DIY software only if:

- Signals are quadrature (TTL or RS-422) and the probe trigger is readable.
- All 3 axes count cleanly with no missed counts over a full-travel round trip.
- Raw length error is within ~2× machine spec over ~150 mm, with or without the error map.
- Sunk cost through Phase 5 stays under ~$300 and 40–60 h.

Otherwise, buy CMM-Manager.
