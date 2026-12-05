---
tags: [cmm, reference]
type: reference
status: superseded
updated: 2026-12-05
---
# Test Wiring Setup

> **Superseded (2026-12-05):** kept for history. The current procedure is in Steps 3 and 5 ([Step 5](guide/05-counter-dro.md)). Current facts: [Hardware Facts](hardware-facts.md).

```
 Bench supply            36-pin breakout                       CMM main board
 +----------+            +------------------+                  +-----------------+
 |  +  -----|--(red)---->| Vcc (pin TBD)    |                  | Line drivers    |
 |  -  -----|--(blk)---->| GND              |                  | Scale heads x3  |
 +----------+            | A+ (X axis)      |====36-pin cable==| Probe (TP20)    |
                         | A- (X axis)      |                  | Air bearings    |
 Oscilloscope            | B+/B-, Z, Y/Z    |                  +-----------------+
 +----------+            | Probe trigger    |                          ^
 | CH1 -----|--(yel)---->| A+               |                          |
 | CH2 -----|--(grn)---->| A-               |                     Shop air
 | GND clip-|--(dash)--->| GND (2nd pin)    |
 +----------+            +------------------+
```

Pin assignments are placeholders until Phase 2 continuity mapping confirms them.

## Confirm the rail first (unpowered)

- Trace a logic IC's supply pins to the breakout: 26LS31/26LS32 pin 16 = Vcc, pin 8 = GND.
- If the Vcc cable pin feeds a 7805/LM317 input, the cable carries a higher voltage (often 9–15 V).
- Op-amps or 78xx/79xx pairs may mean ±12 V → dual-channel supply in series, midpoint = GND.
- Verify all GND pins are common.

## Supply setup

1. Output off. Voltage 0–1 V. Current limit ~100 mA (short leads, set CC, output off).
2. + to Vcc terminal, − to GND terminal; 20–22 AWG with ferrules.
3. Re-check polarity with DMM. Nothing else on the cable.

## Power-up

1. Ramp slowly toward target, watching current. CC at low voltage = stop.
2. Expect ~100–150 mA per optical read head (typical, not Mitutoyo spec).
3. Raise limit 250 → 500 → 750 mA only as needed.
4. Verify 4.75–5.25 V at IC pins. Check for hot parts.

## Scope

- Bench supply output is normally floating; clip scope ground to GND terminal only (scope ground = earth).
- CH1 A+, CH2 A−, math CH1 − CH2 for differential. If A− is absent → single-ended TTL.
- Probe line: one channel, deflect stylus, expect a clean step.
- Air on before moving any axis.

## Equipment

| Item | Cost |
|---|---|
| DMM | have |
| 36-pin half-pitch screw-terminal breakout to mate with the Honda PCS-E36 connector | $25–40 |
| Current-limited bench supply 0–30 V / 0–3 A | $60–100 |
| Scope, 2–4 ch, 20 MHz+ | $100–500 |
| USB logic analyzer 8 ch 24 MHz + PulseView | $15 |
| Air filter/regulator | $30–80 |
