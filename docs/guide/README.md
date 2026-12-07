# QM-353 Retrofit — Step-by-Step Guide

A build guide for retrofitting a Mitutoyo QM-353 manual CMM with a DIY scale/probe interface and 2.5D software. Each step lists the goal, tools, safety notes, procedure, what to record, and pass criteria, then a **Results** section filled in as the work is actually done.

Status key: ⬜ not started · 🟨 in progress · ✅ done · ⛔ stopped at gate

| Step | Title | Time | Cost | Status |
|---|---|---|---|---|
| 0 | [Inventory and documentation](00-inventory.md) | 1–2 h | $0 | 🟨 |
| 1 | [Mechanical and air check](01-mechanical-air.md) | 2–3 h + 24 h soak | $30–80 (filter/regulator) | 🟨 |
| 2 | [Unpowered board inspection and pinout map](02-pinout.md) | 3–5 h | $25–40 (breakout) | 🟨 |
| 3 | [Controlled power-up](03-power-up.md) | 1 h | $60–100 (bench supply) | 🟨 |
| 4 | [Signal characterization](04-signals.md) | 2–4 h | $100–500 (scope) + $15 (logic analyzer) | ✅ |
| 5 | [Prototype counter and DRO](05-counter-dro.md) | 20–40 h | ~$100 | ⬜ |
| 6 | [Raw accuracy baseline](06-accuracy.md) | 6–10 h | $0 if gauges on hand | ⬜ |
| 7 | [2.5D measurement software](07-software.md) | ~115–225 h | $0 | ⬜ |

Start here: [Current state](../current-state.md) · Facts: [Hardware facts](../hardware-facts.md) · [Decisions](../decisions.md) · [OpenCMM review](../opencmm-review.md) · [Log](../log.md) · [Pinout log](../../hardware/pinout.md) · [Pin measurement plan](../pin-measurement-plan.md)

Historical: [Feasibility](../feasibility.md) · superseded: [Test plan](../test-plan.md) · [Phase 2 pin guide](../phase2-pin-guide.md) · [Wiring setup](../wiring-setup.md)

Current reference: [MH20 head](../mh20-head.md) · [Scale interface options](../scale-interface-options.md)
