# Rules for Claude in this repo

This repo documents the Mitutoyo QM-353 CMM retrofit. It is **public**: no personal, financial, health or employer information.

**Start every session with [docs/current-state.md](docs/current-state.md)**, then read only the step page or reference doc the task needs.

## Where things are edited
- **Source of truth:** Ryan's private vault (RedOctober357/claude-files, folder `QM-353 CMM Retrofit/`). Everything under `docs/` and `hardware/pinout.md` is generated from it by `_Tools/cmm_sync.py` in that repo (mapping is in the script's docstring). **Don't hand-edit those files here**: edit the vault note, run `python3 _Tools/cmm_sync.py <vault> <this repo> --write`, check it reports `in sync`, and push both repos.
- **Edited here only:** `data/`, `firmware/`, `software/`, `logs/`, `README.md`, this file, and `docs/guide/README.md` (except its status column, which the sync sets).

## Whenever a session works on the project (progress, measurement, decision or problem)
1. Pull both repos. Run the sync without `--write` first to catch Obsidian edits not yet mirrored.
2. In the vault: update the step note (`status:` frontmatter, ticked pass criteria, a dated **Results** row, photos under `images/NN-step/`), and fix the **Procedure** if it was wrong so the guide stays reproducible.
3. Update `Current State` (status table, next actions, open questions) and add an entry at the top of `Log`. Add to `Reference/Decisions` or `Reference/Hardware Facts` when something is decided or confirmed.
4. Raw data goes in `logs/` here.
5. Sync, then update the **Status** paragraph in `README.md` here. Commit and push both repos (`Guide: step 2 pinout results`).

## OpenCMM
Check every plan and decision against https://github.com/jlsmachine/OpenCMM: reuse its Pico 2 firmware, serial protocol and desktop app where sensible, and record deliberate differences in the vault's `Reference/OpenCMM Review` (→ `docs/opencmm-review.md`). Each step page has an "OpenCMM check" section. Don't copy OpenCMM code here without keeping its GPL-3.0 terms.
