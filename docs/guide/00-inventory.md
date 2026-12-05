---
tags: [cmm, step]
type: step
step: 0
status: in-progress
updated: 2026-12-05
---
# Step 0 — Inventory and documentation

**Status:** 🟨 in progress · **Time:** 1–2 h · **Cost:** $0

[Overview](../../README.md) · [Current State](../current-state.md) · [01 Mechanical and Air →](01-mechanical-air.md)

## Goal
Know exactly what you have before touching anything: model, serial, probe system, cable, software, and the calibration files.

## Tools and parts
- Camera/phone
- Notebook or this file
- Second backup location (USB + cloud)

## Safety
- Nothing is powered in this step.

## Procedure
1. Photograph the nameplate: model, serial (00D030), date, power and air ratings.
2. Photograph both ends of the 36-pin cable and any labels.
3. Identify the probe head: read the label for **MH20** vs **MH20i** (MH20i has 15° click positions). Record the probe (TP20?), stylus length and tip diameter, and the reference sphere size and serial.
4. Back up the recovered floppy files to two places and copy them to `data/calibration/00D030/`. Never edit originals.
5. Search the MCOSMOS 3 disc and manuals for: cable pinout, counter card model, air spec.
6. Call Mitutoyo America with the serial. Ask for: cable pinout, scale signal type and resolution, read-head supply voltage, air pressure spec, original MPE (E and P values).

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- OpenCMM describes each machine in a `.cmm` machine package (axis travel, counts per mm, axis signs, optional STEP meshes). While you're at the machine, note the travel limits of each axis and which direction is + so the QM-353 package can be written later.
- The Mitutoyo questions still matter: OpenCMM assumes 0.0005 mm/count; ask Mitutoyo to confirm this for the QM-353.

## Record
- Nameplate data
- Probe head type (MH20 / MH20i), probe, stylus, sphere
- Mitutoyo answers (signal type, resolution, supply V, air spec, MPE)
- Where the backups live

## Pass criteria
- [ ] All photos taken and committed to `docs/guide/images/00-inventory/`
- [x] Calibration files backed up in 2 places
- [x] Probe head type confirmed

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/00-inventory/` as `00-<description>.jpg` and link them here._

**Photos**

![00-nameplate.jpg](images/00-inventory/00-nameplate.jpg)
![00-cal-certificate.jpg](images/00-inventory/00-cal-certificate.jpg)
![00-mh20-probe-head.jpg](images/00-inventory/00-mh20-probe-head.jpg)
![00-cable-port.jpg](images/00-inventory/00-cable-port.jpg)
![00-sic1-board-left.jpg](images/00-inventory/00-sic1-board-left.jpg)
![00-sic1-board-right.jpg](images/00-inventory/00-sic1-board-right.jpg)
![00-cn7-z-scale.jpg](images/00-inventory/00-cn7-z-scale.jpg)
![00-cn1-x-cn4-y-scale.jpg](images/00-inventory/00-cn1-x-cn4-y-scale.jpg)
![00-cn10-tf.jpg](images/00-inventory/00-cn10-tf.jpg)
![00-cable-tags-cn7-cn1.jpg](images/00-inventory/00-cable-tags-cn7-cn1.jpg)
![00-cable-tags-cn4.jpg](images/00-inventory/00-cable-tags-cn4.jpg)
![00-cable-tag-cn10.jpg](images/00-inventory/00-cable-tag-cn10.jpg)
![00-cable-tag-cn100.jpg](images/00-inventory/00-cable-tag-cn100.jpg)
![00-cable-connector-36pin.jpg](images/00-inventory/00-cable-connector-36pin.jpg)
![00-z-read-head-srd.jpg](images/00-inventory/00-z-read-head-srd.jpg)

| Date | Notes |
|---|---|
| 2026-12-05 | **Z scale read head** (photo `00-z-read-head-srd`): label reads Mitutoyo **SRD HEAD**, "10/10", part no. **908926**, S/N A006074, made in Japan. "SRD" matches the board's PCB ID UD1SRDABS, so the board is built for this head. No public datasheet or pinout; spares sell for about $850 (tested, used) to $1,050 (new) at metrologyparts.com, and the same head is listed for the Mitutoyo BHN506 CMM. Matching "10/10" glass scales are sold separately. Signal type still unknown: see Scale Interface Options. X and Y heads not yet photographed. |
| 2026-12-05 | **Photos, round 1 (13 photos).** Nameplate: Mitutoyo code **198-314**, serial **BD000030**, made by Mitutoyo Sul Americana (Brazil), CE marked. Calibration sticker: Mitutoyo America, calibrated 10/07/04, certificate 339404 (customer number blurred in the saved photo). Probe head: **Renishaw MH20** (not MH20i), with a manual lock knob. The probe module is marked "Made in UK", model not readable yet. |
| 2026-12-05 | **Board details (checked against zoomed photos):** three Mitutoyo **MN181-11FP** ASICs, date code 9829 (likely 1998), one per axis. Each axis has A/B test points (TP4/TP5, TP10/TP11, TP16/TP17) plus more test points (TP2/8/14, TP6/12/18) and trim pots (e.g. VR5 X, VR13 Y, VR21 Z). A C339G chip is probably an LM339 comparator. Together this suggests the scales output analog sin/cos that this board squares up and interpolates; the 26C31 drivers then send digital quadrature to the PC. Labeled power test points: TP23 +12 V, TP22 +5 V, TP21 GND, TP20 +A5V, TP19 AGND. Settings to log before changing anything: DS1 10-position DIP switch, jumpers J11–J16, switches SW3/SW4. Per-axis status LEDs. CN3, CN6, CN9 and CN11 are unpopulated. **Debris that looks like wood shavings is in the cable tray under the board: check for a nest or chewed wires before Step 3 power-up.** Connector settled: 36-pin Honda PCS-E36LMD. |
| 2026-12-05 | **Scale interface board** (inside the machine; photos `00-sic1-board-left/right`): one board, silkscreen **SIC-1**, PCB ID **UD1SRDABS**. Scale connectors CN1 = X, CN4 = Y, CN7 = Z, CN10 = "TF" (probably the touch probe); cable tags match. CN100 tag on a cable to the chassis. Power: COSEL ZUS3 1205 DC-DC (12 V in → 5 V 600 mA out); test points TP22 +5 V, TP21 GND, TP23 +12 V. Three Mitutoyo MN181-11FP chips and many trim pots and A/B test points, so the board seems to condition the scale signals itself (to confirm in Step 2). PC cable connector: **Honda PCS-E36LMD, 36-pin** half-pitch (Ryan confirmed by close-up, after first thinking 50-pin SCSI). The port on the case (`00-cable-port`) is this connector. |
| 2026-12-05 | Started Step 0. Floppy backup (70 files) copied from Google Drive (`CMM Files/QM-353 Floppy`) to the repo at `data/calibration/00D030/`, original dates kept, with SHA256 checksums. Backups now in 2 places: Drive and GitHub. All 3 copies of `CMMCOMP.DAT` are identical. |
