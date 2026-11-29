# Research — ScreenLine / Uni-Blinds pull-cord head, and how to motorise it

Date: 2026-11-29. Sources are Morley Glass's own site unless marked otherwise. Prices are
**ex VAT** as listed; they will drift.

## 1. The part we have a spare of

From <https://www.morleyglass.co.uk/product/pull-cord-top-mech/>:

| Field | Value |
|-------|-------|
| Name | **Pull Cord Top Mech** |
| SKU | **SL2240** |
| Price | £31.50 ex VAT |
| Dimensions | "W35 / H75 / D22" (units not stated on the page; mm is the only plausible reading) |
| Colours | Black, Cream, Light Grey, Transparent, White |
| Note | "Cord isn't included" — cord loops sold separately |
| Category | **C System – Manual Control** |

Related spares on the same listing:

- **Full Cord And Mech For Pull Cord Operation** — £45.08 ex VAT — *"Kit consisting of
  external magnetic device SL2240, cord loop SL1011 and cord tensioner SL1899, available in
  5 colours."* → This is the sentence that identifies SL2240 as **the external magnetic
  device**.
- **Pull Cord Bottom Tensioner** — W33 / H65 / D17 — £8.75 ex VAT.
- Double-sided adhesive tapes — £1.85 and £0.78 ex VAT.

The product page itself carries **no description of the mechanism** and no installation or
compatibility notes beyond "cord isn't included".

## 2. How it works

From <https://www.morleyglass.co.uk/control-system/>, describing the manual **C System
(SL20-22C)**:

> "a patented magnetic device that is attached to the glass by means of high-resistance
> adhesive tape"
>
> the magnet "is perfectly interfaced with the magnetic joint of the internal drive, which is
> completely housed inside the head rail"
>
> the cord "is kept under tension by means of a special cord tensioner applied to the glass"
>
> "This magnet principle does not compromise the unit seal."

Morley's Uni-Blinds are "sealed units with ScreenLine integral blinds inside". The C System is
offered with Venetian or pleated blinds.

**Mechanical reading of this:**

1. The blind and its entire drive live inside the sealed cavity, in the head rail.
2. The drive ends in a magnetic rotor at one end of the head rail, against the inner pane.
3. On the room side of that pane sits SL2240, a magnetic rotor in a plastic housing, taped to
   the glass and aligned with the internal one. The two couple through the glass.
4. A continuous cord loop runs over the pulley in SL2240 and down to the bottom tensioner,
   which keeps it taut. Pulling one side of the loop rotates SL2240's rotor; the internal
   rotor follows; the blind tilts and lifts.

Consequences that make this project attractive:

- **Motorising = rotating a magnet in free air on the room side.** No penetration of the
  sealed unit, no contact with the blind, nothing voided.
- **The coupling is a torque limiter.** Over-torque makes the magnets slip rather than
  breaking slats or tearing tape. Benign failure, and a usable overload signal.
- **It is fully reversible.** Pop the housing off, re-stick the original SL2240 and cord.
- The travel is bounded by the blind's own hard stops, so a stall-detecting driver can home
  itself without limit switches — *if* magnet slip can be told apart from a real end stop.

**Not stated anywhere on the pages read** (so: measure the spare):

- Pulley / rotor diameter, magnet count and pole orientation.
- Torque required at the rotor.
- Revolutions from fully closed to fully open, and whether tilt and lift are one continuous
  rotation or separate phases.
- Whether SL2240's rotor is compatible with the SL2190 external motor (the motor listing only
  says it upgrades "the manual pull cord blinds").

## 3. Morley's own motorised options

From the control-system page and the
[C System spares category](https://www.morleyglass.co.uk/product-category/screenline-blind-spares-c-system/):

| Option | What it is | Power | Price |
|--------|------------|-------|-------|
| **MB System** ("Motorised Brushless", /mb-system) | "quiet brushless motor raises, lowers and tilts the integral Venetian blinds"; wall switch or remote; "simultaneous and synchronised operation of up to 12 blinds"; "can also be incorporated into home automation systems" via a "SmartMotion interface"; sold with a "unique control box for motorised blinds… pre-wired and tested" | mains ("connected to mains motors") | not listed |
| **SL20-22W-Smart** (/w-smart-system) | "a battery operated, motorised integral blind… operates with standard, long-life rechargeable batteries and is equipped with a cleverly designed external energy saving solar panel"; "No wires or electrical contacts are required" | battery + solar | not listed |
| **External Motor SL2190** | the after-sales retrofit for manual pull-cord blinds; also needs a tappet contact (1 per blind unit), a pre-wired control box and a remote; *"The external motors need hard wiring into the mains to operate the blinds."* Support via accessories@morleyglass.co.uk | mains, hard-wired | **£188.79 ex VAT** |

Also on the page: a news item *"New motorised version of SL16 slimline integral blind
launched"*, dated 2026-01-23
(<https://www.morleyglass.co.uk/new-motorised-version-of-sl16-slimline-integral-blind-launched/>) —
not read yet; may describe a newer, smaller external motor worth copying or avoiding.

**The gap we are filling:** the wire-free product (W-Smart) exists but is a factory option on
new units; the retrofit product (SL2190) exists but is mains-wired and ~£190 per window before
the control box and remote. A battery + solar retrofit head, made from a £31 spare we already
own plus ~£25 of electronics, has no commercial or DIY equivalent that we could find.

## 4. Prior art, DIY

Searched for DIY motorisation of between-glass / integral blinds. **Nothing found.** What
exists is motorisation of ordinary blinds, which still contributes technique:

- [DIY Motorised Smart Blinds — Everything Smart Home](https://everythingsmarthome.co.uk/diy-motorised-smart-blinds/):
  motor fitted to the blind, cord routed through a small pulley, spooler preloaded. The author
  *wanted* to turn the main shaft directly but "the shaft was too tough for the stepper", so
  the cord goes through a small pulley that turns the shaft more easily. The cord may need
  trimming and **must not cross over itself** on the spool.
  → Lesson for us: drive the rotor through a reduction, and don't design anything that depends
  on winding a cord neatly.
- Commercial retrofit cord/chain motors are "visibly bulkier and usually louder than internal
  tubular motors" (vendor blog). → Our head will be visible; make it look intentional.
- [US9181750B2 — "Pull cord on headrail for operating a motorized blind"](https://patents.google.com/patent/US9181750)
  and [US7082982 — retrofit doorlight blind assembly](https://patents.justia.com/patent/7082982):
  the latter confirms the sandwiched-between-two-panes construction but describes no motor or
  cord drive. Neither covers a magnetically coupled external drive. (Not a freedom-to-operate
  opinion — but our build is private, non-commercial use of a product we own, and this repo is
  CC BY-NC-SA, so commercial exploitation is not on the table anyway.)
- Morley call the magnetic device **"patented"**. For a published model that is worth a line
  in the README: we publish a *bracket and motor mount for a part you buy from them*, not a
  copy of their magnetic coupling. Do not reverse-engineer and republish the coupling itself.

## 5. Candidate drives, with the trade-offs

| Drive | Pros | Cons |
|-------|------|------|
| **28BYJ-48 stepper** (5 V, ~1:64 gearbox) | cheap, lots of torque, open-loop position, trivially driven by ULN2003 or a proper driver | power-hungry if held energised (don't hold — the blind has friction), bulky at D 28 mm |
| **N20 geared DC motor** | tiny, strong, many ratios, quiet enough | needs stall detection or a hall encoder for position |
| **Modified micro servo (continuous)** | one wire, built-in driver, compact | limited torque, no position feedback once modified |
| **Direct magnet-to-magnet drive** (motor magnet replaces the rotor entirely) | fewest parts | alignment and pole matching unknown until measured |

Pick after the torque measurement, not before.

## 6. Electronics sketch

- **ESP32-C3** (or C6 for Thread/Matter) + **ESPHome**, exposed as a `cover` in Home Assistant;
  deep sleep between moves, wake on timer or on a button.
- **LiFePO4 18650** rather than Li-ion: a sunlit window is a hot place, and LiFePO4 tolerates
  it far better. Charger must match the chemistry (not a plain TP4056).
- **PV**: 5–6 V, 1–2 W panel on the glass next to the head. In Dutch winter, assume almost
  nothing from December to February → size the battery for ~3 months of 2 cycles/day, and
  accept a USB-C top-up as the fallback (which the direct-power variant makes trivial).
- **Position**: prefer the stepper's open loop plus a homing move against the blind's hard
  stop; add a hall sensor on the rotor if slip turns out to be common.

## 7. Still to find

- [ ] Read the SL16 motorised announcement (2026-01-23) — is there now a slim external motor?
- [ ] Ask accessories@morleyglass.co.uk for the SL2240 drawing / torque spec? (They may just
      answer. Low effort, high value.) **Do not share personal details beyond what's needed.**
- [ ] ScreenLine is the Italian manufacturer (Pellini) behind these systems — their technical
      documentation may publish the rotor geometry that Morley does not.
- [ ] Check whether the W-Smart motor head is sold as a spare part; if it is, buying one may
      beat building one (and would still need the Home Assistant bridge, which is the fun part).
