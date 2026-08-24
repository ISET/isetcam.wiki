# Tutorials

Tutorials are short, didactic `t_*.m` scripts written to teach one part of
ISETCam. Each recommended tutorial below has two links: a **published HTML**
version (generated with `iePublish`) that renders the script's prose, code,
and figures together, and a **source** link to the `.m` file in
[`../isetcam/tutorials/`](https://github.com/ISET/isetcam/tree/main/tutorials)
for running or adapting it yourself.

For longer, adaptable workflows rather than short lessons, see
**[Examples](Examples)**.

## A first path through the material

If you are new to ISETCam, work through these in order:

1. **[t_introduction2ISET](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/introduction/t_introduction2ISET.html)** — a complete tour of the scene -> optical image -> sensor -> image processing pipeline.
2. **[t_cameraIntroduction](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraIntroduction.html)** — the combined `camera` object that runs the pipeline in one call.
3. From there, follow the five topic pages below in whichever order matches what you are trying to learn.

For the underlying physics and color science, the online
[Foundations of Image Systems Engineering](https://wandell.github.io/FISE-git/)
(FISE) is a conceptual companion to these tutorials.

## Topic pages

| Page | Covers |
| --- | --- |
| **[First camera simulation](Tutorials-First-Camera-Simulation)** | The `camera` object, a full end-to-end system simulation, and camera-level noise and anti-aliasing effects. |
| **[Scenes and light](Tutorials-Scenes-and-Light)** | Creating and describing scene spectral radiance, converting RGB images to radiance, and surface reflectance models. |
| **[Optics and optical images](Tutorials-Optics-and-Optical-Images)** | Optical image formation, wavefront and diffraction-limited optics, and ray-trace computation. |
| **[Sensors and camera systems](Tutorials-Sensors-and-Camera-Systems)** | Sensor color filters, exposure, noise, spatial resolution, and camera-level noise/anti-aliasing. |
| **[Image processing, color, metrics, and displays](Tutorials-Image-Processing-Color-Metrics-and-Displays)** | Demosaicking and JPEG compression, color matching and chromaticity, CIELAB and SQRI metrics, and display rendering. |

## Specialized and GUI tutorials

These support interactive use of the ISETCam windows rather than the main
computational path:

* [t_ROIDraw](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/gui/t_ROIDraw.html) ([source](https://github.com/ISET/isetcam/blob/main/tutorials/gui/t_ROIDraw.m)) — draw regions of interest (ROIs) on ISETCam window axes.
* [t_guiISETPref](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/gui/t_guiISETPref.html) ([source](https://github.com/ISET/isetcam/blob/main/tutorials/gui/t_guiISETPref.m)) — set and inspect ISET session preferences.
* [t_printingHalftone](https://github.com/ISET/isetcam/blob/main/tutorials/printing/t_printingHalftone.m) (source only; not yet published as HTML) — halftone printing simulation.

## Finding tutorials in MATLAB

All tutorials are discoverable with tab completion once ISETCam is on your
path:

```matlab
t_<TAB>        % Lists all tutorial scripts
t_scene<TAB>   % Lists tutorials for the scene object
t_sensor<TAB>  % Lists tutorials for the sensor object
```
