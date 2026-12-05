---
tags: [cmm, reference, hardware]
type: reference
status: current
updated: 2026-12-05
---
# Hardware Facts

Verified facts about the machine, the scale board and the new reader, in one place. Each row says how it was confirmed. Procedures live in the step pages; decisions in [Decisions](decisions.md).

## Machine
| Item | Value | Source |
|---|---|---|
| Model | Mitutoyo QM-353, manual, air bearing | Nameplate |
| Serial | BD000030 (nameplate and cal sticker); the MCOSMOS files use 00D030 | Step 0 photos |
| Code No. | 198-314 (Mitutoyo Sul Americana, Brazil) | Nameplate |
| Last Mitutoyo calibration | 10/07/04, certificate 339404 | Cal certificate photo |
| Envelope | ~450 × 500 × 300 mm | `qmm353.ELE` |
| Original software | MCOSMOS 3 | Floppy / disc |
| Original PC interface | ISA counter card, QMM-300 series (0x300 / IRQ5) | `DPROCUST.FIL` |
| Probe head | Renishaw **MH20** (not MH20i): friction lock, re-qualify after every move | Ryan, Step 0 |
| Probe | TP20 (to confirm) | — |
| Reference sphere | Unknown (check whether the machine came with one) | — |
| Calibration files | `data/calibration/00D030/` in the repo (70 files + SHA256SUMS). `CMMCOMP.DAT` (error map) is the most irreplaceable file | Floppy backup |

## Scale heads and scale board
| Item | Value | Source |
|---|---|---|
| Read heads | Mitutoyo SRD HEAD "10/10", part 908926 (Z confirmed; X/Y assumed same) | Step 0 photo |
| Head output | **Analog sin/cos.** TP5 (X): ~1.76 Vpp sine at 747 Hz around 2.5 V while moving | Step 4 scope |
| Scale board | **SIC-1**, PCB UD1SRDABS. Interpolates the analog heads (MN181 ASICs) | Step 0 photos |
| Board connectors | CN1 = X scale, CN4 = Y scale, CN7 = Z scale, CN10 = TF (probe), CN100 = cable to chassis, CN2 = PC cable | Step 0 photos, cable tags |
| PC cable connector (board) | Honda **PCS-E36LMD**, 36-pin half-pitch | Ryan, close-up photo |
| PC cable plug | Honda **PCS-E36FA**, IDC type, shielded cable | Ryan opened it (Step 2 photo) |
| Line drivers at CN2 | U17, U18, U19 = TI **26C31** RS-422. Outputs + = pins 2/6/10/14, − = pins 3/5/11/13; Vcc pin 16, GND pin 8 | Step 2 photo |
| DC-DC | COSEL ZUS3 1205 (12 V in → 5 V out) | Step 0 photos |

### Test points
| TP | Signal | Measured |
|---|---|---|
| TP23 | +12 V in | Supply + goes here |
| TP21 | GND | Supply − goes here |
| TP22 | +5 V | 5 V |
| TP20 | +A5V | Not read yet |
| TP5 | X analog (one phase) | ~1.76 Vpp sine around 2.5 V |
| TP4 | X analog (other phase, presumed) | Not checked (optional) |
| TP10/11, TP16/17 | Y and Z analog (presumed) | Not checked (optional) |

### Power-up
| Item | Value |
|---|---|
| Supply | 12.00 V from the bench supply on TP23/TP21 |
| Current limit | **1.0 A** (start-up surge holds a 0.1–0.3 A limit in CC) |
| Running current | 0.238 A |
| Indicators | Green LED per axis lights |

## New reader (Step 5 plan)
| Item | Value |
|---|---|
| MCU | Raspberry Pi Pico 2 W (RP2350), OpenCMM firmware (MicroPython, PIO 4× quadrature, probe IRQ latch, NDJSON over USB at 115200) |
| Receivers | 3× TI AM26LV32E (3.3 V). Pins: 1 = 1B, 2 = 1A, 3 = 1Y, 4 = G (high = on), 5 = 2Y, 6 = 2A, 7 = 2B, 8 = GND, 9 = 3B, 10 = 3A, 11 = 3Y, 12 = G̅ (low = on), 13 = 4Y, 14 = 4A, 15 = 4B, 16 = VCC. ±7 V common mode, fail-safe high |
| Termination | 120 Ω across each A/B input pair; 0.1 µF per chip |
| Pico pins | X A/B GP2/GP3, Y A/B GP6/GP7, Z A/B GP10/GP11, probe GP14 (same as OpenCMM); X/Y/Z ref GP4/GP8/GP12 (our addition) |
| Enclosure | Mounted below the SIC-1 (Ryan's design): 12 V in (1.5 A slow-blow fuse, switch), short E36 jumper to the SIC-1, USB/Wi-Fi out |
| Power | One 12 V supply feeds the SIC-1 (through the E36 jumper or a short lead) and a 12→5 V buck into Pico VSYS through a Schottky diode |
| Counts | Expected ~0.5 µm/count (0.0005 mm, same as OpenCMM's scales); to measure in Step 5 |

## Tools on hand
| Tool | Use |
|---|---|
| FNIRSI 2C53T handheld scope (one probe in use) | Signals (Step 4), cable mapping (Step 2) |
| Klein MM450 multimeter | Continuity, DC volts |
| SPS-3010 bench supply (0–30 V, 0–10 A) | Powers the SIC-1 at 12 V, 1.0 A limit |
