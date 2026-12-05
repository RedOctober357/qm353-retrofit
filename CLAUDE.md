# Rules for Claude in this repo

This repo documents the Mitutoyo QM-353 CMM retrofit **as a step-by-step guide** in `docs/guide/`. The repo is **public**: no personal, financial, health or employer information.

Source of truth: Ryan's private vault (RedOctober357/claude-files, folder `QM-353 CMM Retrofit/`). `docs/guide/` and the reference docs here are generated from it by `_Tools/cmm_sync.py` in that repo. Don't hand-edit `docs/guide/` here — edit the vault notes, then run the sync with `--write` and push both repos. Firmware, software and logs live only here.

Whenever a session works on this project (any progress, measurement, decision or problem):
1. Pull first.
2. Update the matching step file in `docs/guide/`: set its **Status**, tick pass criteria that were met, and add a dated row to **Results** (what was done, values measured, problems and fixes). Link any photos saved to `docs/guide/images/`.
3. Update the status column in `docs/guide/README.md` and the **Status** section of the top-level `README.md`.
4. Put raw data in `logs/` and pin data in `hardware/pinout.md`.
5. If the procedure turned out to be wrong or incomplete, fix the **Procedure** text so the guide stays reproducible for someone else.
6. Commit and push with a message like `Guide: step 2 pinout results`.
7. Then update Ryan's private vault (repo RedOctober357/claude-files, folder `QM-353 CMM Retrofit/`): mirror the same change into the matching note in `Steps/` (and `Reference/` if docs changed), then update the overview note's status line, progress table and log. Commit and push there too.

Also check every plan and decision against the open-source OpenCMM retrofit (https://github.com/jlsmachine/OpenCMM): reuse its Pico 2 firmware, serial protocol and desktop app where sensible, and record deliberate differences in `docs/opencmm-review.md` (via the vault note). Each step page has an "OpenCMM check" section. Don't copy OpenCMM code here without keeping its GPL-3.0 terms.
