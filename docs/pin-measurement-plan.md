---
tags: [cmm, reference, pinout, procedure, rs422, sic-1]
type: reference
status: current
updated: 2026-12-07
---
# 36-Pin Connector Measurement Plan

**What this is:** the exact bench procedure for [Step 2](guide/02-pinout.md). It finds, on the SIC-1's 36-pin Honda connector (CN2), every **GND** pin, the **+12 V** pin(s), the **A, B and reference (Z) differential pairs** for X, Y and Z, the **probe** line if it is there, and which pins are **unused**. Record everything in [Pinout Log](../hardware/pinout.md) (print it). That table is all [Step 5](guide/05-counter-dro.md) needs to wire the AM26LV32 receivers to the Pico.

**Time:** about 2 hours power-off, 30–45 min power-on.

**Why continuity, and why not from TP5:** TP5 is the raw analog sine from the X head, *before* the SIC-1 interpolates it. Nothing analog leaves on the 36-pin connector: the connector carries the digital outputs of the three 26C31 RS-422 driver chips (U17, U18, U19). So you beep from those chips' output legs to the connector, not from the test points. Continuity finds which contacts are pairs, GND and +12 V. It can't say which pair is X, Y or Z, or A vs B; a short power-on check does that (Part C).

## 1. Tools

| Tool | Use | Have it? |
|---|---|---|
| Klein MM450 | Continuity (beep), Ω, DC volts, diode mode | Yes |
| FNIRSI 2C53T | Power-on: see which contacts toggle; both channels for A/B phase if the second probe is available | Yes |
| SPS-3010 bench supply | 12.00 V, **1.0 A limit**, on TP23 (+) / TP21 (−), as in [Step 3](guide/03-power-up.md) | Yes |
| Needle-tip probes, or a sewing pin taped to a meter lead | The contacts are 1.27 mm apart | Buy or improvise |
| Micro-grabber (or alligator) clip lead | Park one meter lead on a chip leg or TP while the other sweeps | Recommended |
| Magnifier or phone macro | Read pin numbers on the connector and find chip pin 1 | Yes |
| Masking tape, fine marker, printed Pinout Log | Labels and recording | Yes |
| ESD: wrist strap to the frame, or touch bare frame metal first | Every time before touching the board | — |

## 2. Best guess from the photos (starting point, not fact)

From Ryan's board photos: `00-sic1-board-left.jpg`, `00-sic1-board-right.jpg`, `02-line-drivers-26c31.jpg`, the full-resolution connector close-up (uploaded 2026-12-05, same view as `00-cable-connector-36pin.jpg`) and `02-cable-plug-open.jpg`. Confirm every line with the meter.

| # | Guess | Confidence | Based on |
|---|---|---|---|
| G1 | All connector signals come from **U17, U18, U19 (26C31)**, through filter parts **FL28–FL36** between the chips and CN2. Nothing else on the board sits between the scale electronics and CN2. | High | Connector close-up: FL28–FL36 in one column between CN2 and the three chips |
| G2 | **Chip orientation:** the round dimple on each chip is at the end nearest the "U17/U18/U19" label (bottom right in the photos, with the connector on the left). That corner is **pin 1**. So the column of legs **facing the connector is pins 9–16** (9 at the top, 16 at the bottom, next to the C53/C54/C55 capacitor) and the far column is **pins 8 (top) to 1 (bottom)**. | Medium | Chip markings read bottom-to-top; the dimple and the decoupling cap (C53 under U17) both sit at the pin 1 / pin 16 end. The pink dot is a paint mark, not pin 1. **Check before you start (step B1).** |
| G3 | **9 differential pairs are used**, 3 per chip: **A, B and reference (Z) for one axis per chip.** One of the four drivers on each chip may be spare, or may carry the probe or an alarm line. | Low–medium | 9 filter parts (FL28–FL36). They look like 4-terminal parts, i.e. one 2-line filter or common-mode choke per pair. 3 axes × A/B/Z = 9 pairs |
| G4 | **Chip to axis: U17 = X, U18 = Y, U19 = Z** (board order top to bottom; the scale inputs are CN1 X, CN4 Y, CN7 Z in that order too). | Low | Layout order only. Part C settles it |
| G5 | **Probe (CN10, TF):** probably comes out on one spare 26C31 channel, not as a bare contact. | Low | The old ISA card read probe hits; a spare driver channel per chip is available |
| G6 | **+12 V comes in on the connector** (1–2 contacts), with **several GND contacts** spread along it (one per few pairs is typical). +5 V is probably **not** on the connector. | Medium | The COSEL ZUS3 1205 (12 V → 5 V) is the only power part and there is no power inlet |
| G7 | **The connector shell may not be DC-tied to GND.** Two orange disc capacitors sit right under CN2, likely shell/frame to GND. So beep for GND against **TP21**, not against the shell or chassis. | Medium | Connector close-up |
| G8 | **The original cable is a twisted-pair cable:** wires in pastel colors (orange, yellow, pink, white/grey) with printed marks, pairs sharing a color. Two wires of the same color with matching marks are almost certainly one + / − pair. | Medium | `02-cable-plug-open.jpg` |
| G9 | **Contact layout on the plug:** the open plug shows 18 IDC slots on the visible face, in two staggered lines of 9. The other 18 are probably on the opposite face. Check both faces before numbering. | Medium | `02-cable-plug-open.jpg` |

**Pin numbering on CN2:** not readable in any photo. Honda half-pitch connectors usually have tiny molded numbers (1, 18, 19, 36) at the ends of the insulator. Find them with the magnifier (step B1).

**26C31 pinout (TI AM26C31, all three chips):**

| Chip pin | Function | Chip pin | Function |
|---|---|---|---|
| 1 | 1A (input from the board) | 16 | VCC (+5 V) |
| 2 | **1Y (+ out)** | 15 | 4A (input) |
| 3 | **1Z (− out)** | 14 | **4Y (+ out)** |
| 4 | G (enable, high = on) | 13 | **4Z (− out)** |
| 5 | **2Z (− out)** | 12 | G̅ (enable, low = on) |
| 6 | **2Y (+ out)** | 11 | **3Z (− out)** |
| 7 | 2A (input) | 10 | **3Y (+ out)** |
| 8 | GND | 9 | 3A (input) |

Pairs: **2/3, 6/5, 10/11, 14/13** (+/−). With power off, the AM26C31's outputs go high-impedance, so pins only beep through copper, never through the chip.

## 3. Safety rules (both parts)
- **Air on** before moving any axis, even by hand.
- **The Pico is not connected** at any point in this plan. 26C31 outputs swing to ~5 V and the connector carries +12 V; neither may ever reach a Pico pin. In Step 5 the Pico only sees the AM26LV32 receiver outputs (3.3 V).
- **Never bridge two contacts** with a probe tip while powered. A 26C31 output shorted to +12 V is dead. Use one needle tip at a time; park the other lead on a clip.
- Power the board only from the bench supply at **12.00 V, 1.0 A limit**. The far end of the original cable stays unplugged from anything.
- ESD: touch bare frame metal before touching the board each time.

## Part A — Set up (15 min)
1. Air on. CMM power off. Original cable: SIC-1 end plugged into CN2, far end disconnected from everything.
2. Open the cable plug cover (as in `02-cable-plug-open.jpg`) so the gold IDC contacts are exposed. You probe on those; the board side of CN2 is not reachable.
3. Find the **molded pin numbers** on the plug insulator. Mating plugs are mirrored, so take the numbers off the **plug**, and photograph the plug with your numbering written on tape beside it. If there are no numbers, number one face 1–18 and the other 19–36 from the same end, and photograph it.
4. Note in the Pinout Log, for each contact, whether a wire is attached and its color and marks (G8). Contacts with no wire are unused.

## Part B — Power off: continuity map (about 2 h)
Board unpowered (bench supply off **and disconnected**). MM450 on continuity. If a contact doesn't beep where you expect, switch to Ω: a filter part can add a few ohms (anything under ~100 Ω counts as connected).

**B1. Check chip pin 1 (5 min).** Clip one lead to **TP21 (GND)**. Touch the leg you think is **pin 8** of U17 (far column, top, per G2). It should beep. Touch the leg you think is **pin 16** (connector column, bottom). It should **not** beep, but it should beep to **TP22 (+5 V)**. If it's the other way round, the chip is turned 180° from G2: pin 1 is at the top of the connector-side column. Rewrite your leg map and recheck. Do this for U17 only; U18 and U19 sit the same way.

**B2. GND contacts.** Lead clipped to **TP21**. Touch every contact 1–36. Every beep = **GND**. Write `GND` in the Pinout Log. Then check one GND contact against the connector shell: beep or not (answers G7).

**B3. +12 V contacts.** Lead clipped to **TP23**. Touch every contact. Beep = **+12 V in**. (Expect 1–2.)

**B4. +5 V.** Lead on **TP22**. Touch every contact. Expect none. Any beep = +5 V out (do not use it to power anything).

**B5. Signal pairs (the main job).** For each chip U17, U18, U19 in turn, clip one lead to output leg **2**, sweep all unassigned contacts, and write the one that beeps in the chip table below. Then legs **3, 6, 5, 10, 11, 14, 13**. One chip is 8 legs × the remaining contacts: about 10 minutes once you're in a rhythm.
- A leg that beeps to **no** contact is an unused driver output. Write `none`.
- Both legs of a pair should land on contacts with the **same wire color** (G8). If they don't, recheck.

**B6. Leftovers.** For each contact still unassigned and that has a wire:
- Beep it against the **CN10 (TF, probe)** connector pins. A beep = probe passed straight through as a contact.
- Then against the **26C31 input legs (1, 7, 9, 15)** and **enables (4, 12)**, just to rule them out.
- Still nothing? Mark `?`. Don't guess.

**B7. Resistance and diode checks (5 min, optional).** On each pair you found, measure Ω between + and −: expect **open / MΩ** (no termination on the driver side; the 120 Ω terminations go on our receiver board). Diode mode, black on TP21, red on each signal contact: a reading around 0.4–0.8 V is normal (the chip's protection diode); 0.000 means you're on a GND contact.

**Done when:** every contact 1–36 is GND, +12 V, +5 V, a chip leg, probe, unused (no wire) or `?`.

### Chip tables (fill in)

**U17** (guess: X)

| Chip leg | Function | Connector contact | Wire color / marks | Notes |
|---|---|---|---|---|
| 2 | 1Y (+) | | | |
| 3 | 1Z (−) | | | |
| 6 | 2Y (+) | | | |
| 5 | 2Z (−) | | | |
| 10 | 3Y (+) | | | |
| 11 | 3Z (−) | | | |
| 14 | 4Y (+) | | | |
| 13 | 4Z (−) | | | |

**U18** (guess: Y)

| Chip leg | Function | Connector contact | Wire color / marks | Notes |
|---|---|---|---|---|
| 2 | 1Y (+) | | | |
| 3 | 1Z (−) | | | |
| 6 | 2Y (+) | | | |
| 5 | 2Z (−) | | | |
| 10 | 3Y (+) | | | |
| 11 | 3Z (−) | | | |
| 14 | 4Y (+) | | | |
| 13 | 4Z (−) | | | |

**U19** (guess: Z)

| Chip leg | Function | Connector contact | Wire color / marks | Notes |
|---|---|---|---|---|
| 2 | 1Y (+) | | | |
| 3 | 1Z (−) | | | |
| 6 | 2Y (+) | | | |
| 5 | 2Z (−) | | | |
| 10 | 3Y (+) | | | |
| 11 | 3Z (−) | | | |
| 14 | 4Y (+) | | | |
| 13 | 4Z (−) | | | |

Copy the results into the 1–36 table in [Pinout Log](../hardware/pinout.md).

## Part C — Power on: name each pair (30–45 min)
Only the **+ contact** of each pair found in Part B needs checking (the − contact is always its opposite).

**C1. Power up.** Bench supply 12.00 V, 1.0 A limit, on TP23 (+) / TP21 (−). Switch on. Check ~0.24 A and the green LED per axis (as in Step 3). Anything else (CC light on, current well above 0.3 A): switch off and stop.

**C2. Rest levels (meter, 5 min).** MM450 on DC volts, black lead clipped to TP21. Axes still. Read each signal contact:
- **Live pair:** one side **high (about 3.5–5 V)**, its partner **low (about 0–0.5 V)**. Not 2.5 V: these are digital lines, so at rest they sit at one level or the other. (2.5 V belongs to the analog test points like TP5.)
- **Both sides of a pair low, or drifting:** a disabled or spare driver.
- **+12 V contact:** 12 V. **GND:** 0 V.
Write the rest level of each contact in the Pinout Log.

**C3. Which axis (scope, 20 min).** 2C53T: ground clip on a GND contact or TP21, DC coupling, 2 V/div, 1 ms/div, trigger rising edge at ~1.5 V, or just watch the meter.
1. Put the probe on one + contact.
2. Move **X** slowly by hand (a few mm per second), then stop. A contact that shows a square wave (0 to ~4–5 V) while X moves, and freezes high or low when X stops, is an **X line**.
3. Repeat with Y, then Z. Each axis should give **two pairs (A and B)** that toggle constantly.
4. A pair that stays put through most of the travel and **blips once at one place** is that axis's **reference mark (Z)**. Move the full travel slowly to find it, and note roughly where it fires.
5. A pair that never toggles with any axis: put the probe on it and **deflect the stylus** by hand. If it changes while deflected and returns when it reseats, it's the **probe**. Note which level is "seated" and which is "triggered".

**C4. A vs B (optional).** With the second 2C53T probe: CH1 on one pair's +, CH2 on the other pair's + of the same axis, 0.5 ms/div, move the axis slowly in the + direction. The one whose edges come first is **A**. With one probe, skip this: wire them, and if the axis counts backwards, swap A and B in the Pico wiring or flip the axis sign in OpenCMM.

**C5. Power off.** Supply off, then disconnect.

## 4. What to send back
Photos of the filled-in chip tables and Pinout Log, plus the plug-numbering photo. Claude then updates [Hardware Facts](hardware-facts.md), the Step 5 wiring table and [Current State](current-state.md).

## 5. OpenCMM check
Checked against [OpenCMM](https://github.com/jlsmachine/OpenCMM) at commit 97c0f1c (no change since the 2026-12-05 review). Details in [OpenCMM Review](opencmm-review.md).
- **Same:** OpenCMM only needs **A and B per axis plus the probe**. Map them onto its pins: X A/B GP2/GP3, Y A/B GP6/GP7, Z A/B GP10/GP11, probe GP14. Its PIO decoder needs B on the GPIO right after A.
- **Different (already decided):** OpenCMM wires A+ and B+ single-ended into the Pico with pull-ups. We find both + and − of every pair and use AM26LV32 receivers, which keeps the RS-422 noise immunity and keeps 5 V off the Pico.
- **Addition:** reference (Z) pairs. OpenCMM ignores them; we route them to GP4/GP8/GP12 for homing and any error map.
- **Probe polarity:** OpenCMM's firmware has a pull-up on GP14 and treats **0 = seated, 1 = triggered** (it arms only when the pin reads 0). If the probe comes out as a 26C31 pair, pick whichever side (+ or −) is **low when seated** at the receiver output. Record the seated/triggered levels in C3 step 5.
