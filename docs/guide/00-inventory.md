# Step 0 — Inventory and documentation

**Status:** 🟨 in progress · **Time:** 1–2 h · **Cost:** $0

[← Guide index](README.md)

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
2. Photograph both ends of the 50-pin cable and any labels.
3. Identify the probe head: read the label for **MH20** vs **MH20i** (MH20i has 15° click positions). Record the probe (TP20?), stylus length and tip diameter, and the reference sphere size and serial.
4. Back up the recovered floppy files to two places and copy them to `data/calibration/00D030/`. Never edit originals.
5. Search the MCOSMOS 3 disc and manuals for: cable pinout, counter card model, air spec.
6. Call Mitutoyo America with the serial. Ask for: cable pinout, scale signal type and resolution, read-head supply voltage, air pressure spec, original MPE (E and P values).

## Record
- Nameplate data
- Probe head type (MH20 / MH20i), probe, stylus, sphere
- Mitutoyo answers (signal type, resolution, supply V, air spec, MPE)
- Where the backups live

## Pass criteria
- [ ] All photos taken and committed to `docs/guide/images/00-inventory/`
- [x] Calibration files backed up in 2 places
- [ ] Probe head type confirmed

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/00-inventory/` as `00-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| 2026-12-05 | Started Step 0. Floppy backup (70 files) copied from Google Drive (`CMM Files/QM-353 Floppy`) to the repo at `data/calibration/00D030/`, original dates kept, with SHA256 checksums. Backups now in 2 places: Drive and GitHub. All 3 copies of `CMMCOMP.DAT` are identical. |
