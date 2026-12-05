# Step 5 — Prototype counter and DRO

**Status:** ⬜ not started · **Time:** 20–40 h · **Cost:** ~$100

[← Guide index](README.md)

**Read first:** [Scale Interface Options](../scale-interface-options.md) (keep the SIC-1 or read the scales directly) and [OpenCMM Review](../opencmm-review.md) (Pico 2 firmware and software to reuse).

## Goal
Get live XYZ counts and hardware-latched probe points into a PC.

## Tools and parts
- Teensy 4.1
- AM26C32 RS-422 receivers (or direct TTL per Step 4)
- Breadboard/perfboard, connectors
- PC with Python

## Safety
- Supply scale power from the rail confirmed in Step 3, with current limit.
- Latch in hardware/MCU, never on the PC: 100 µs USB jitter ≈ 1 µm at 10 mm/s.

## Procedure
1. Wire A/B (and Z) per axis through the receivers to the Teensy's hardware quadrature (ENC) inputs.
2. Route the probe trigger to the encoder trigger/hold inputs (via XBAR) so all three counts latch simultaneously, or a sub-µs ISR.
3. Firmware (`firmware/`): 32-bit or overflow-extended counts, probe debounce + re-arm only after reseat, ~1 kHz position stream over USB serial, latched points as events.
4. PC (`software/`): simple XYZ DRO in mm + latched point log.
5. Run the acceptance checks below and log them in `logs/`.

## Record
- Wiring diagram (photo + `hardware/`)
- Firmware version/commit
- Acceptance results

## Pass criteria
- [ ] Full-travel round trip to a hard stop ×10: drift 0–2 counts
- [ ] Axis direction signs match HOSEI.DEF axis matrix
- [ ] 10 touches on one spot: latched spread < ~1 µm
- [ ] Fast hand traverse: no lost counts

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/05-counter-dro/` as `05-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
