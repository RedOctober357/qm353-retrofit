# Recovered Calibration Files

Files recovered from the QM-353 maintenance floppy (serial 00D030), copied 2026-12-05 from the Google Drive backup (`CMM Files/QM-353 Floppy`, made 2026-09-09). They are in `00D030/`, laid out as on the floppy, with original file dates kept. `00D030/SHA256SUMS` lists checksums. **Do not edit these files**; work on copies elsewhere.

```
00D030/                 floppy root: CMMCOMP.DAT, DPROCUST.FIL, COMP2FD/HD.BAT, KENSAFD/HD.BAT
00D030/cdf/             cmmcomp.dat, QMM353.MDF, qmm353.ELE, HOSEI.def, cmmmod.c
00D030/00D030/          raw calibration records (TMP*.TMP) plus CMMCOMP.DAT, HOSEIE.DEF, QMM353.ELE/.MDF, PMEM.DEF, CMMMOD.C
```

All three copies of `CMMCOMP.DAT` are identical. The `.BAT` files are the Mitutoyo scripts that copied compensation and config files from the floppy to the PC hard disk.

| File | Contents |
|---|---|
| `CMMCOMP.DAT` | Volumetric error compensation table (header `MICOMP`). Most irreplaceable file. |
| `DPROCUST.FIL` | ISA counter card config: base 0x300, IRQ5, QMM-300 series |
| `HOSEI.def` / `HOSEIE.DEF` | Compensation manifest; 3×3 axis sign/rotation matrix; 0.25 mm probe tip parameter |
| `qmm353.ELE` | Probe head and ram geometry offsets; envelope ~450×500×300 mm |
| `QMM353.MDF` | Binary machine definition |
| `CMMMOD.C` | Serial `00D030`, type `QMM353` |
| `00D030/` | Raw calibration records (`TMP*.TMP`): straightness, positioning, squareness, angular, yaw/offset, probe qualification, volumetric verification |

The raw `TMP*.TMP` records are the input for refitting a 21-parameter error model if `CMMCOMP.DAT` can't be decoded.
