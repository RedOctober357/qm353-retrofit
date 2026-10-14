# Measurement Software

Planned 2.5D measurement software. Not started — waits on the decision gate.

## Scope (v1)

- Live DRO (mm), latched probe points with orientation tag.
- Probe qualification on reference sphere; tip library per MH20 A/B orientation.
- Fits: point, line, plane, circle (least squares; minimum-zone for form later).
- Alignments: plane, skew (line or two circles), origin.
- Constructions: distance, angle, intersection, bolt circle, polar coordinates.
- Nominal/tolerance entry, pass/fail, CSV/PDF report.
- Error map: apply volumetric compensation (decoded CMMCOMP.DAT or 21-parameter refit).
- Touchscreen UI + foot switch.

## Design rules

- Store raw 3D ball-center points; fit in 3D internally; expose 2.5D functions only in v1.
- Validate fits against NIST/PTB reference datasets (ISO 10360-6 style).
- Validate machine with gauge blocks, ring, and sphere (ISO 10360-2 style).
