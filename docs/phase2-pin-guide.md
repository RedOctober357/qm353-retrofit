---
tags: [cmm, reference]
type: reference
status: superseded
updated: 2026-12-05
---
# Phase 2 Field Guide: Investigating the CMM Pins

> **Superseded (2026-12-05):** kept for history. The current procedure is in Step 2 ([Step 2](guide/02-pinout.md)). Current facts: [Hardware Facts](hardware-facts.md).

**Goal:** find out what the 36-pin cable carries, without powering anything.
**Time:** 3–5 hours. Can be split over several sessions.
**Result:** a filled-in pin log, plus the answer to one question: keep the 36-pin cable, or bypass the board?

---

## Before you start

**Safety rules**
- Everything stays **unpowered** for this whole phase.
- **Air on** before moving any axis, even for a second.
- Touch a grounded surface before handling the board (ESD).
- Don't pry connectors off. Photograph them first, then unplug them gently.

**Tools**
- [ ] DMM, with continuity (beep) and diode modes
- [ ] 36-pin half-pitch screw-terminal breakout (Honda PCS-E36 mate)
- [ ] Phone camera and flashlight
- [ ] Magnifier, or the phone's zoom
- [ ] Pen, and a printed copy of `hardware/pinout.md`
- [ ] Masking tape and a marker for labels
- [ ] Screwdrivers for the board cover

**Shortcut — try this first (15 min)**
- [ ] Check the MCOSMOS 3 manuals for a 36-pin cable pinout.
- [ ] Call Mitutoyo America with serial **00D030**. Ask for:
  - the 36-pin pinout
  - the scale signal type
  - the supply voltage

If you get a pinout, the rest of this guide becomes a check of theirs, not a search.

---

## Step 1 — Power down and open up (15 min)

1. Unplug the CMM from everything: the 36-pin cable, and any power you find.
2. Turn the air off.
3. Find the main board. It's where the 36-pin cable goes into the machine.
4. Remove the cover. Put the screws in a cup.

✅ **Done when:** you can see the board and the 36-pin connector.

---

## Step 2 — Photograph everything (15 min)

Take these photos before touching anything:

- [ ] The whole board, straight on
- [ ] The back of the board, if you can reach it
- [ ] The 36-pin connector, close up
- [ ] Every other connector on the board, close up: these go to the read heads and the probe
- [ ] Every label, sticker and part number

**Tip:** shoot at an angle as well, so the chip markings don't glare.

✅ **Done when:** you could find every connector again from the photos alone.

---

## Step 3 — Read the chips (30 min)

Find the chips near the 36-pin connector and near the scale connectors. Write down every part number.

**What the chips tell you**

| If you see… | It means | Good or bad? |
|---|---|---|
| **26LS31**, **AM26C31**, **26LS32**, **AM26C32** | RS-422 differential signals | 👍 Best case |
| **74HC**, **74LS** or **74ACT** buffers only | Single-ended 5 V TTL signals | 👍 Easy |
| Op-amps (**LM358**, **TL072**, etc.) near the scale inputs | Analog sine/cosine signals | ⚠️ Needs an interpolator |
| A microcontroller, **UART**, or a big custom chip | Serial or proprietary data | ⚠️ Probably bypass the board |

✅ **Done when:** you have a list of chip part numbers, each with where it sits.

---

## Step 4 — Look for power on the board (15 min)

Look for any of these:

- [ ] A transformer
- [ ] An AC power inlet or fuse
- [ ] Voltage regulators: **7805**, **7812**, **7912**, **LM317** (3-leg parts, often on a heat sink)

**Write down:** each part's number, and whether it's there or not.

**What it means**
- **No power parts on the board:** the board gets its power through the 36-pin cable. You'll find that pin in Step 6.
- **Regulators present:** the cable may carry a higher voltage (9–15 V). Note which pin feeds the regulator.
- **7812 and 7912 together:** the board uses ±12 V.

✅ **Done when:** you know whether the board makes its own power.

---

## Step 5 — Set up the breakout (10 min)

1. Plug the screw-terminal breakout into the **cable end** that used to go to the PC.
2. Label it **Pin 1** with tape, using the numbers molded on the connector.
3. Set the DMM to **continuity** (beep).

✅ **Done when:** the breakout is on the cable and the DMM beeps when you touch its leads together.

---

## Step 6 — Map the pins (2–3 hours)

Work through the pins in this order. **Record every result in the pin log as you go.**

### 6a. Ground
1. Put one probe on the CMM frame (bare metal).
2. Touch each breakout terminal, 1 to 50.
3. **Beep = GND.** Mark it.

### 6b. Power (Vcc)
1. Find a line driver chip from Step 3 (26LS31/32).
2. Put one probe on its **pin 16**: that's Vcc.
3. Touch each breakout terminal. **Beep = Vcc pin.**
4. No beep? Try the regulator input pins from Step 4.

### 6c. Scale signals
For each read head connector (X, Y, Z):

1. Put one probe on a pin of the read head connector.
2. Touch each breakout terminal until it beeps.
3. Write down: **breakout pin ↔ read head pin.**
4. Repeat for each pin of that connector.

**Naming tip:** a differential signal comes in pairs, such as A+ and A−. Two cable pins that go to the same driver chip, on neighbouring legs, are probably a pair.

### 6d. Probe
1. Find the connector that goes to the MH20 / probe head.
2. Map its pins to the breakout the same way.

### 6e. Leftovers
- Any pin with no beep to anything gets a **`?`**.
- Don't guess. Leave it blank.

✅ **Done when:** every one of the 36 pins is marked GND, Vcc, a signal name, or `?`.

---

## Step 7 — Close up and send (15 min)

1. Put the cover back on.
2. Photograph the filled-in pin log.
3. **Send to Claude:**
   - [ ] Board photos
   - [ ] Chip list (Step 3)
   - [ ] Power notes (Step 4)
   - [ ] Pin log photo (Step 6)

Claude identifies the signals and commits the pin log to the repo.

---

## What happens next

| What you found | Next step |
|---|---|
| Line drivers or buffers that go to the read heads | **Keep the 36-pin cable.** Go to Phase 3 (power-up). |
| A regulator fed from the cable | Phase 3, at that **higher voltage**, not 5 V |
| Op-amps or interpolators | Compare interpolator cost vs the IMUSB100 |
| Microcontroller or custom chip | **Bypass the board** with custom cables, or buy the IMUSB100 |

---

## Quick reference card

```
UNPOWERED the whole time.  AIR ON before moving an axis.

1. Open up          → photos
2. Read chips       → 26LS3x = good, op-amp = analog, MCU = bad
3. Power parts?     → 7805/7812/LM317 = note it
4. Breakout on cable, DMM on beep
5. Map pins:  GND (frame) → Vcc (chip pin 16) → X/Y/Z → probe → ?
6. Send photos + log to Claude
```
