# Step 5 — Prototype counter and DRO

**Status:** ⬜ not started · **Time:** 20–40 h · **Cost:** ~$100

[← Guide index](README.md)

**Read first:** [Scale Interface Options](../scale-interface-options.md) (keep the SIC-1 or read the scales directly) and [OpenCMM Review](../opencmm-review.md) (Pico 2 firmware and software to reuse).

**Aligned with OpenCMM (Ryan, 2026-12-05):** use a Raspberry Pi Pico 2 and OpenCMM's firmware and NDJSON serial protocol, so OpenCMM's desktop app works unchanged. Deliberate differences: AM26C32 differential receivers on every axis and the probe (OpenCMM reads A+/B+ single-ended), a separate current-limited 12 V supply for the SIC-1 (OpenCMM powers its scales from USB), and reference-mark capture if the SIC-1 outputs it. A Teensy 4.1 stays as the fallback if Pico IRQ latching proves too slow.

## Goal
Get live XYZ counts and hardware-latched probe points into a PC.

## Tools and parts
- Raspberry Pi Pico 2 (RP2350), ~$5–7 (Teensy 4.1 as fallback)
- RS-422 receivers, 3.3 V type: **AM26LV32** (runs from the Pico's 3.3 V, outputs are 3.3 V, inputs take the SIC-1's 5 V RS-422) ×3 (12 channels: X/Y/Z A/B = 6, probe, reference marks), plus spares. Plain AM26C32 runs at 5 V and outputs 5 V, so don't feed it straight into the Pico.
- Honda PCS-E36 mating plug or breakout for the SIC-1 cable
- Current-limited 12 V supply for the SIC-1 (the bench supply works for now)
- Breadboard/perfboard, connectors
- Windows PC for OpenCMM (or Python for quick tests)

### Shopping list (Step 5 reader, aligned with OpenCMM)
| Qty | Part | Why | Approx. |
|---|---|---|---|
| 2 | [Raspberry Pi Pico 2](https://www.raspberrypi.com/products/raspberry-pi-pico-2/) (RP2350), with headers (Pico 2 H) | OpenCMM's MCU; one spare | $5–7 each |
| 4 | [AM26LV32E](https://www.ti.com/product/AM26LV32E) quad RS-422 receiver, 3.3 V (SOIC-16, e.g. AM26LV32EIDR; [datasheet](https://www.ti.com/lit/gpn/am26lv32e)) | 3.3 V receivers for 12 channels + 1 spare | $2–4 each |
| 4 | SOIC-16 to DIP adapter boards | Lets the receivers go on a breadboard | ~$1 each |
| 12 | 120 Ω resistors (1/4 W) | RS-422 line termination at each receiver input pair | pennies |
| 8 | 0.1 µF ceramic capacitors | Decoupling at each receiver | pennies |
| 0–1 | **Optional:** spare Honda **PCS-E36FA** plug (the same part as the original PC cable's plug). Not needed: the original cable and its PCS-E36FA plug are available (photo below), so reuse that plug or tap the cable. | Spare only | $10–30 |
| 1 | Breadboard + jumper wires, or perfboard | Prototype | $10–15 |
| 1 | USB cable (data, not charge-only) | Pico to PC | — |
| — | 12 V supply | Bench supply for now; a 12 V 1 A DIN supply later | — |

Total roughly **$40–60** without the supply or a spare plug.

**Original PC cable (2026-12-05):** the plug on the original cable is a **Honda PCS-E36FA** with solder cups and a shielded cable (foil/braid clamped in the shell). Reuse it: open the shell and either solder the receiver wiring to the cut cable end or tap the cups. Only the populated cups carry signals, so note which cup numbers have wires; that narrows the Step 2 pin mapping to those pins.

![05-pc-cable-plug-pcs-e36fa.jpg](images/05-counter-dro/05-pc-cable-plug-pcs-e36fa.jpg)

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
