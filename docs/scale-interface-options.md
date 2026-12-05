---
tags: [cmm, reference, research]
type: reference
status: current
date: 2026-12-05
updated: 2026-12-05
---
# Scale interface options (replace or keep the SIC-1 board?)

Question (2026-12-05): is there a modern board that can replace the SIC-1 / UD1SRDABS scale interface and wire straight to the existing X/Y/Z scales and probe?

**Short answer: no off-the-shelf drop-in exists. Keep the SIC-1, power it with 12 V, and read its RS-422 output with a small microcontroller board (~$60–120 in parts).** Replacing the SIC-1 means either characterizing Mitutoyo's proprietary read-head signals and buying a sin/cos interpolator per axis, or replacing the scales too (commercial retrofit, ~$5k–10k+).

## What the scales most likely output

Evidence from the Step 0 photos (board, not the scales themselves):

| Clue | What it suggests |
|---|---|
| One Mitutoyo **MN181-11FP** ASIC per axis (date code 9829) | Mitutoyo's own interpolation/counting chip. The scales are Mitutoyo-made, not Heidenhain or Renishaw. |
| Per-axis trim pots labeled **A** and **B** (e.g. VR5, VR13, VR21) and A/B test points (TP4/5, TP10/11, TP16/17) | Gain/offset trim on analog channels. Digital scales need no trim. |
| **C339G** (LM339-type) comparator | Squares up analog signals (sin/cos and/or reference mark). |
| Separate analog supply (TP20 +A5V, TP19 AGND) | Analog front end on the board. |
| **26C31** RS-422 drivers (U17–U19) at the PC connector | The board's *output* is digital differential (quadrature, or possibly a Mitutoyo serial format). |
| The plan expects ~0.5 µm per count (to confirm in Step 4) | Would fit, for example, a 20 µm-pitch grating × 40 interpolation. |

**Working hypothesis:** the read heads output **analog sin/cos (A/B), probably differential, plus a reference mark**, at a level that is *not guaranteed* to be standard Heidenhain 1 Vpp (Mitutoyo trims it on this board). The SIC-1 interpolates and outputs RS-422 quadrature. Confirm in Step 4 with a scope on TP4/TP5 (X A/B) while moving X slowly: sine waves = analog; square waves = the scales are already digital.

No public pinout or schematic for the SIC-1, the MN181 or this scale head was found (Mitutoyo, Renishaw and forum searches, 2026-12-05).

## The read heads: Mitutoyo SRD HEAD, part 908926

Z head label (photo `00-z-read-head-srd`, 2026-12-05): Mitutoyo **SRD HEAD**, "10/10", part no. **908926**, S/N A006074, made in Japan. X and Y are probably the same part (to check).

- "SRD" also appears in the board's PCB ID (UD1**SRD**ABS), so the SIC-1 is the matching interface for SRD heads.
- No datasheet, signal spec or pinout is public. Sellers list it only as a "10/10 SRD reader head/encoder" for Mitutoyo CMMs (also the BHN506), with matching "10/10" glass scales sold separately (27.5", 31.5", 43.25"). "10/10" is not explained anywhere found.
- Spares: about **$850 tested/used, $1,050 new** (metrologyparts.com, 2026-12-05; out of stock), and eBay listings from about $400. A useful fact: replacing a dead head is possible, but it costs more than the whole Pico interface.
- The head is a compact block with a short cable, so it likely holds just the LED and photodiodes, maybe a preamp. That still fits the analog sin/cos hypothesis; nothing found says otherwise.
- What would settle it: a scope on the CN7 pins (Step 4), or asking Mitutoyo or a used-parts dealer (metrologyparts.com sells tested heads, so they know how to test them) for the 908926 output signal and pinout.

**Update 2026-12-05:** Ryan found that Google's AI answer describes the 908926 as an analog sinusoidal (1 Vpp-style) quadrature head. Recorded as **likely analog 1 Vpp (unverified, per Google AI; no datasheet)**. It matches the board evidence. Confirm level and pitch with the Step 4 scope check before buying anything.

**First scope look 2026-12-05 (Step 4):** TP5 showed sine-like waves, ~1.58 Vpp on a ~2 V DC offset, but Ryan found the trace erratic: tapping the CMM made it jump. **Likely analog, not yet confirmed**, pending a steady-motion test (see Step 4 Results). Later the same night, TP5 at 5 ms/div during motion showed a smooth ~840 mVpp swing around ~2.5 V with no square edges: strong evidence of analog sin/cos. **Confirmed the same night:** moving X, TP5 showed a clean sine ~1.76 Vpp at 747 Hz centered near 2.5 V. The heads are analog sin/cos.

## If the heads are analog: three ways forward

The grating pitch decides how much interpolation is needed: to reach the original ~0.5 µm per count, a 20 µm pitch needs ×10 interpolation with 4× quadrature counting (×40 total edges per period); a 40 µm pitch needs ×20. Step 4 gives the counts per mm through the SIC-1, which pins this down.

| | A. Keep SIC-1 + Pico 2 | B. Heidenhain IBV (1 Vpp) / EXE (11 µA) box per axis + Pico 2 | C. iC-Haus interpolator board per axis + Pico 2 |
|---|---|---|---|
| What it is | Mitutoyo's own board does the interpolation; the Pico reads its RS-422 A/B through AM26C32s | Industrial interpolation box: sin/cos in, square-wave A/B out (IBV 101 = ×10, IBV 102 = up to ×100; EXE for current-output heads) | Interpolator chip (e.g. iC-NQC, iC-MNF, iC-TW28) on a small custom PCB, with automatic offset/gain/phase calibration |
| Parts cost (3 axes) | ~$60–120 total | ~$100–400 each used on eBay (new ~$1k+ each), plus cables and connectors: ~$400–1,300 | Chips ~$15–40 each, eval boards ~$100–300 each, or a custom PCB: ~$150–600 |
| Head power, signal level | Already right (factory-set, trimmed per axis) | Box powers the head at 5 V. Only works if the Mitutoyo level matches 1 Vpp (or 11 µA for EXE); the head needs a cable adapter from its 10-pin to the box's M23/D-sub | We design it: 5 V supply, input bias and gain to suit the head's real levels |
| Accuracy risk | Lowest: keeps Mitutoyo's trim and the original 0.5 µm resolution | Medium: box has no Mitutoyo-specific trim; level mismatch costs accuracy | Medium–high: auto-calibration helps, but layout and noise are on us |
| Time | Days | Days, once the pinout is mapped | Weeks (PCB design, bring-up) |
| OpenCMM fit | Same Pico pins, firmware and protocol; RS-422 receivers added | Same: boxes output RS-422/TTL A/B into the same Pico pins | Same: chip outputs A/B into the same Pico pins |
| Removes the SIC-1? | No | Yes | Yes |

**Recommendation (unchanged):** A first. It is the cheapest, keeps factory accuracy, and the firmware and software stay OpenCMM-compatible. B is the best fallback if the SIC-1 fails or must go: buy one used IBV box to test on one axis after Step 4 confirms 1 Vpp. C only makes sense as a deliberate project (for example a product, or to contribute an analog front end to OpenCMM). Whichever path, the Pico side stays the same, so starting with A loses nothing.

## The 10-pin scale connectors (CN1 X, CN4 Y, CN7 Z)

- White Molex-style 10-position headers. In the photo (`00-cn1-x-cn4-y-scale`) about **8 wires** are populated on X and Y (gray, black, green, yellow, blue, orange, red, brown on X), so 2 positions may be unused or shield.
- Likely functions (guess, not measured): +5 V, 0 V, A+, A−, B+, B−, Ref+, Ref− (and possibly shield / LED-drive or alarm on the remaining pins).
- To map it (Step 2, unpowered): beep each pin to the board's power test points (TP22 +5 V, TP20 +A5V, TP21/TP19 grounds) to find supply pins, then trace the rest to the A/B test points and the LM339 inputs. Then in Step 4 (powered) scope each remaining pin while moving the axis. Record in the Pinout Log.

## Options compared

| Option | How it connects | Works with these scales? | Rough cost | Effort / risk |
|---|---|---|---|---|
| **A. Keep SIC-1, read its RS-422 output** (recommended) | 12 V bench/DIN supply → SIC-1; 36-pin Honda breakout → AM26C32 receivers → Pico 2 or Teensy 4.1 | Yes: the SIC-1 already handles the scales. Board output is standard RS-422. | $60–120 (MCU $5–30, 2× AM26C32 ~$5, Honda PCS-E36 mating plug/breakout $20–40, 12 V supply $15–25) | Low. Only unknown: confirm the output is plain A/B quadrature (Step 4). |
| B. Replace SIC-1 with a generic sin/cos interpolator per axis (e.g. iC-Haus iC-NQC/iC-MNF eval boards, Heidenhain IBV/EXE, other 1 Vpp → TTL interpolators) | Scale 10-pin → interpolator → RS-422 → MCU | Only if the heads' signal level/phase are close to 1 Vpp and the supply/LED drive is known. Unverified. | ~$150–800 per axis (+ MCU) | High: reverse-engineer head pinout and drive, lose Mitutoyo's factory trim, re-verify accuracy. |
| C. Heidenhain EIB 741 / IK220-type PC interface | 1 Vpp inputs straight to Ethernet/PCI | Only if the heads are true 1 Vpp (unconfirmed). IK220 is legacy PCI. | ~$1.5k–3k+ (quote) | Same pinout/level risk as B, much more money. |
| D. US Digital QSB (one per axis) or other USB quadrature counters | Reads TTL or differential quadrature | Only behind the SIC-1 (digital A/B). Can't read analog sin/cos. | ~$100–150 per axis, 3 needed | Easy, but no hardware 3-axis probe latch (each axis is a separate USB device, so latch timing goes through the PC). |
| E. Renishaw manual CMM upgrade kit / UCC-lite style controller + CMM-Manager | Scale inputs are RS-422 digital (15-pin HD); "analogue … will require an external adapter" (Renishaw) | Not directly. Would read the SIC-1's RS-422 output, or need new scales. | ~$5k (CMM-Manager retrofit quote) to ~$7k (dealer quote incl. scale interface kit + install) | Turnkey software; still needs the SIC-1 or new scales. |
| F. Full commercial retrofit with new scales + controller | New Renishaw/Heidenhain scales and readheads | Replaces the Mitutoyo scales | $10k–25k+ | Overkill for a manual 450 × 500 × 300 mm machine. |

## Can a Pico read the scales directly and replace the SIC-1?

Possible, but how hard depends on one fact that Step 4 settles: what the read heads put out on CN1/CN4/CN7.

**Case 1: the heads output digital square-wave A/B (ruled out 2026-12-05: TP5 shows a clean sine while moving X).** Easy. Each axis needs a 5 V supply and either an RS-422 receiver (AM26C32, if differential) or a level shift (if single-ended 5 V TTL). A Pico 2 counts them in PIO exactly as OpenCMM does. The SIC-1 can go.

**Case 2: the heads output analog sin/cos (confirmed 2026-12-05).** A Pico alone is not enough:

- **Comparators only** (e.g. LM339/TLV3502 per channel, like the board's C339G) turn sin/cos into square A/B, but that gives just 4 counts per grating period. On a ~20 µm grating that is ~5 µm per count, 10× coarser than the ~0.5 µm the machine was built for. Not good enough for a CMM.
- **Interpolator IC per axis** (e.g. iC-Haus iC-NQC or iC-MNF; sin/cos in, A/B quadrature out, with built-in offset/gain/phase calibration): this is the real replacement for the MN181 chips. Roughly $20–40 per chip or ~$100–300 per eval board, plus a custom PCB. The Pico then counts the interpolated A/B in PIO. Needs the head's signal amplitude and DC offset to fall within the chip's input range.
- **ADC + software interpolation** (sample sin/cos, atan2, correct offset/gain/phase in software): cheapest parts, hardest firmware. Needs 6 analog inputs (Pico 2 RP2350A has 4; RP2350B boards or an external ADC needed) and careful analog design to hold 0.5 µm.
- In all three, you also have to **reproduce the head's power and any LED drive** the board supplies (the board has a separate +A5V analog rail, TP20), and replace the per-axis trim the factory set with VR5/VR13/VR21.

**LinuxCNC forum thread on analog scales** (Ryan's link, 2018: https://forum.linuxcnc.org/27-driver-boards/34989-analog-linear-encoders). What it adds:
- The standard fix there is a **Heidenhain interface box per axis**: **IBV** series for 1 Vpp voltage signals, **EXE** series for 11 µApp current signals. These output square-wave quadrature, often with built-in interpolation, and turn up used on eBay. Check which signal type the heads use (voltage or current) before buying. Current signals can be turned into voltage with a resistor.
- A LinuxCNC developer reported that **sampling sin/cos with an Arduino and interpolating in software "never worked particularly well"** and didn't recommend it. That is a warning for the ADC-in-a-Pico route above.
- The STMBL servo-drive board can read sin/cos; its LV (logic) half could be borrowed as a reference design.
- No mention of Mitutoyo scales, no resolution figures, and no Mesa card with a native sin/cos input. Replacing the scales with digital ones came up but wasn't decided.
- Takeaway for us: if the heads are analog and we remove the SIC-1, the realistic options are a used Heidenhain IBV/EXE box per axis (only if the Mitutoyo levels match) or a proper interpolator IC (iC-Haus). A home-made ADC interpolator on the Pico is the least likely to reach 0.5 µm.

**Probe:** easy either way. The TP20 on the MH20 is a normally closed switch; wire it to a Pico GPIO with a pull-up, latch all three counters in an interrupt (OpenCMM does this) or in hardware (Teensy 4.1).

**Comparison**

| | Keep SIC-1 + Pico | Pico direct, digital heads | Pico direct, analog heads |
|---|---|---|---|
| Parts | ~$60–120 | ~$40–80 | ~$150–600 + custom PCB |
| Resolution | Whatever the SIC-1 outputs (expect ~0.5 µm) | Native head resolution | Depends on interpolator; 0.5 µm needs ~40× interpolation |
| Risk | Low; factory trim kept | Low | High; must reverse-engineer head power, levels and pinout and redo the trim |
| Time | Days | Days | Weeks |

**How to find out before buying anything:** power the SIC-1 from a current-limited 12 V supply (Step 3), then scope the A/B test points (TP4/TP5 = X; TP10/11 and TP16/17 = Y/Z, to map) and the CN1/CN4/CN7 pins while moving X slowly (Step 4). Clean sine waves at the test points mean Case 2; square waves on the CN1 pins mean Case 1. Also measure the supply voltage and current on the CN1 power pins. This uses the SIC-1 as a test fixture, so keep it intact either way.

## Recommendation

1. **Keep the SIC-1.** It is the only thing that knows how to read these Mitutoyo heads, it is factory-trimmed, and its output (RS-422 via 26C31) is exactly what modern hardware wants.
2. Power it from a **current-limited 12 V supply** on the pins that carried +12 V from the old ISA card (find them in Step 2; COSEL ZUS3 1205 input, TP23 +12 V).
3. Build a small interface: 36-pin Honda breakout → **AM26C32** receivers (3.3 V-safe outputs) → **Raspberry Pi Pico 2** (PIO quadrature, as in OpenCMM) or **Teensy 4.1** (hardware quadrature + hardware probe latch). Either costs under ~$120 all-in.
4. **Probe:** the TP20 on the MH20 is a simple normally-closed switch. Either read the probe line from the SIC-1's output connector (if CN10 "TF" is passed through to the 36-pin cable) or wire the probe directly to the MCU and latch all three counters in hardware/IRQ.
5. Do **not** buy a replacement interface until Step 4 confirms the SIC-1 output format and what the heads output. If the heads turn out to be digital, dropping the SIC-1 for a Pico is easy and worth it. If they are analog, removing the SIC-1 means building an interpolator front end (option B); do that only if the SIC-1 fails or as a later project.
6. Keep option E (CMM-Manager / Renishaw kit) as the "buy" path from the decision gate: it would also sit behind the SIC-1.

## Sources

- Renishaw UCC scale inputs (RS-422 only; analogue scales need an external adapter): https://www.renishaw.com/cmmsupport/knowledgebase/en/scale-inputs--12107
- Retrofit cost ranges and scale signal types: https://industrialmonitordirect.com/blogs/knowledgebase/retrofitting-1980s-mitutoyo-cmms-dcc-conversion-and-hardware
- Manual CMM retrofit quotes (CMM-Manager + scale interface kit ~$7k): https://elsmar.com/elsmarqualityforum/threads/how-to-retrofit-an-old-manual-cmm.65825/
- Heidenhain EIB 700 / IK 220 (1 Vpp interfaces): https://heidenhain.com/products/signal-converters/computer-aided-measurement
- US Digital QSB (single-ended or differential quadrature, 6 MHz, one axis): https://www.usdigital.com/products/QSB
- LinuxCNC forum, analog linear encoders (Heidenhain EXE/IBV boxes; Arduino interpolation not recommended): https://forum.linuxcnc.org/27-driver-boards/34989-analog-linear-encoders
- Mitutoyo 908926 SRD head listings: https://www.metrologyparts.com/mitutoyo-10-10-cmm-srd-reader-head-encoder-new-90-day-warranty-908926/ and https://www.ebay.com/itm/225744283586
- OpenCMM (similar open-source retrofit, Pico 2 + Renishaw digital scales): https://github.com/jlsmachine/OpenCMM (see OpenCMM Review)

Costs are rough 2026 estimates or third-party quotes; get real quotes before buying.
