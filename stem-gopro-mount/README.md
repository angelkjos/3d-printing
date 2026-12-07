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

## Printing

- PETG, 0.2 mm layers, 4+ walls, 40%+ infill
- The STL is already oriented: stem face on the bed, fingers up, no supports

## Fitting

1. Bolt the plate to the stem first (hex key straight up through the channel under each bolt).
2. Then pin on the light clip with the original bolt.
3. The plate adds 5 mm, so the stem bolts probably need to be about 5 mm longer than the ones in there now.

## Regenerating

```sh
openscad -o stem_gopro_mount.stl stem_gopro_mount.scad
```
