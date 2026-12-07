---
tags: [cmm, reference]
type: reference
status: current
updated: 2026-12-07
---
# 36-Pin Cable Pinout Log

Fill in during Phase 2 (unpowered continuity) and Phase 4 (scope). Mark untraced pins `?`.

Connector: Honda PCS-E36LMD, 36-pin half-pitch, CMM side.

> **Update 2026-12-05 (Step 0 photos):** the connector on the CMM's scale board (SIC-1 / UD1SRDABS) is a **Honda PCS-E36LMD, 36 pins** (half-pitch), confirmed by Ryan. Rows 37–50 below are unused. Board connectors: CN1 X scale, CN4 Y scale, CN7 Z scale, CN10 TF (probe), CN100 cable to the chassis. Power test points: TP22 +5 V, TP21 GND, TP23 +12 V (COSEL ZUS3 1205, 12 V in → 5 V out), so the board likely takes +12 V over the PC cable. Line drivers at the connector: U17/U18/U19 = TI 26C31 (RS-422). Trace each 26C31 output pin (pins 2/3, 6/5, 10/11, 14/13 = 1Y/1Z … 4Y/4Z) to the 36-pin connector; Vcc is pin 16, GND pin 8.

## Cable plug map (PCS-E36FA, fill in)
Procedure: [Pin Measurement Plan](../docs/pin-measurement-plan.md) (Part B continuity, Part C power-on); its chip tables for U17/U18/U19 feed this table. Contact numbering: as written down and photographed before probing. + outputs are 26C31 legs 2/6/10/14, − outputs legs 3/5/11/13.

| Pin | Wire color / marks | Beeps to (TP21 / TP23 / TP22 / U17–U19 leg / CN10 / none) | Level at rest (V) | Toggles when moving (X / Y / Z / once = ref / stylus / never) | Signal (X A+, X A−, X B±, X ref±, …, probe, GND, +12 V, unused) | Notes |
|---|---|---|---|---|---|---|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |
| 4 | | | | | | |
| 5 | | | | | | |
| 6 | | | | | | |
| 7 | | | | | | |
| 8 | | | | | | |
| 9 | | | | | | |
| 10 | | | | | | |
| 11 | | | | | | |
| 12 | | | | | | |
| 13 | | | | | | |
| 14 | | | | | | |
| 15 | | | | | | |
| 16 | | | | | | |
| 17 | | | | | | |
| 18 | | | | | | |
| 19 | | | | | | |
| 20 | | | | | | |
| 21 | | | | | | |
| 22 | | | | | | |
| 23 | | | | | | |
| 24 | | | | | | |
| 25 | | | | | | |
| 26 | | | | | | |
| 27 | | | | | | |
| 28 | | | | | | |
| 29 | | | | | | |
| 30 | | | | | | |
| 31 | | | | | | |
| 32 | | | | | | |
| 33 | | | | | | |
| 34 | | | | | | |
| 35 | | | | | | |
| 36 | | | | | | |

## Board-side log (original table)

| Pin | Board net / IC pin | Function | Level | Notes |
| --- | ------------------ | -------- | ----- | ----- |
| 1   |                    |          |       |       |
| 2   |                    |          |       |       |
| 3   |                    |          |       |       |
| 4   |                    |          |       |       |
| 5   |                    |          |       |       |
| 6   |                    |          |       |       |
| 7   |                    |          |       |       |
| 8   |                    |          |       |       |
| 9   |                    |          |       |       |
| 10  |                    |          |       |       |
| 11  |                    |          |       |       |
| 12  |                    |          |       |       |
| 13  |                    |          |       |       |
| 14  |                    |          |       |       |
| 15  |                    |          |       |       |
| 16  |                    |          |       |       |
| 17  |                    |          |       |       |
| 18  |                    |          |       |       |
| 19  |                    |          |       |       |
| 20  |                    |          |       |       |
| 21  |                    |          |       |       |
| 22  |                    |          |       |       |
| 23  |                    |          |       |       |
| 24  |                    |          |       |       |
| 25  |                    |          |       |       |
| 26  |                    |          |       |       |
| 27  |                    |          |       |       |
| 28  |                    |          |       |       |
| 29  |                    |          |       |       |
| 30  |                    |          |       |       |
| 31  |                    |          |       |       |
| 32  |                    |          |       |       |
| 33  |                    |          |       |       |
| 34  |                    |          |       |       |
| 35  |                    |          |       |       |
| 36  |                    |          |       |       |
| 37  |                    |          |       |       |
| 38  |                    |          |       |       |
| 39  |                    |          |       |       |
| 40  |                    |          |       |       |
| 41  |                    |          |       |       |
| 42  |                    |          |       |       |
| 43  |                    |          |       |       |
| 44  |                    |          |       |       |
| 45  |                    |          |       |       |
| 46  |                    |          |       |       |
| 47  |                    |          |       |       |
| 48  |                    |          |       |       |
| 49  |                    |          |       |       |
| 50  |                    |          |       |       |

## Board ICs found

| Ref / location | Part number | Role | Notes |
|---|---|---|---|
| | | | |

## Power

| Rail | Cable pin(s) | Measured V | Steady current | Notes |
|---|---|---|---|---|
| | | | | |
