# Standing desk switch: project notes

Replacing the up/down button controller on a Bestar standing desk with a toggle
switch in a 3D-printed enclosure. Last updated 2026-12-15.

- Todoist: [Design switch holder](https://app.todoist.com/app/task/design-switch-holder-6j4rjxjC7PJmCXPC)
- Model: `switch-holder.scad` (exports to `switch-holder.stl`)

**Status: first draft. Do not print yet.** Key sizes are estimated from photos.

## Still to find out

### Measurements

| # | What | Draft value | Variable |
|---|---|---|---|
| 1 | Desk screw holes, center to center (**critical**) | 60 mm | `hole_spacing` |
| 2 | Screw holes to front edge of desk | 28 mm | `hole_from_face` |
| 3 | Screw shank diameter | 4.8 mm hole | `screw_d` |
| 4 | Screw head diameter | 9.5 mm recess | `screw_head_d` |
| 5 | Screw length and desktop thickness | screw looks 16-18 mm | `screw_grip` (6 mm) |
| 6 | New cable's outer diameter | 5.8 mm | `cable_d` |
| 7 | Clear space under the desk around the holes | needs 76 x 66 mm | `depth` |
| 8 | Old controller's overall length (cross-check for #1) | hole spacing looks like ~73% of it | - |

For #5, the screw enters the desk by its length minus `screw_grip`: about
10-12 mm in the draft. It must not reach the top surface.

For #7, the box reaches about 38 mm behind the holes. Check the metal bracket
and the stickers.

No ruler: a credit card is 85.6 x 54.0 mm. Photograph it flat beside the holes,
from straight on.

### Electrical

- [ ] **Does the toggle spring back to center?** It is marked ON-OFF-ON, which
      usually means it stays put. If so, the desk could keep moving until it is
      switched off or reaches a limit. The spring-return version is
      (ON)-OFF-(ON), the "G" variant on the spec sheet, with the same dimensions.
- [ ] **RJ45 pinout.** Which pins mean up, down and common?
- [ ] **Is the old controller just two plain switches?** If it has active
      electronics, a bare toggle will not work. Unplug it, then use a multimeter
      to see which pins connect when each arrow is pressed.

An RJ45 plug does not mean it is Ethernet. Do not plug the desk or the new
switch into network equipment.

### Decisions

- [ ] Lever direction. Draft assumes up/down.
- [ ] GitHub repo name, and private or public.

## Decided

- **Keep the old controller and its cable intact**, and make a new RJ45 cable
  for the toggle. The desk's reset needs both arrows held at once, which one
  toggle cannot do, so the old controller gets plugged in for resets.
- **Reuse the two existing desk holes** (circled in teal). Both look chipped;
  packing them with wood glue and toothpicks should help the screws hold.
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

## Draft design

- One-piece box, **76 x 66 x 28 mm**, closed on the front, back, sides and bottom.
  The top is open and the desk covers it, so there is no separate lid.
- Screws go up through two posts. The heads sit in recesses in the bottom.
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
- Up to **44 g, about $2.65** at $0.06/g if solid. Less with sparse infill.

## Commands

```sh
openscad -o switch-holder.stl switch-holder.scad   # export the STL
openscad -D show_parts=true switch-holder.scad     # view with stand-in parts
```

Setting `check=true` shows only where those parts hit the box. Empty is good.

## Next steps

1. Take the measurements and test the toggle and the old controller.
2. Update the model, export again and recheck the fit.
3. Create the GitHub repo.
4. Print at the library.
