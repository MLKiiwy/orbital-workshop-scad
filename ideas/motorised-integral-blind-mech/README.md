# Motorised Integral Blind Mech

> A battery- and solar-powered motor unit that drives the **magnetic** pull-cord head of a
> ScreenLine / Uni-Blinds integral blind — through the glass, without opening the sealed unit.

- **Status:** `research`
- **Created:** 2026-11-29
- **Updated:** 2026-11-29
- **Process:** 3D print (FDM) + electronics
- **Promoted to:** —

## What

A replacement for the manual [Morley Glass "Pull Cord Top Mech" (SKU SL2240)](https://www.morleyglass.co.uk/product/pull-cord-top-mech/)
that does the same job with a motor instead of a cord.

The key fact (see [research-mechanism.md](research-mechanism.md)): **the pull-cord head is a
magnet.** It is stuck to the room-side face of the glass with high-resistance adhesive tape
and couples magnetically to the blind's drive inside the sealed double-glazed unit. The cord
loop simply turns the external magnet; the internal drive follows. Morley's own words:
"a patented magnetic device that is attached to the glass by means of high-resistance
adhesive tape… perfectly interfaced with the magnetic joint of the internal drive, which is
completely housed inside the head rail. This magnet principle does not compromise the unit
seal."

So motorising it means **turning a magnet on the outside of the glass**. Nothing is drilled,
nothing is unsealed, the glazing unit's warranty-relevant parts are untouched, and the
failure mode is benign: too much torque and the magnets just slip.

Deliverable: a 3D-printed housing that holds (a) the magnet carrier harvested from the spare
manual mech we already own, (b) a small geared motor, (c) a battery and charger, and (d) a
microcontroller, and that sticks to the glass in place of the manual head — plus firmware
exposing it as a normal cover/blind in Home Assistant.

Two power options, both on the table:

1. **Battery + solar** — Li-ion or LiFePO4 cell, a small PV panel on the glass (the window is
   right there), solar charge controller. No wires at all.
2. **Direct DC input** — USB-C or a 5–12 V barrel jack for windows where a cable is acceptable;
   the same board, charger bypassed.

## Why

- We already own a **spare manual pull-cord mech**, so the magnetic coupling half of the
  problem is free and reversible: if the project fails, the original head goes back on.
- Morley's own motorised options are expensive and intrusive for a retrofit:
  - **SL2190 external motor** (the official after-sales upgrade for manual pull-cord blinds):
    **£188.79 ex VAT** *per blind*, and it "need[s] hard wiring into the mains", plus a tappet
    contact per unit, a pre-wired control box and a remote.
  - **MB System** (brushless) is mains-powered and really meant to be specified with the units.
  - **SL20-22W-Smart** is the battery + solar system we want — but it is a *factory* option
    on new units, not a retrofit for blinds already installed.
- So there is a genuine gap: **a cheap, wire-free retrofit for integral blinds that were
  bought with manual pull cords.** Nothing DIY exists for it (see
  [research-mechanism.md](research-mechanism.md) § Prior art).
- And then: scheduling, sun-tracking, and closing the blinds when the room overheats.

## Concept

```
       room side                  │ glass │        sealed cavity
                                  │       │
  ┌──────────────────────────┐    │       │
  │ printed housing          │    │       │
  │  ┌────────────────────┐  │    │       │
  │  │ magnet carrier     │──┼────┼───────┼──► internal magnetic drive in the head rail
  │  │ (from spare SL2240)│  │    │       │     → raises / lowers / tilts the blind
  │  └────────▲───────────┘  │    │       │
  │   gear / belt            │    │       │
  │  ┌────────┴───────────┐  │    │       │
  │  │ geared motor       │  │    │       │
  │  └────────────────────┘  │    │       │
  │  MCU · driver · battery  │    │       │
  └──────────────────────────┘    │       │
          ▲ solar panel on the glass, or USB-C in
```

Design parameters to expose:

| Parameter | Why |
|-----------|-----|
| magnet carrier diameter / bore / depth | fit the harvested part, or a re-made one |
| motor model footprint (`n20`, `28byj48`, `micro_servo`) | swap drives without redrawing |
| gear ratio / pulley diameters | trade torque against travel time |
| battery type and cell size (`18650`, `lifepo4_18650`, `lipo_pouch`) | pick what we have |
| housing wall, adhesive-pad footprint | load on the glass tape |
| cable exit side, panel mount angle | left/right window, sun side |
| `clearance` | printed fits, per CLAUDE.md |

Target envelope: the manual head is **W 35 × H 75 × D 22 mm**. A motorised head will be
bigger, but it should stay inside the glazing bead area and look deliberate, not like a box
taped to a window.

## Standards and ecosystems

| Fact | Value | Source |
|------|-------|--------|
| Part we are replacing | Morley Glass "Pull Cord Top Mech", **SKU SL2240**, £31.50 ex VAT, W35 / H75 / D22 (mm), 5 colours, cord not included | *official* |
| Full manual kit | "external magnetic device SL2240 + cord loop SL1011 + cord tensioner SL1899", £45.08 ex VAT | *official* |
| Bottom part | "Pull Cord Bottom Tensioner", W33 / H65 / D17 (mm), £8.75 ex VAT | *official* |
| System family | ScreenLine **C System** (SL20-22C) manual control, inside Morley Glass **Uni-Blinds** sealed units | *official* |
| Coupling | patented magnet through the glass, taped on, "does not compromise the unit seal" | *official* |
| Official motor retrofit | **SL2190 external motor**, £188.79 ex VAT, mains hard-wired, + tappet contact + control box + remote | *official* |
| Official battery/solar | **SL20-22W-Smart**: rechargeable batteries + external solar panel, "no wires or electrical contacts are required" | *official* |
| Home automation hook | Morley mention a "SmartMotion interface" for the MB System | *official* |

Unknowns that only the spare part can answer: the magnet's pole arrangement, the torque
needed to drive the internal mechanism, the number of turns from fully closed to fully open,
and whether tilt and lift share one rotation (Venetian C-system heads usually tilt first,
then lift).

## Libraries

| Need | Library | Notes |
|------|---------|-------|
| Housing, bosses, snap lids, rounding | **BOSL2** | already in [`libs/`](../../libs/) |
| Gears / pulleys | **BOSL2** `gears.scad` | spur gears and belt profiles |
| Screw holes, threaded inserts | **BOSL2** `screws.scad` or **threads-scad** | M3 heat-set inserts likely |
| Motor / battery / connector mock-ups for fit checks | **NopSCADlib** | **GPL-3.0** — needs the user's explicit OK, and would make this project GPL (see [CLAUDE.md](../../CLAUDE.md)). Alternative: draw the two or three vitamins we need ourselves from datasheets. |

**Open repo question:** this project has firmware. This repo is OpenSCAD models only. Either
(a) keep the `.scad` here and put the firmware in a separate repo, linking both READMEs, or
(b) allow a `firmware/` subdirectory in a project and say so in CLAUDE.md. Decide before
promoting.

## Competition

- **Commercial:** Morley/ScreenLine themselves (MB System, W-Smart, SL2190) — expensive, and
  the wire-free one is not sold as a retrofit. No third-party retrofit motor for integral
  blinds found.
- **DIY:** plenty of guides for motorising *ordinary* corded or chain blinds (pull the cord
  with a stepper and a spool, or drive the chain) — e.g.
  [Everything Smart Home](https://everythingsmarthome.co.uk/diy-motorised-smart-blinds/).
  Useful detail from that build: the author wanted to turn the main shaft directly but the
  shaft was too stiff for the stepper, so the cord runs through a small pulley that turns the
  shaft more easily; the cord must not cross over itself on the spool.
- **Nothing DIY for between-glass / integral blinds.** The sealed cavity usually makes them
  look impossible — which is exactly why the magnetic head is the unlock. That is the novelty
  here and it is worth publishing.

Full notes and links: [research-mechanism.md](research-mechanism.md).

## Hardware (BOM sketch)

| Qty | Item | Notes |
|-----|------|-------|
| 1 | Spare manual Pull Cord Top Mech (SL2240) | **already owned** — harvest the magnet carrier |
| 1 | Geared DC motor (N20, ~100–300 rpm) **or** 28BYJ-48 stepper **or** modified micro servo | choose after measuring torque; steppers give position without an encoder |
| 1 | Motor driver (DRV8833 / TMC2209 / L9110S) | matched to the motor |
| 1 | ESP32-C3 or ESP32-C6 dev board | ESPHome → Home Assistant; C6 adds Thread/Matter |
| 1 | Li-ion 18650 or LiFePO4 cell + holder | LiFePO4 is the safer chemistry for a sunlit window |
| 1 | Charger / solar MPPT (TP4056 for USB, CN3791 or a LiFePO4-specific MPPT for PV) | |
| 1 | PV panel, ~5–6 V, 1–2 W | sticks to the glass beside the head |
| 1–2 | Position sensing: hall sensor + magnet, or current-sense stall detection | end stops without limit switches |
| 1 | USB-C breakout | direct-power variant and firmware flashing |
| n | M3 heat-set inserts, M3 screws | housing assembly |
| 1 | High-bond double-sided tape (VHB-class) | Morley sell "double-sided adhesive tapes" as spares (£1.85 / £0.78 ex VAT) — match their thickness |

## Open questions

- [ ] **Torque.** How much does the internal drive need? Measure on the spare: a lever arm and
      a spring gauge, or hang masses off the cord and record the mass at which the blind moves.
- [ ] **Travel.** How many magnet revolutions from fully closed to fully open? Is tilt separate
      from lift, and does the head have hard stops?
- [ ] **Slip.** At what torque do the magnets decouple, and does a slip event lose position?
      (If stall detection sees slip, it is a free safety limit — but also a homing problem.)
- [ ] **Adhesive.** Will the existing tape hold a heavier motorised head, and can it be
      re-stuck on the same glass without marks? Does the housing need to brace on the frame
      or glazing bead instead of hanging off the tape alone?
- [ ] **Heat.** South-facing glass behind a closed blind gets hot. What temperature does the
      housing actually see, and is PETG enough? Li-ion at 50 °C+ is a real concern → LiFePO4.
- [ ] **Energy budget.** Full travel × cycles/day vs panel output in a Dutch winter. Does the
      battery need to last the winter on one charge, with the panel only topping up?
- [ ] **How many windows?** One prototype, or a batch — that changes how much tooling and
      parameterisation is worth it.
- [ ] Repo question above: firmware here or in a sibling repo?
- [ ] Any interaction with the manual cord — keep it fitted as a fallback, or remove it?

## Next steps

1. **Take the spare mech apart.** Photograph and dimension the magnet carrier, the cord
   pulley, the bore and the housing footprint. Put the drawings in `refs/`.
2. Measure the torque and the travel on an actual installed blind, using the cord and a gauge.
3. Pick the motor from those two numbers (torque × safety factor, travel ÷ acceptable seconds).
4. Breadboard it: motor + driver + ESP32-C3 + bench supply, coupled to the magnet by hand on
   the glass, before designing any housing.
5. Then model the housing in OpenSCAD and promote to `projects/motorised-integral-blind/`.
6. Decide the firmware/repo split and, if needed, propose the CLAUDE.md change.

## Research notes

- [research-mechanism.md](research-mechanism.md) — how the ScreenLine C System pull-cord head
  works, Morley's part numbers and prices, their motorised options, and DIY prior art.
