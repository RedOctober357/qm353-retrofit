# Firmware

> **Updated 2026-12-05:** the plan is now a Raspberry Pi Pico 2 W running OpenCMM's firmware unchanged (see [../docs/current-state.md](../docs/current-state.md) and [Step 5](../docs/guide/05-counter-dro.md)). The Teensy 4.1 requirements below are kept as the fallback if Pico probe latching proves too slow.

Fallback: Teensy 4.1 scale counter and probe latch. Not started.

## Requirements

- 3 axes hardware quadrature decoding (i.MX RT1062 ENC modules), 32-bit or overflow-extended counts.
- RS-422 input via AM26C32 receivers (or TTL direct, per Phase 4).
- Supply scale/read-head power on the rail confirmed in Phase 3.
- Probe trigger latches all three counts simultaneously (hardware trigger/hold via XBAR, or sub-µs ISR).
- Probe debounce and re-arm only after reseat.
- Stream positions at ~1 kHz over USB serial; send latched points as events.
- Optional later: speak I++ DME so commercial software could run on this hardware.

## Acceptance (Phase 5 checks)

- Full-travel round trip to a hard stop ×10: drift 0–2 counts.
- Direction signs match HOSEI.DEF axis matrix.
- 10 touches on one spot: latched spread < ~1 µm.
- Fast hand traverse: no lost counts.
