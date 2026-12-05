---
tags: [cmm, step]
type: step
step: 5
status: not-started
updated: 2026-12-05
---
# Step 5 — Prototype counter and DRO

**Status:** ⬜ not started · **Time:** 20–40 h · **Cost:** ~$100

[← 04 Signals](04-signals.md) · [Overview](../../README.md) · [Current State](../current-state.md) · [06 Accuracy Baseline →](06-accuracy.md)

**Read first:** [Scale Interface Options](../scale-interface-options.md) (keep the SIC-1 or read the scales directly) and [OpenCMM Review](../opencmm-review.md) (Pico 2 firmware and software to reuse).

**Aligned with OpenCMM (Ryan, 2026-12-05):** use a Raspberry Pi Pico 2 and OpenCMM's firmware and NDJSON serial protocol, so OpenCMM's desktop app works unchanged. Deliberate differences: AM26C32 differential receivers on every axis and the probe (OpenCMM reads A+/B+ single-ended), a separate current-limited 12 V supply for the SIC-1 (OpenCMM powers its scales from USB), and reference-mark capture if the SIC-1 outputs it. A Teensy 4.1 stays as the fallback if Pico IRQ latching proves too slow.

## Goal
Get live XYZ counts and hardware-latched probe points into a PC.

## Tools and parts
- Raspberry Pi Pico 2 W (RP2350 with wireless), ~$7–8 (Teensy 4.1 as fallback)
- RS-422 receivers, 3.3 V type: **AM26LV32** (runs from the Pico's 3.3 V, outputs are 3.3 V, inputs take the SIC-1's 5 V RS-422) ×3 (12 channels: X/Y/Z A/B = 6, probe, reference marks), plus spares. Plain AM26C32 runs at 5 V and outputs 5 V, so don't feed it straight into the Pico.
- Honda PCS-E36 mating plug or breakout for the SIC-1 cable
- Current-limited 12 V supply for the SIC-1 (the bench supply works for now)
- Breadboard/perfboard, connectors
- Windows PC for OpenCMM (or Python for quick tests)

### Complete buy list (everything to finish the job, aligned with OpenCMM)
Updated 2026-12-05. Prices are approximate (US, before shipping). Things Ryan already has: FNIRSI 2C53T scope, Klein MM450 meter, SPS-3010 bench supply, the original PC cable and plug, a Windows PC.

**Must have**
| Qty | Part | Why | Approx. |
|---|---|---|---|
| 2 | [Raspberry Pi Pico 2 WH](https://www.raspberrypi.com/products/raspberry-pi-pico-2/) (Pico 2 W with headers) | The reader (OpenCMM's MCU) plus a spare. The W adds wireless for later | $8 each |
| 4 | [AM26LV32E](https://www.ti.com/product/AM26LV32E) quad RS-422 receiver, SOIC-16 (AM26LV32EIDR, [Digi-Key](https://www.digikey.com/en/products/result?keywords=AM26LV32EIDR)) | 3 for 12 channels, 1 spare | $2–4 each |
| 4 | SOIC-16 to DIP adapter boards (e.g. [Adafruit 1207](https://www.adafruit.com/product/1207), 3-pack) | Puts the receivers on a breadboard or perfboard | $3 per 3-pack |
| 1 | Resistor kit with 120 Ω and 10 kΩ (or 15× 120 Ω) | 120 Ω termination across each pair | $5–10 |
| 1 | Ceramic capacitor kit with 0.1 µF (or 10× 0.1 µF) | Decoupling at each chip | $5–10 |
| 1 | Half-size breadboard + jumper wires | First build and testing | $10–15 |
| 1 | Perfboard (e.g. [Adafruit Perma-Proto half size](https://www.adafruit.com/product/1609)) | Permanent build once it works | $5–10 |
| 1 | 22 AWG solid hookup wire kit + female header strips | Wiring and a socket for the Pico | $15 |
| 1 | 12 V → 5 V buck module, ≥1 A (e.g. [Pololu D24V10F5](https://www.pololu.com/product/2831) or an MP1584 board) + 1N5819 Schottky diode | Pico power from the same 12 V | $3–9 |
| 1 | 12 V supply, ≥1 A (2 A for margin), e.g. a 12 V 2 A wall adapter or Mean Well DIN supply | Replaces the bench supply for permanent use | $12–25 |
| 1 | 5.5 × 2.1 mm DC panel jack | 12 V into the enclosure | $3 |
| 1 | Panel-mount fuse holder + 1.5 A slow-blow fuses (5 × 20 mm) | Input protection; slow-blow because of the SIC-1's start-up surge | $5 |
| 1 | Panel-mount power switch (SPST, rated ≥3 A at 12 V DC) | Turns the SIC-1 and reader on together | $3–5 |
| 1 | Honda **PCS-E36FS** plug (solder cups; or PCS-E36FA with an IDC tool) + matching PCS-E36 hood | Short jumper from the SIC-1 to the enclosure | $15–35 |
| 1 | Panel-mount USB extension (micro-USB to the Pico, USB-B or USB-C on the panel) | USB through the enclosure wall | $5–10 |
| 1 | USB data cable, panel to PC (up to 5 m; active extension if longer) | Pico to PC/display | $5–10 |
| 1 | Small enclosure (e.g. Hammond 1591 series, ~120 × 80 mm) with mounting tabs | Mounted below the SIC-1 | $10–15 |

**Nice to have**
| Qty | Part | Why | Approx. |
|---|---|---|---|
| 1 | Needle-tip meter probes and micro-grabber clips | Safe probing of the 1.27 mm cable contacts (Step 2) | $10–20 |
| 1 | Probe input parts: 1 kΩ + 10 nF (RC filter) and a PC817 optocoupler | Only if the probe line turns out to be something other than a plain contact or a 26C31 pair. A plain TP20 contact goes straight to GP14 (as OpenCMM does) | $3 |
| 0–1 | *Alternative only:* RJ45 cabling parts (3 shielded RJ45 jacks, 3 RJ45 screw-terminal breakouts, 3 STP Cat6 cables) | Only if the enclosure can't sit next to the SIC-1 | $30–50 |
| 0–1 | Reference sphere (ceramic or steel, ~20–25 mm, on a stem) | **Only if the machine didn't come with one.** Needed for probe qualification (Step 6) | $100–400 |
| 0–1 | Teensy 4.1 | Fallback if Pico probe latching proves too slow | $32 |

**Total:** must-haves about **$125–195** (including the Honda plug, fuse, switch and panel USB). With needle tips and the probe parts, about $140–220. A reference sphere, if needed, adds $100–400.

**Original PC cable (2026-12-05):** the plug on the original cable is a **Honda PCS-E36FA** (IDC type, confirmed when Ryan opened it; not solder cups) on a shielded cable (braid clamped in the shell). Reuse it: map it with the Step 2 cable procedure, then cut the cable at the far end and wire those conductors to the receivers. Only the populated contacts carry signals.

![05-pc-cable-plug-pcs-e36fa.jpg](images/05-counter-dro/05-pc-cable-plug-pcs-e36fa.jpg)

### Receiver wiring (breadboard or perfboard, no PCB needed)
Three AM26LV32E chips turn the SIC-1's RS-422 pairs into 3.3 V logic for the Pico 2. Pinout and enable logic checked against the TI AM26LV32E datasheet (SOIC-16; use SOIC-to-DIP adapters on a breadboard).

**AM26LV32E pins:** 1 = 1B (−), 2 = 1A (+), 3 = 1Y (out), 4 = G (enable, active high), 5 = 2Y, 6 = 2A, 7 = 2B, 8 = GND, 9 = 3B, 10 = 3A, 11 = 3Y, 12 = G̅ (enable, active low), 13 = 4Y, 14 = 4A, 15 = 4B, 16 = VCC (3.0–3.6 V).

**Every chip:** VCC (16) → Pico 3V3 OUT (pin 36). GND (8) → Pico GND (pin 38). **G (4) → 3V3 and G̅ (12) → GND** (outputs always on). 0.1 µF from pin 16 to pin 8, right at the chip. Inputs accept ±7 V common mode, so the SIC-1's 5 V RS-422 goes straight in; an open input reads high (fail-safe).

**Every pair:** SIC-1 26C31 "Y" (+) wire → receiver A, "Z" (−) wire → receiver B, and a **120 Ω resistor across A and B** at the receiver. Output Y → Pico GPIO directly (push-pull 3.3 V, no pull-up needed).

**Ground:** connect SIC-1 GND (a GND pin found in Step 2, or TP21) to the Pico/receiver GND once. Cable shield to ground at one end only.

```
SIC-1 (12 V from bench supply)            Receiver board                         Pico 2
 36-pin Honda / original cable
  X A+ ──────────────┐                    U1 AM26LV32E
                     ├─[120Ω]─  1A(2) / 1B(1) ──► 1Y(3) ───────────────────────── GP2  (pin 4)
  X A− ──────────────┘
  X B± ──────────────[120Ω]─── 2A(6) / 2B(7) ──► 2Y(5) ───────────────────────── GP3  (pin 5)
  X ref± ────────────[120Ω]─── 3A(10)/ 3B(9) ──► 3Y(11) ──────────────────────── GP4  (pin 6)
  Probe± ────────────[120Ω]─── 4A(14)/ 4B(15)──► 4Y(13) ──────────────────────── GP14 (pin 19)
                               VCC(16) ── 3V3 OUT (pin 36) ── G(4)
                               GND(8)  ── GND (pin 38) ────── G̅(12)
  Y A±, Y B±, Y ref± ── U2 (same layout) ── GP6 (pin 9), GP7 (pin 10), GP8 (pin 11)
  Z A±, Z B±, Z ref± ── U3 (same layout) ── GP10 (pin 14), GP11 (pin 15), GP12 (pin 16)
  GND ───────────────────────────────────── common GND ─────────────────────── GND
```

**GPIO assignment** (A/B and probe match OpenCMM's firmware; reference marks are our addition)

| Signal | Receiver | Pico 2 GPIO (pin) | OpenCMM |
|---|---|---|---|
| X A / X B | U1 ch1 / ch2 | GP2 (4) / GP3 (5) | same |
| X ref | U1 ch3 | GP4 (6) | not used by OpenCMM |
| Probe | U1 ch4 (or direct, see below) | GP14 (19) | same |
| Y A / Y B | U2 ch1 / ch2 | GP6 (9) / GP7 (10) | same |
| Y ref | U2 ch3 | GP8 (11) | not used by OpenCMM |
| Z A / Z B | U3 ch1 / ch2 | GP10 (14) / GP11 (15) | same |
| Z ref | U3 ch3 | GP12 (16) | not used by OpenCMM |
| Spare | U2 ch4, U3 ch4 | — | — |

**Notes**
- Which cable pins are A/B/ref for each axis comes from the Step 2 mapping. If an axis counts backwards, swap that axis's A and B wires (or flip the axis sign in the machine package).
- **Probe:** if the probe reaches the cable through a 26C31 pair, use U1 ch4. If it turns out to be a plain contact (as OpenCMM expects: normally closed to GND), skip the receiver and wire it to GP14 with the Pico's internal pull-up.
- OpenCMM's PIO decoder expects B on the pin right after A (GP2→GP3 etc.), so keep each A/B pair on consecutive GPIOs.
- Keep the receiver board close to the Pico and the RS-422 pairs twisted.

### Enclosure and cabling (Ryan's design, 2026-12-05)
One small enclosure **mounted below the SIC-1**, with just a 12 V power input and a USB (or Wi-Fi) link out to the computer/display. Ryan chose this because the original Mitutoyo cable is too long to run into a box; the original cable stays intact on the shelf.

```
 12 V supply ──► [DC jack]──[fuse 1.5 A slow-blow]──[switch]──┬──────────────► 12 V to the SIC-1
                         Reader enclosure (below the SIC-1)    │                (via the E36 jumper, or a
                                                               │                 short lead to TP23/TP21)
                                                               └─► 12→5 V buck ─► Schottky ─► Pico VSYS
                                                                                         │
 SIC-1 PCS-E36LMD ◄── short jumper (~6–12 in, new PCS-E36 plug) ──► 3× AM26LV32E ──► Pico 2 W GPIO
                       A±/B±/ref± per axis, probe, GND, (+12 V, GND)                     │
                                                                          [panel USB] ◄──┘ ──► PC / display
                                                                          (or Wi-Fi later)
```

- **12 V to the SIC-1:** if the Step 2 map finds +12 V and GND pins on the E36 connector, feed them through the jumper (use at least two wires each for +12 V and GND). If not, run a separate short power lead to the SIC-1's 12 V input (TP23/TP21 for now).
- **Fuse:** 1.5 A **slow-blow** (time-delay) at the input. Step 3 showed a start-up surge that held a 0.1–0.3 A limit, so a 1 A fast fuse could blow at switch-on. Running draw is ~0.24 A for the SIC-1 plus ~0.05 A for the Pico side.
- **Switch** after the fuse, so one switch powers the SIC-1 and the reader together.
- **Jumper:** new Honda plug, only the needed wires, twisted pairs (e.g. pairs from scrap Cat5/6). The **PCS-E36FS** (solder cups) is the easiest to wire by hand; the **PCS-E36FA** (IDC, like the original) needs an IDC press tool. Either needs its matching Honda PCS-E36 hood. Honda distributors: Electro Sonic, Online Components, Master Electronics.
- **USB:** a panel-mount USB extension from the Pico to the enclosure wall; one cable (up to 5 m, or an active extension) to the PC. Wi-Fi later with the Pico 2 W.

### Alternative cabling: Honda plug → RJ45 → Pico
Alternative only, if the enclosure can't sit next to the SIC-1 (Ryan asked about RJ45 on 2026-12-05, then chose the enclosure design above). It works well electrically: Cat6 is twisted pairs, which is what RS-422 wants. **One shielded Cat6 (STP) cable per axis.**

- **Honda end:** a small adapter box with 3 shielded RJ45 jacks, wired to the original PCS-E36FA plug (or to the cut original cable) using the Step 2 map.
- **Pico end:** 3 RJ45 screw-terminal breakout boards on the receiver board. The 120 Ω terminations stay at the receiver end.
- **Shield:** connect it to GND at the Pico end only. Leave it unconnected at the Honda box.
- **Label the jacks** ("CMM X / Y / Z, not Ethernet") so nobody plugs network gear into them.
- **12 V for the SIC-1 stays separate** (bench supply on TP23/TP21, or the cable's +12 V pin once Step 2 finds it). Don't send 12 V over these cables.

**Pin table per axis cable (T568B colors; + on the striped wire)**

| RJ45 pin | T568B color | Pair | Signal |
|---|---|---|---|
| 1 | white/orange | orange | A+ |
| 2 | orange | orange | A− |
| 3 | white/green | green | B+ |
| 6 | green | green | B− |
| 5 | white/blue | blue | Ref+ |
| 4 | blue | blue | Ref− |
| 7 | white/brown | brown | GND (X cable: **probe** instead, if the probe is a single-ended contact) |
| 8 | brown | brown | GND |

The three cables carry X, Y and Z. If the probe turns out to be a 26C31 differential pair (Step 2, part C), give it a 4th cable (A± pair) instead of pin 7. Use straight-through T568B patch cables, so pin 1 at one end is pin 1 at the other.

### Power from one supply
Set the buck converter to 5.0 V *before* connecting it. Buck 5 V → Schottky diode (anode) → diode cathode → Pico **VSYS (pin 39)**; buck GND → Pico GND. The diode lets USB and the buck be connected at the same time without back-feeding each other. Buck input comes from the same 12 V that feeds the SIC-1 (TP23/TP21 for now).

### Future: wireless (Pico 2 W)
Recommended 2026-12-05 after Ryan asked about the Pico 2 W: buy the W instead of the Pico 2 so wireless stays an option (confirm when ordering). Plan: get everything working over USB first with OpenCMM's firmware unchanged, then add wireless.
- The W's radio uses internal pins (GP23, GP24, GP25, GP29), none of which are in our pin map, so the wiring above doesn't change. OpenCMM's firmware doesn't use the onboard LED, so nothing in it collides with the radio.
- OpenCMM Studio only talks to a serial (COM) port (checked 2026-12-05: `PicoSerialController` uses QSerialPort, no network code). Two ways to go wireless: (1) the Pico serves the same NDJSON stream over TCP on Wi-Fi and a virtual COM port bridge on the PC (e.g. com0com + hub4com, or a commercial "serial over TCP" driver) makes it look like a COM port; or (2) add a TCP option to OpenCMM's app and offer it upstream.
- Accuracy isn't affected: the probe hit latches the X/Y/Z counts on the Pico itself, and only the result is sent. Wireless only adds delay to the live DRO display.

## Safety
- Supply scale power from the rail confirmed in Step 3, with current limit.
- Latch in hardware/MCU, never on the PC: 100 µs USB jitter ≈ 1 µm at 10 mm/s.

## Procedure
1. Wire A/B per axis from the SIC-1 output through the AM26C32 receivers to the Pico 2 pins OpenCMM uses: X GP2/GP3, Y GP6/GP7, Z GP10/GP11, probe GP14. Keep A before B (pin A = PIO in_base).
2. Probe: TP20 normally-closed contact (or the SIC-1's probe output) through a receiver or pull-up to GP14; all three counts latch in the hard IRQ.
3. Firmware: start from OpenCMM's `firmware/pico2/main.py` (GPL-3.0; keep its notice if copied into `firmware/`). Keep its NDJSON `dro`/`hit` messages and `PING`/`ZERO` commands. Add reference-mark handling if available.
4. PC: run the OpenCMM desktop app with a QM-353 machine package (0.0005 mm/count to confirm in Step 4, travel ~450 × 500 × 300 mm, axis signs from HOSEI.DEF) and use its DRO and hit log.
5. Run the acceptance checks below and log them in `logs/`.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- OpenCMM's firmware (Pico 2, MicroPython, one PIO quadrature decoder per axis, probe IRQ latch) does what this step describes. Its NDJSON serial protocol (`dro`/`hit` messages, `PING`/`ZERO`) is what its desktop app expects.
- The plan above starts from OpenCMM's firmware. If we fall back to a Teensy, keep the same protocol so OpenCMM's software works unchanged.
- Add what OpenCMM lacks: AM26C32 differential receivers, a separate 12 V supply for the SIC-1, and Z/reference handling if Step 4 finds it.

## Record
- Wiring diagram (photo + `hardware/`)
- Firmware version/commit
- Acceptance results

## Pass criteria
- [ ] Full-travel round trip to a hard stop ×10: drift 0–2 counts
- [ ] Axis direction signs match HOSEI.DEF axis matrix
- [ ] 10 touches on one spot: latched spread < ~1 µm
- [ ] Fast hand traverse: no lost counts

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/05-counter-dro/` as `05-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
