---
tags: [cmm, step]
type: step
step: 7
status: not-started
updated: 2026-12-05
---
# Step 7 — 2.5D measurement software

**Status:** ⬜ not started · **Time:** ~115–225 h · **Cost:** $0

[← 06 Accuracy Baseline](06-accuracy.md) · [Overview](../../README.md) · [Current State](../current-state.md)

**Plan (Ryan, 2026-12-05): build on OpenCMM rather than writing software from scratch.** See [OpenCMM Review](../opencmm-review.md). OpenCMM already has sphere qualification, point/line/plane/circle/cylinder/slot fits, 3-2-1 and best-fit alignment, GD&T, DMIS 5.3 and PDF/CSV/QIF reports. This step becomes: configure, validate, and add what's missing for the QM-353 (error map from `CMMCOMP.DAT`, MH20 tip library, reference-mark homing), ideally contributed upstream. The time estimate below was for writing it all ourselves and should drop a lot.

## Goal
Usable shop software: align, measure features, report pass/fail.

## Tools and parts
- PC / touchscreen
- Foot switch
- NIST/PTB reference datasets for fit validation

## Safety
- Store raw 3D ball-center points; fit in 3D internally; expose only 2.5D functions in v1.

## Procedure
0. Install OpenCMM, create the QM-353 machine package, connect to the Step 5 Pico. Check each item below against what OpenCMM already does; only build what's missing.
1. Tip calibration + MH20 tip library (start at A0B0).
2. Single-point touch with tip compensation.
3. Fits: point, line, plane, circle (least squares).
4. Alignments: plane, skew (line or two circles), origin.
5. Constructions: distance, angle, intersection, bolt circle, polar.
6. Nominal/tolerance, pass/fail, CSV/PDF report.
7. Error map applied in software.
8. Touchscreen UI + foot switch.
9. Validate fits (ISO 10360-6 style) and the machine (gauge blocks, ring, sphere).

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- Per the plan above, OpenCMM comes first. It already covers most of this step (fits, alignments, sphere qualification, pass/fail reports, DMIS, CAD import) and goes further. The remaining work becomes: a QM-353 machine package, MH20 tip-angle handling, error compensation, and testing. Contribute those upstream where possible.
- License: OpenCMM is GPL-3.0. Link to it or contribute upstream instead of copying its code into the public repo.

## Record
- Version, validation results

## Pass criteria
- [ ] Fits match reference datasets
- [ ] Gauge-block results within target
- [ ] First real Strato part inspected with a report

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/07-software/` as `07-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
