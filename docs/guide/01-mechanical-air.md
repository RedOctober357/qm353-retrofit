---
tags: [cmm, step]
type: step
step: 1
status: in-progress
updated: 2026-12-05
---
# Step 1 — Mechanical and air check

**Status:** 🟨 in progress · **Time:** 2–3 h + 24 h soak · **Cost:** $30–80 (filter/regulator)

[← 00 Inventory](00-inventory.md) · [Overview](../../README.md) · [Current State](../current-state.md) · [02 Pinout Map →](02-pinout.md)

## Goal
Confirm the machine moves freely on clean air and the probe system works mechanically.

## Tools and parts
- Air filter/regulator with gauge
- Lint-free wipes, isopropyl alcohol
- Thermometer

## Safety
- **Never move an axis without air on** — dragging air bearings on granite damages both.
- Use clean, dry, filtered air only.

## Procedure
1. Clean the granite and ways; inspect for chips, scratches or damage.
2. Connect filtered, dry air at the rated pressure (from the nameplate or Mitutoyo).
3. With air on, move each axis through full travel by hand. Note any sticking or noise.
4. Check clamps and fine-feed knobs on each axis.
5. Inspect the scales and read heads for contamination or loose mounting (look, don't wipe the scale glass unless you know the procedure).
6. Check the MH20/MH20i locks (MH20i: positive click at each index).
7. Check TP20 module seating, stylus tightness, and that it re-seats after a deflection.
8. Leave the machine powered off, air on (if recommended) or off, in the room for 24 h. Log room temperature morning and evening.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- Nothing in OpenCMM changes this step: it assumes a mechanically sound machine. A smooth full-travel move is also what its DRO will need.

## Record
- Air pressure used
- Any axis that sticks or binds
- Probe reseat behavior
- Room temperature range over 24 h

## Pass criteria
- [ ] All 3 axes move full travel smoothly on air
- [ ] Probe triggers and reseats
- [ ] Temperature stable within ~1–2 °C

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/01-mechanical-air/` as `01-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| 2026-12-05 | Air connected; Ryan reports all three axes move on air. Pressure, filtering, full-travel smoothness, probe reseat and the 24 h temperature soak not yet recorded. |
