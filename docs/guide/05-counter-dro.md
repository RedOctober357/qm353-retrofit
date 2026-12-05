# Step 5 — Prototype counter and DRO

**Status:** ⬜ not started · **Time:** 20–40 h · **Cost:** ~$100

[← Guide index](README.md)

**Read first:** [Scale Interface Options](../scale-interface-options.md) (keep the SIC-1 or read the scales directly) and [OpenCMM Review](../opencmm-review.md) (Pico 2 firmware and software to reuse).

**Aligned with OpenCMM (Ryan, 2026-12-05):** use a Raspberry Pi Pico 2 and OpenCMM's firmware and NDJSON serial protocol, so OpenCMM's desktop app works unchanged. Deliberate differences: AM26C32 differential receivers on every axis and the probe (OpenCMM reads A+/B+ single-ended), a separate current-limited 12 V supply for the SIC-1 (OpenCMM powers its scales from USB), and reference-mark capture if the SIC-1 outputs it. A Teensy 4.1 stays as the fallback if Pico IRQ latching proves too slow.

## Goal
Get live XYZ counts and hardware-latched probe points into a PC.

## Tools and parts
- Raspberry Pi Pico 2 (RP2350), ~$5–7 (Teensy 4.1 as fallback)
- AM26C32 RS-422 receivers ×2 (3 axes A/B + probe/reference), 3.3 V-compatible outputs (or direct TTL per Step 4)
- Honda PCS-E36 mating plug or breakout for the SIC-1 cable
- Current-limited 12 V supply for the SIC-1
- Breadboard/perfboard, connectors
- Windows PC for OpenCMM (or Python for quick tests)

## Safety
- Supply scale power from the rail confirmed in Step 3, with current limit.
- Latch in hardware/MCU, never on the PC: 100 µs USB jitter ≈ 1 µm at 10 mm/s.

## Procedure
1. Wire A/B per axis from the SIC-1 output through the AM26C32 receivers to the Pico 2 pins OpenCMM uses: X GP2/GP3, Y GP6/GP7, Z GP10/GP11, probe GP14. Keep A before B (pin A = PIO in_base).
2. Probe: TP20 normally-closed contact (or the SIC-1's probe output) through a receiver or pull-up to GP14; all three counts latch in the hard IRQ.
3. Firmware: start from OpenCMM's `firmware/pico2/main.py` (GPL-3.0; keep its notice if copied into `firmware/`). Keep its NDJSON `dro`/`hit` messages and `PING`/`ZERO` commands. Add reference-mark handling if available.
4. PC: run the OpenCMM desktop app with a QM-353 machine package (0.0005 mm/count to confirm in Step 4, travel ~450 × 500 × 300 mm, axis signs from HOSEI.DEF) and use its DRO and hit log.
5. Run the acceptance checks below and log them in `logs/`.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- OpenCMM's firmware (Pico 2, MicroPython, one PIO quadrature decoder per axis, probe IRQ latch) does what this step describes. Its NDJSON serial protocol (`dro`/`hit` messages, `PING`/`ZERO`) is what its desktop app expects.
- The plan above starts from OpenCMM's firmware. If we fall back to a Teensy, keep the same protocol so OpenCMM's software works unchanged.
- Add what OpenCMM lacks: AM26C32 differential receivers, a separate 12 V supply for the SIC-1, and Z/reference handling if Step 4 finds it.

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
