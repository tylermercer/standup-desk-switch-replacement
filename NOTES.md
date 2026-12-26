# Standing desk switch: project notes

Replacing the up/down button controller on a Bestar standing desk with a toggle
switch in a 3D-printed enclosure. Last updated 2026-12-25.

- Todoist: [Design switch holder](https://app.todoist.com/app/task/design-switch-holder-6j4rjxjC7PJmCXPC)
- Model: `switch-holder.scad` (exports to `switch-holder.stl`)

**Status: ready to print once the cable diameter is confirmed.** The model uses
Winford's listed 6.2 mm; measure the real cable with calipers when it arrives.

## Still to find out

### Measurements

| # | What | Draft value | Variable |
|---|---|---|---|
| 1 | New cable's outer diameter (confirm with calipers) | 6.2 mm, Winford's listing | `cable_d` |

### Electrical

- [x] Plug type: **10P10C ("RJ50")**, not RJ45. A clear photo shows 10 contacts.
      The new cable needs a 10P10C plug; do not use an Ethernet cable.
- [x] Shared wire: **purple (pin 6)**, from tracing the circuit board.
- [x] Up and down: **black (pin 5) is up**, confirmed on the board 2026-12-16 (its
      trace goes to the left button, which is up). That leaves **green (pin 4)** as
      down.
- [x] The circuit board holds only two push buttons and the connector.
- [x] Is the old controller just two plain switches? Yes: opened it up
      2026-12-15, reported as only switches and wires. A plain toggle can replace it.

The plug is not Ethernet. Do not plug the desk or the new
switch into network equipment.

### Decisions

None open.

## Decided

- **The toggle must stay where it is flipped (ON-OFF-ON).** Not having to hold a
  button is the reason for this project. The desk is only used at its lowest and
  highest positions, and the control box stops the motor at both by itself.
  Do not use a spring-return switch, such as the "G" variant on the spec sheet.
- **Keep the old controller and its cable intact**, and make a new cable
  for the toggle. The desk's reset needs both arrows held at once, which one
  toggle cannot do, so the old controller gets plugged in for resets.
- **Reuse the two existing desk holes** (circled in teal). Both look chipped;
  packing them with wood glue and toothpicks should help the screws hold.
- **Front face flush with the desk edge.** The lever sticks out about 17 mm. The
  desk is wide, so bumping it is not a concern.
- **Lever flips up/down.**
- **Closed enclosure**, including the back, with room for wiring and wire nuts.
- **Leave the hot glue on the switch.** It is clear of the threads.

## Known

### Switch

Measured with calipers 2026-12-25, except where it says spec sheet (Adam Tech
SW-T2-2X-A-A2-M1; the real switch is red, the sheet says black).

| Feature | Size |
|---|---|
| Body | 12.8 x 6.85 mm; depth hidden by hot glue (sheet: 9.5 mm); 5.2 mm clear of glue |
| Bushing | 5.8 mm across the threads, 8.6 mm threaded; 0.3 mm deep keyway groove |
| Nuts (2) | 1.5 mm thick, 8 mm across flats |
| Tab washer | 0.7 mm thick, 5.85 mm hole, 12.1 mm outside; tab 2.3 x 0.8 mm, sticks out 2.6 mm, far side 4.15 mm from the hole's edge (center 6.7 mm from bushing center) |
| Lock washer (inner teeth) | 1.15 mm thick, 10.3 mm outside |
| Panel holes | 6.3 mm round for the bushing; 2.7 x 1.2 mm slot for the tab, 6.7 mm above |
| Lever | 11 mm long, 3 mm diameter, 24 degree total swing |
| Wires | red, black (center terminal), green |

### Estimated from photos

| Feature | Estimate |
|---|---|
| Hot glue collar | 15.5 x 11 mm |
| Top of switch body to end of glue | 30-33 mm, bending to one side |
| Wire nuts (3) | 21.5 mm long x 11.2 mm diameter (calipers) |

### Desk

- Bestar; the handwritten model number looks like 175800-21 / PA89.
- Reset, per the label: hold both arrows until it beeps, lower the desk to its
  lowest level, and it beeps again.

- Screw holes (calipers, 2026-12-25): 2.9 mm across; inside edges 49.44 mm apart,
  outside edges 55.2 mm, so **52.3 mm** center to center. Near edge 26.4 mm from the
  desk's front edge, so centers are **27.9 mm** back. (Earlier photo estimates were
  51 and 25 mm.)
- Desktop thickness: **26 mm** (calipers).
- Mounting screws (2): 18.7 mm under the head, 4.2 mm thread, 7.8 mm pan head. With
  `screw_grip` at 6 mm they go 12.7 mm into the desk, leaving about 13 mm.
- **Maximum enclosure depth: 85.6 mm** from the desk's front edge to the leg
  bracket (measured as just over one credit card length). This has to cover the
  box, any setback from the edge, and the cable's bend behind the box.
  The 66 mm draft, mounted flush, leaves about 19 mm. In the photos the bracket
  also sits to one side of the box (roughly 14 mm away), not directly behind it.

### Old controller wiring (read from a clear photo of the plug)

Pin 1 is on the left with the contacts facing you and the cable pointing down.

| Wire | Plug pin (of 10) | Function |
|---|---|---|
| Green | 4 | Down (SW2) |
| Black | 5 | Up (SW1) |
| Purple | 6 | **Common** (both buttons) |

The board end is a white 8-position connector with only those three wires.

How it was traced: purple's pad joins the copper mesh that covers the board, which
feeds both buttons. Black and green each have their own trace to one button.

### Wiring the toggle

The wire colors on the toggle do not match the old cable. Go by pin number.

New cable: Winford RJ50 10P10C, part CBM10R1TS-5 (5 ft, gray, no anti-snag boot),
male to male, bought 2026-12-25 (details in the
Shopping List task in Todoist). Round, shielded, 26 AWG, wired straight through.
Cut off one plug; the other plugs into the control box.

| Toggle wire | New cable pin | Cable wire color (per Winford) |
|---|---|---|
| Black (center terminal) | 6 (common) | White-Brown |
| Whichever connects to black with the lever **up** | 5 (up) | Green |
| The other one | 4 (down) | White-Green |

The colors are Winford's published chart. Check each with a multimeter, from the
plug's contact to the cut wire, before connecting anything. Find the toggle's "up"
wire with the multimeter too. Insulate the seven unused wires and the shield
(foil and any bare drain wire) so nothing touches.

## Draft design

- One-piece box, **70 x 66 x 28 mm**, closed on the front, back, sides and bottom.
  The top is open and the desk covers it, so there is no separate lid.
- Screws go up through two posts. The heads sit in recesses in the bottom.
  Holes are slotted 1.5 mm each way, side to side.
- The cable leaves through a slot at the top of the back wall (cable plus 0.4 mm), with a zip-tie
  anchor inside for strain relief.
- The tab washer goes on the front, its tab through a small hole in the front
  wall. The washer covers the hole.
- Checked in software: stand-ins for the switch, glue and three wire nuts fit
  without touching the box. Loose wire and the nuts on the bushing were not modelled.

### Switch assembly order

Body, rear nut, toothed lock washer, front wall, tab washer (tab into the small
hole), front nut. Run the rear nut all the way back to the body: the stack uses
7.85 of the 8.6 mm thread, so there is little to spare.

### Printing and cost

- PLA, floor on the bed. Intended to print without supports.
- A thin 0.2 mm skin covers each screw recess to help it print. The screw
  pushes through it.
- Up to **43 g, about $2.60** at $0.06/g if solid. Less with sparse infill.

## Commands

```sh
openscad -o switch-holder.stl switch-holder.scad   # export the STL
openscad -D show_parts=true switch-holder.scad     # view with stand-in parts
```

Setting `check=true` shows only where those parts hit the box. Empty is good.

## Next steps

1. ~~Order the 10P10C cable.~~ Ordered 2026-12-25.
2. When it arrives, measure its outer diameter. If it isn't 6.2 mm, update
   `cable_d`, export again and recheck the fit.
3. Print at the library.
