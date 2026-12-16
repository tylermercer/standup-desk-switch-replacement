# Standing desk switch: project notes

Replacing the up/down button controller on a Bestar standing desk with a toggle
switch in a 3D-printed enclosure. Last updated 2026-12-15.

- Todoist: [Design switch holder](https://app.todoist.com/app/task/design-switch-holder-6j4rjxjC7PJmCXPC)
- Model: `switch-holder.scad` (exports to `switch-holder.stl`)

**Status: first draft. Do not print yet.** Screw and cable sizes are still guesses.

## Still to find out

### Measurements

| # | What | Draft value | Variable |
|---|---|---|---|
| 1 | Screw shank diameter | 4.8 mm hole | `screw_d` |
| 2 | Screw head diameter | 9.5 mm recess | `screw_head_d` |
| 3 | Screw length and desktop thickness | screw looks 16-18 mm | `screw_grip` (6 mm) |
| 4 | New cable's outer diameter | 5.8 mm | `cable_d` |

For #3, the screw enters the desk by its length minus `screw_grip`: about
10-12 mm in the draft. It must not reach the top surface.

No ruler: a credit card is 85.6 x 54.0 mm. Photograph it flat beside the holes,
from straight on.

### Electrical

- [x] Plug type: **10P10C ("RJ50")**, not RJ45. A clear photo shows 10 contacts.
      The new cable needs a 10P10C plug; do not use an Ethernet cable.
- [ ] **Which wire is common?** Only three wires are used (purple, green, black),
      so the two switches should share one. Find the wire that connects to both
      switches, with a multimeter or by following the traces on the circuit board.
- [ ] **Does the circuit board hold anything besides the two switches?** The
      photos only show its edge.
- [x] Is the old controller just two plain switches? Yes: opened it up
      2026-12-15, reported as only switches and wires. A plain toggle can replace it.

The plug is not Ethernet. Do not plug the desk or the new
switch into network equipment.

### Decisions

- [ ] GitHub repo name, and private or public.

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

From the Adam Tech SW-T2-2X-A-A2-M1 spec sheet. The actual switch has a red body,
while the sheet says black, so check the key sizes.

| Feature | Size |
|---|---|
| Body | 13.2 x 7.9 x 9.5 mm deep, plus 4 mm terminals |
| Bushing | M6x0.75, 8.8 mm long |
| Panel holes | 6.0 mm, plus 2.4 mm for the locking tab, 6.4 mm apart |
| Lever | 11 mm long, 3 mm diameter, 24 degree total swing |
| Wires | red, black (center terminal), green |

### Estimated from photos

| Feature | Estimate |
|---|---|
| Hot glue collar | 15.5 x 11 mm |
| Top of switch body to end of glue | 30-33 mm, bending to one side |
| Wire nuts (3) | 21 mm long x 11 mm diameter |

### Desk

- Bestar; the handwritten model number looks like 175800-21 / PA89.
- Reset, per the label: hold both arrows until it beeps, lower the desk to its
  lowest level, and it beeps again.

- Screw holes: about **51 mm** apart and **25 mm** from the front edge. Scaled from
  two photos with a credit card; expect about +/- 1 mm.
- **Maximum enclosure depth: 85.6 mm** from the desk's front edge to the leg
  bracket (measured as just over one credit card length). This has to cover the
  box, any setback from the edge, and the cable's bend behind the box.
  The 66 mm draft, mounted flush, leaves about 19 mm. In the photos the bracket
  also sits to one side of the box (roughly 14 mm away), not directly behind it.

### Old controller wiring (read from a clear photo of the plug)

Pin 1 is on the left with the contacts facing you and the cable pointing down.

| Wire | Plug pin (of 10) | Function |
|---|---|---|
| Green | 4 | unknown |
| Black | 5 | unknown |
| Purple | 6 | unknown |

The board end is a white 8-position connector with only those three wires.

## Draft design

- One-piece box, **70 x 66 x 28 mm**, closed on the front, back, sides and bottom.
  The top is open and the desk covers it, so there is no separate lid.
- Screws go up through two posts. The heads sit in recesses in the bottom.
  Holes are slotted 1.5 mm each way, side to side.
- The cable leaves through a slot at the top of the back wall, with a zip-tie
  anchor inside for strain relief.
- The switch's locking tab fits a hidden pocket inside the front wall.
- Checked in software: stand-ins for the switch, glue and three wire nuts fit
  without touching the box. Loose wire and the nuts on the bushing were not modelled.

### Switch assembly order

Body, rear nut, locking washer (tab facing forward), front wall, front nut.
Leave off the small star washer; thread length is tight.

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

1. Take the remaining measurements and work out
   which wires are up, down and common.
2. Update the model, export again and recheck the fit.
3. Create the GitHub repo.
4. Print at the library.
