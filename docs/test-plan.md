---
tags: [cmm, reference]
type: reference
status: superseded
updated: 2026-12-05
---
# Test & Discovery Plan

> **Superseded (2026-12-05):** kept for history. The current procedure is in the step pages ([Step 0 onward](guide/00-inventory.md)). Current facts: [Hardware Facts](hardware-facts.md).

Find out what the 36-pin cable carries, get live counts and probe triggers into a PC, measure raw accuracy, then decide DIY vs buy (see README decision gate).

Phases 0–4 take about a weekend and cost under $300. Phase 5 is the first real time commitment.

| Phase | Name | Time |
|---|---|---|
| 0 | Inventory | 1–2 h |
| 1 | Mechanical + air | 2–3 h |
| 2 | Pinout map | 3–5 h |
| 3 | Power-up | 1 h |
| 4 | Signals | 2–4 h |
| 5 | Counter + DRO | 20–40 h |
| 6 | Accuracy baseline | 6–10 h |

## Phase 0: Inventory and documentation

- [ ] Photograph nameplate: model, serial (00D030), date, power/air ratings.
- [ ] Photograph the 36-pin connector on both ends and any cable labels.
- [ ] Record probe head (MH20 or MH20i), probe (TP20?), stylus length/tip, reference sphere size/serial.
- [ ] Back up recovered floppy files to two places (also `data/calibration/`).
- [ ] Search MCOSMOS 3 disc/manuals for cable pinout, counter card model, air spec.
- [ ] Call Mitutoyo America with the serial: pinout, scale signal type/resolution, supply voltage, air spec, original MPE.

## Phase 1: Mechanical and air check

- [ ] Clean granite and ways; inspect for damage.
- [ ] Connect clean, dry, filtered air at rated pressure (add filter/regulator if needed).
- [ ] With air on, move each axis full travel. Never move axes without air.
- [ ] Check clamps and fine-feed knobs.
- [ ] Inspect scales and read heads for contamination or loose mounting.
- [ ] Check MH20/MH20i locks (MH20i: positive click per index).
- [ ] Check TP20 module seating, stylus, and reset.
- [ ] Soak 24 h before accuracy tests; log room temperature.

## Phase 2: Unpowered board inspection and pinout mapping

Step-by-step field guide: [Phase 2 Pin Guide](phase2-pin-guide.md)

1. Pull the main board cover and photograph the board.
2. Record IC part numbers near the cable and scale connectors.
   - 26LS31/AM26C31 or 26LS32 → RS-422 differential square waves (best case).
   - Op-amps/interpolators near scale inputs → likely analog 1 Vpp.
   - MCU/UART → serial, not raw quadrature.
3. Look for an onboard power source (transformer, inlet, regulators).
4. DMM continuity from each breakout terminal to the board:
   - GND → chassis / copper planes.
   - Vcc → line driver Vcc (pin 16 on 26LS31/32) or regulator.
   - Scale lines → X/Y/Z read-head connectors.
   - Probe line → probe connector.
5. Fill in [Pinout Log](../hardware/pinout.md).

## Phase 3: Controlled power-up

See [Wiring Setup](wiring-setup.md).

1. Confirm rail voltage (5 V direct, higher if feeding a regulator, ±12 V if split rails).
2. Output off; set 0–1 V, current limit ~100 mA.
3. + to Vcc, − to GND; verify polarity with DMM. Nothing else on the cable.
4. Ramp slowly; stop if CC trips at low voltage.
5. Expect ~100–150 mA per read head (typical, not Mitutoyo spec). Raise limit in steps only as needed.
6. Verify 4.75–5.25 V at IC pins.
7. Check for hot parts. Log voltage and current.

## Phase 4: Signal characterization

1. Air on; scope ground on GND only; CH1 X A+, CH2 X A−.
2. Move X slowly. Record waveform (square/sine), levels, single-ended vs differential, A/B phase and direction.
3. Find Z index pulse(s).
4. Repeat for Y and Z.
5. Probe line: trigger edge, levels, chatter on trigger and reseat.
6. Logic analyzer on all A/B + probe; PulseView quadrature decode for direction and count continuity.
7. Resolution: move a known distance; decoded counts (4×) ÷ distance = counts/mm. Expect ~0.5 µm/count; confirm with Mitutoyo.

## Phase 5: Prototype counter and DRO

1. Teensy 4.1 + AM26C32 (or off-the-shelf latch board). Supply scale power from the Phase 3 rail.
2. Firmware: hardware quadrature per axis, hardware/sub-µs probe latch, debounce + re-arm, ~1 kHz stream over USB.
3. PC: XYZ DRO in mm + latched point log.
4. Checks:
   - Full-travel round trip to a hard stop ×10: drift 0–2 counts.
   - Direction signs match HOSEI.DEF axis matrix.
   - 10 touches on one spot: spread < ~1 µm.
   - Fast hand traverse: no lost counts.

## Phase 6: Raw accuracy baseline

1. Qualify probe on sphere at A0B0 (5+ points).
2. Sphere ×10: center and diameter spread.
3. Gauge blocks (ISO 10360-2 style): 3–5 lengths ~25–300 mm, 7 orientations, 3 repeats, bidirectional.
4. Ring gauge: center and two corners.
5. E = measured − calibrated; plot vs length per orientation.
6. Log temperatures; soak gauges.
7. Repeat 3–5 with error map applied.

## Decision gate

| Result | Next step |
|---|---|
| Quadrature, clean counts, error within ~2× spec | Build the 2.5D software |
| Quadrature, large error the map doesn't fix | Buy CMM-Manager, or re-map with step gauge / ball plate |
| Analog 1 Vpp | Price an interpolator; compare with $5k retrofit |
| Serial / proprietary | Buy CMM-Manager or the original Mitutoyo card |
| Mechanical problems | Fix or price repairs first |
