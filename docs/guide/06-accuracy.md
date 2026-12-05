---
tags: [cmm, step]
type: step
step: 6
status: not-started
updated: 2026-12-05
---
# Step 6 — Raw accuracy baseline

**Status:** ⬜ not started · **Time:** 6–10 h · **Cost:** $0 if gauges on hand

[← 05 Counter and DRO](05-counter-dro.md) · [Overview](../../README.md) · [Current State](../current-state.md) · [07 Software →](07-software.md)

## Goal
Measure how accurate the machine is with the new interface, before and after the error map.

## Tools and parts
- Reference sphere
- Gauge blocks ~25–300 mm
- Ring gauge
- Thermometer

## Safety
- Soak gauges in the room before measuring; log temperatures.

## Procedure
1. Qualify the probe on the sphere at A0B0 (5+ points).
2. Measure the sphere ×10: record center and diameter spread.
3. Gauge blocks (ISO 10360-2 style): 3–5 lengths, 7 orientations, 3 repeats, bidirectional.
4. Ring gauge: center and two corners.
5. Compute E = measured − calibrated; plot vs length per orientation (`logs/accuracy-log.csv`).
6. Repeat 2–5 with the error map applied (decoded CMMCOMP.DAT or 21-parameter refit).

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- OpenCMM includes master-ball stylus qualification (effective radius) and least-squares fits, so use it for steps 1–2 here if it is running by then.
- OpenCMM has **no geometric error compensation**. Measure the raw baseline first; the `CMMCOMP.DAT` map or a 21-parameter refit would have to be added on top of OpenCMM.

## Record
- Sphere repeatability
- E vs length per orientation, raw and mapped
- Temperatures

## Pass criteria
- [ ] **Decision gate, accuracy half:** raw error within ~2× machine spec over ~150 mm (with or without the map) → build the 2.5D software (Step 7). Large error the map doesn't fix → buy CMM-Manager, or re-map with a step gauge / ball plate.

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/06-accuracy/` as `06-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
