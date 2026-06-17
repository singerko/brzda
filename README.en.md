# Window Brake: From Hand Sketch to 3D Print

This project demonstrates the use of AI for creating a practical 3D model. The input was a simple hand-drawn sketch of a window brake. I uploaded the assignment image to Claude and added the AI prompt text:

```text
I need to create a 3D printable model from this concept. The assembly consists of a bottom platform and an upper screw part. The top part can be screwed into the bottom part. An OpenSCAD model would be best.
```

Claude then generated an OpenSCAD project. The model was then tuned by editing parameters in OpenSCAD, exported to STL, and printed on a 3D printer.

The result is a parametric OpenSCAD model of a simple window brake. The part consists of two pieces:

- top part: U-shaped screw part with an external thread,
- bottom part: square base plate with a cylinder and an internal thread.

The top part screws into the bottom part. By rotating it, you can adjust the height and pressure of the brake for a specific window.

> Video tutorial will be added later: `TODO: insert YouTube link`

## Previews

First step: a hand-drawn sketch of the idea.

![Window brake sketch](images/skica.webp)

Then a generated and tuned OpenSCAD model.

![Solution preview](images/nahlad_riesenia.jpg)

The OpenSCAD project with English comments is in [`brzda.en.scad`](brzda.en.scad). The Slovak version is in [`brzda.scad`](brzda.scad).

## Who This Project Is For

This repository is for people who want to try a workflow from idea to working 3D print with the help of AI. It is also practical for anyone who wants to print a window brake and adapt it to the dimensions of their own window.

The model is code-based and parametric, so dimensions are changed by editing numbers in `brzda.scad`, not by manually dragging objects in a visual editor.

## How the Model Was Made

The workflow was intentionally simple and repeatable:

1. A basic concept of the part was drawn by hand.
2. I uploaded the assignment image to Claude and added the AI prompt text.
3. The AI generated the first OpenSCAD project.
4. Dimensions, tolerances, and thread parameters were adjusted in OpenSCAD.
5. The model was rendered and the individual parts were exported to STL.
6. The STL files were prepared in a slicer.
7. The parts were printed on a 3D printer and tested on the window.

The goal was not to manually draw the final model in a CAD program, but to use AI as a bridge between a rough sketch and an exact parametric model.

## Why OpenSCAD

OpenSCAD is a good fit for this model because the 3D object is defined as code. This has several advantages:

- dimensions are exact and repeatable,
- changing a dimension means changing a parameter instead of redrawing the model,
- the file works well with Git version control,
- AI can help significantly with generating and modifying the model because the source is text,
- the same model can be adapted quickly for different windows or printers.

## AI Prompt

If you want to create a similar model or modify this one further with an AI assistant, you can use this prompt:

```text
I need to create a 3D printable model from this concept. The assembly consists of a bottom platform and an upper screw part. The top part can be screwed into the bottom part. An OpenSCAD model would be best.
```

In practice, it also helps to ask for a parametric model so dimensions can be changed later:

```text
Create the OpenSCAD project so the main dimensions are defined as parameters at the top of the file. I want to adjust the U cutout width, part height, thread diameter, thread length, bottom plate size, and thread clearance.
```

Original Slovak prompt:

```text
Potrebujem z tohto modelu vytvorit model pre 3D tlaciaren. Celok sa sklada zo spodnej plosiny a vrchneho vrutu. Vrch sa da zaskrutkovat do spodnej casti. Najlepsi by bol OpenSCAD model.
```

## Files

- `brzda.en.scad` - parametric OpenSCAD model of the brake with English comments.
- `brzda.scad` - the same OpenSCAD model with Slovak comments.
- `images/skica.webp` - source sketch.
- `images/nahlad_riesenia.jpg` - preview of the proposed solution.
- `README.md` - Slovak guide.
- `README.en.md` - English guide.

## Requirements

- 3D printer.
- Filament, for example PETG or PLA.
- OpenSCAD: <https://openscad.org/downloads.html>
- BOSL2 library for OpenSCAD: <https://github.com/BelfrySCAD/BOSL2>
- Slicer, for example PrusaSlicer, OrcaSlicer, or Cura.

PETG is better for practical use near a window because it handles heat and mechanical load better. PLA is fine for a prototype, but it can deform at higher temperatures.

## Installing BOSL2

The model uses BOSL2 to generate real threads. Without this library, OpenSCAD will not render the model.

1. Download BOSL2 as a ZIP file: <https://github.com/BelfrySCAD/BOSL2/archive/refs/heads/master.zip>
2. Extract the ZIP file.
3. Rename the extracted `BOSL2-master` folder to `BOSL2`. The name matters because `brzda.scad` contains:

   ```openscad
   include <BOSL2/std.scad>
   include <BOSL2/threading.scad>
   ```

4. Move the `BOSL2` folder into the OpenSCAD library folder.

Typical library folder locations:

- Linux: `~/.local/share/OpenSCAD/libraries/`
- Windows: `Documents\OpenSCAD\libraries\`
- macOS: `~/Documents/OpenSCAD/libraries/`

Create the `libraries` folder if it does not exist.

## Dimensions

All main dimensions are at the top of `brzda.en.scad` and are defined in millimeters:

```openscad
body_w       = 30;
body_d       = 30;
body_h       = 15;
slot_w       = 18;
slot_depth   = 10;
screw_d      = 20;
screw_len    = 15;
pitch        = 2.5;
wall         = 3;
cyl_h        = 15;
plate_t      = 4;
plate_size   = 40;
clearance    = 0.4;
```

Key parameters:

- `body_w`, `body_d`, `body_h` - dimensions of the top U-shaped body.
- `slot_w` - width of the top cutout.
- `slot_depth` - depth of the top cutout.
- `screw_d` - nominal thread diameter.
- `screw_len` - length of the threaded section.
- `pitch` - thread pitch. A coarser thread is usually easier to print.
- `wall` - wall thickness of the bottom cylinder.
- `plate_size` - size of the square bottom plate.
- `clearance` - tolerance between the external and internal thread.

Measure your window before printing and adjust the dimensions. The most important values are the U cutout, body height, thread length, and bottom plate size.

## Viewing and Exporting Parts

In `brzda.en.scad`, use this parameter:

```openscad
part = "both";
```

Available values:

- `"both"` - shows both parts side by side for inspection.
- `"top"` - shows only the top screw part in a print-friendly orientation.
- `"bottom"` - shows only the bottom base with the threaded cylinder.

Export workflow:

1. Open `brzda.en.scad` in OpenSCAD.
2. Set `part = "top";`.
3. Press `F6` or choose `Design -> Render`.
4. Export STL using `File -> Export -> Export as STL`.
5. Save the part as something like `brzda-top.stl`.
6. Set `part = "bottom";`.
7. Render again with `F6`.
8. Export the second STL as something like `brzda-bottom.stl`.

Use `part = "both";` only to inspect the model. Export the parts separately for printing.

## Recommended Print Settings

Start with these settings and adjust them for your printer:

- material: PETG for the final part, PLA for a test prototype,
- layer height: `0.20 mm`,
- perimeters: at least `4`,
- infill: `30-50 %`,
- top and bottom layers: at least `5`,
- supports: usually not needed, but check in your slicer,
- brim: recommended for the bottom plate if corners lift.

Print the thread slower than a typical decorative part. If the parts are hard to screw together, increase `clearance`, for example from `0.4` to `0.5` or `0.6`.

## Testing After Printing

1. Remove any stringing or small imperfections from the thread.
2. Try screwing the top part into the bottom part away from the window first.
3. If the thread is tight, screw and unscrew it several times to wear it in gently.
4. If it is still too tight, increase `clearance` in `brzda.en.scad` and reprint the parts.
5. Test the brake on the window with low pressure first.

## Safety

This is a simple home 3D printed part. Before use, check that it is strong enough for your window and your intended use. Do not use it as a safety device against falling, forced entry, or as a replacement for certified window hardware.

## Quick Workflow

1. Draw or photograph a simple sketch of the part.
2. Describe the requirement to an AI assistant and ask for an OpenSCAD model.
3. Install OpenSCAD.
4. Install BOSL2 into the OpenSCAD `libraries` folder.
5. Open `brzda.en.scad`.
6. Adjust parameters for your window.
7. Inspect the model with `part = "both";`.
8. Export `top` and `bottom` as separate STL files.
9. Configure material and print settings in your slicer.
10. Print both parts.
11. Test the thread and the brake on the window.
