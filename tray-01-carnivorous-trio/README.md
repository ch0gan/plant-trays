# Tray 1: carnivorous trio

A Japanese suiban-style tray for three small pots of carnivorous plants. One pot sits in the water. The other two sit above the water on removable drain plates.

![Assembly preview](previews/assembly.png)

## Specifications

All values are in millimeters and set by variables in `tray1_suiban.scad`.

| Part | Default |
|---|---|
| Size at the lip | 256 × 100, corner radius 15 |
| Rim height | 25, walls flared out 8°; lip edges rounded 0.8 (top) and 1.5 (bottom) |
| Inward lip | Curls in 3 over the water, 2.5 thick plus a 3 high curl underneath |
| Outer bead | 2 high, sticks out 1, centered 9 below the lip top |
| Feet | 4 cloud feet, 8 high (33 overall), edges rounded 1.5; tray bottom edge rounded 1 |
| Max water depth | 10 (about 0.4 in) |
| Drain plates | 2, with the deck top 15 above the floor |
| Pot size | Up to 76 (3 in) across the rim |
| Seal | 15 square, raised 0.6 on the bottom center, with 草 (kusa, "grass, plant") |

## Files

- `tray1_suiban.scad`: The parametric OpenSCAD model.
- `stl/tray_print.stl`: The tray, upside down and turned 45° to fit the bed diagonally.
- `stl/plate_print.stl`: One drain plate, upside down. Print it twice.
- `previews/`: Rendered images of the model.
- `mockups/`: Design mockups, including a comparison of the Japanese and Chinese styles.

## Print a changed version

1. In OpenSCAD, open `tray1_suiban.scad`.
2. Change the variables at the top of the file.
3. To export the tray, set `part_to_render = "tray_print";`, and then render and export an STL file.
4. To export a drain plate, set `part_to_render = "plate_print";`, and then render and export an STL file.

To fit the tray diagonally on a 250 × 250 bed, keep `tray_corner_radius` at 8 or more. When the tray is too big for the bed, OpenSCAD shows a warning in the console.
