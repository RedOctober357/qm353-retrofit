---
tags: [cmm, reference]
type: reference
status: historical
updated: 2026-12-05
---
# Feasibility

> **Historical (written 2026-10, before hands-on work):** the estimates and the error-map notes still apply. Since then the heads proved analog (keep the SIC-1) and the reader moved from Teensy to Pico 2 + OpenCMM. See [Decisions](decisions.md) and [Current State](current-state.md).

Technically feasible on a manual QM-353. Hardware is the easy part; software is where the hours go; the error map decides whether accuracy is acceptable.

## Signal chain

- DPROCUST.FIL names the old ISA board a plain counter card, which suggests the 36-pin cable carries raw quadrature (A/B/Z per axis) plus a probe trigger.
- No power inlet has been found, so the read heads and probe circuit are likely powered from the PC card through the cable. The new interface may need to supply +5 V (possibly ±12 V).

## Interface options

| Option | Cost | Notes |
|---|---|---|
| Teensy 4.1 + AM26C32 RS-422 receivers | ~$100 | 4 hardware quadrature decoders; route probe to encoder trigger/hold inputs for a simultaneous latch (verify in RT1062 reference manual) |
| STM32H7, timers in encoder mode | ~$50–150 | Same idea, more firmware |
| US Digital USB4 or similar | a few hundred | 4 channels, trigger-latch input, no firmware |
| Renishaw UCC MMI-2 | $$$ | Scales + probe interface, USB + I++, supports error map |

**Latch timing:** at 10 mm/s approach, 1 µs latency = 0.01 µm; 100 µs USB/OS jitter = 1 µm. Latch in hardware or MCU, never on the PC. Stream positions at ~1 kHz for approach vectors.

## Error map

MCOSMOS applied volumetric compensation in software, so this software must too. Two paths:

1. Decode `CMMCOMP.DAT` (MICOMP format, proprietary). High variance.
2. Refit a 21-parameter rigid-body model from the raw TMP calibration records in `data/calibration/00D030/`. Standard least squares.

## Software scope — 2.5D (recommended)

Plane + skew + origin alignment, then features in the aligned plane with heights along its normal.

| Module | Est. hours |
|---|---|
| Firmware, DAQ, DRO | 20–40 |
| Tip calibration | 5–10 |
| Single-point touch with tip comp | 5–10 |
| Circle, line, plane fits | 10–20 |
| Alignments | 10–15 |
| Constructions (distance, angle, intersection, bolt circle, polar) | 10–20 |
| Nominal/tolerance, pass/fail, CSV/PDF report | 15–30 |
| Touchscreen UI, foot switch | 20–40 |
| Validation | 10–20 |
| MH20 orientation library | 10–20 |
| **Total** | **~115–225 h** |

Full Lite-equivalent (3D features, more GD&T, program replay): ~240–510 h.

**Design rule:** store raw 3D ball-center points and fit in 3D internally; expose only 2.5D functions at first so 3D features are an add, not a rewrite.

## Economics

At ~250 h, break-even vs the $5k retrofit is ~$20/hr. Build for learning, ownership, a product, or a cheap path to a second machine — not to save money.
