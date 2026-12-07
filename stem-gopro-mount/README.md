# Under-stem GoPro mount

Replaces the top half of an under-stem light bracket. It bolts to the two threaded
holes under the stem and has 2-finger GoPro hinge fingers underneath. The original
3-finger light clip pins straight on with its original bolt.

![preview](preview.png)

Side · top · underside · front, as mounted (front of the bike to the right in the side view).

File to print: `stem_gopro_mount.stl`

## Key dimensions (all editable in `stem_gopro_mount.scad`)

- Stem bolts: **18 mm** centre to centre, M5 bolts with washers sitting on a flat seat (no countersink)
- Plate: **15 mm** wide, 5 mm thick, flat top, rounded edges
- Hinge pin: **21 mm** in front of the midpoint between the bolts (12 mm in front of the front bolt), **10 mm** below the plate

The hinge can't sit any further back. The front bolt and washer go in from underneath,
so they need a clear 13 mm channel straight below them, and the fingers have to start in
front of that channel.

`plate_w` should stay at least the washer diameter + ~3 mm. With 10 mm washers,
set `washer_d = 10` and you can go down to about 13 mm.

## Printing (for strength, the light is heavy)

The STL is already oriented: stem face on the bed, fingers up, no supports.

| Setting | Value | Why |
|---|---|---|
| Material | PETG | Tough, doesn't shatter, fine in the sun |
| Infill | **100%** | The part is small, so solid costs almost nothing and roughly doubles its strength |
| Walls | 5–6 | |
| Layer height | 0.2 mm | |
| Nozzle temp | top of your PETG's range (~245 °C) | Better layer bonding. The fingers are loaded across the layers, so this matters most |
| Part cooling fan | 30–40% | Same reason |

## How strong is it?

The weakest section is the fingers just above the hinge hole (~85 mm²). The GoPro
standard fixes them at 3 mm thick, so the light clip's own fingers are no stronger.
From there the section widens to ~180 mm² where it meets the plate, and the plate
itself is loaded along its layers, which is its strong direction.

Rough check: a 150 g light with a 20 g pothole hit (≈ 30 N) acting 30 mm from the
hinge puts ~7 MPa into the finger roots. Well-bonded PETG holds 25+ MPa across
layers, so that's a 3–4× margin at a hard hit.

In practice the hinge slipping is more likely than the part breaking, so tighten the
hinge bolt firmly.

## Fitting

1. Bolt the plate to the stem first (hex key straight up through the channel under each bolt).
2. Then pin on the light clip with the original bolt.
3. The plate adds 5 mm, so the stem bolts probably need to be about 5 mm longer than the ones in there now.
4. Snug the stem bolts (about 4 Nm); don't crank them. PETG creeps under very high clamping force.

## Regenerating

```sh
openscad -o stem_gopro_mount.stl stem_gopro_mount.scad
```
