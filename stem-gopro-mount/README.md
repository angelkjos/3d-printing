# Under-stem GoPro mount

Replaces the top half of an under-stem light bracket. It bolts to the two threaded
holes under the stem and has GoPro hinge fingers underneath. The original lower half,
with the light clip, pins straight on with its original bolt.

![preview](preview.png)

Top row: `3prong` · bottom row: `2prong` (side / top / underside, as mounted, front to the right)

## Which STL?

Count the fingers on the light-clip piece you are keeping:

| Light clip has | Print |
|---|---|
| 2 fingers | `stem_gopro_mount_3prong.stl` (has an M5 nut trap) |
| 3 fingers | `stem_gopro_mount_2prong.stl` |

## Key dimensions (all editable in `stem_gopro_mount.scad`)

- Stem bolt spacing: **18 mm** centre to centre, M5 countersunk screws
- Hinge pin: **20 mm** in front of the midpoint between the bolts (11 mm in front of the front bolt), **10 mm** below the plate
- Plate: 5 mm thick, 18 mm wide, 44.5 mm long

The hinge can't sit any further back. The front screw goes in from underneath, so it
needs a clear 11 mm channel straight below it, and the fingers have to start in front
of that channel.

## Printing

- PETG, 0.2 mm layers, 4+ walls, 40%+ infill
- The STLs are already oriented: stem face on the bed, fingers up, no supports

## Fitting

1. Screw the plate to the stem first (3 mm hex key through the channel under each screw).
2. Then pin on the light clip with the original bolt.
3. The plate is 5 mm thick. Make sure the screws still get at least 6 mm of thread in the stem.

## Regenerating

```sh
openscad -D 'part="3prong"' -o stem_gopro_mount_3prong.stl stem_gopro_mount.scad
openscad -D 'part="2prong"' -o stem_gopro_mount_2prong.stl stem_gopro_mount.scad
```
