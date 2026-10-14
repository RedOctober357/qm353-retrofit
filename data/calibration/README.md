# Recovered Calibration Files

Copy the files recovered from the QM-353 maintenance floppy here. Keep the originals unmodified; work on copies.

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
