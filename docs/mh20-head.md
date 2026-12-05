---
tags: [cmm, reference]
type: reference
status: current
updated: 2026-12-05
---
# MH20 Head – Software Requirements

Nothing to program on the MH20 itself: it's purely manual (no motors, encoders or electronics) and passes the TP20 trigger through. The software tracks which orientation is in use and applies the right tip offset.

## MH20 or MH20i — check the label

| | MH20i | MH20 |
|---|---|---|
| Positioning | 168 repeatable positions (15° steps; A 0–90°, B ±180°) | Infinitely variable, friction lock |
| Repeatability | ~1–1.5 µm (verify on spec sheet) | Not repeatable |
| Software impact | Qualify each A/B once, store in library | Re-qualify every move |

## Software needs

1. **Tip library:** XYZ offset + effective tip diameter per A/B orientation and stylus.
2. **Qualification:** all orientations on the same reference sphere without moving it → common frame.
3. **Active-tip selection:** operator picks A/B from a list (no angle sensing). Store orientation with each point.
4. **Sanity check (optional):** after an orientation change, touch the sphere or a datum; flag > ~5 µm deviation.

## Effort

~10–20 h. Start with A0B0 only for 2.5D work.
