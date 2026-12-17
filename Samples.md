# Samples

Samples are code samples: longer `s_*.m` scripts in
[`../isetcam/samples/`](https://github.com/ISET/isetcam/tree/main/samples) —
calculations someone wrote to answer a real question and kept because it is
useful to start a new analysis from working code. They are meant to be
copied and adapted, not read start to finish like a tutorial. The source
repository has well over a hundred of them, organized by topic
(`scene/`, `optics/`, `sensor/`, `metrics/`, `image/`, `color/`, `display/`,
`human/`, and more); the five below are representative starting points
across the pipeline. Samples are not published as standalone HTML — open
the linked `.m` source directly.

For short, didactic lessons instead, see **[Tutorials](Tutorials)**.

The samples directory was called `examples/` until December 2026, and its
test runner `ieExampleTest`. "Example" now refers only to the runnable code
blocks under an `Examples:` comment inside a source file.

* **[s_sceneFromMultispectral](https://github.com/ISET/isetcam/blob/main/samples/scene/s_sceneFromMultispectral.m)** (`samples/scene/`)
  Reads multispectral and hyperspectral scene data with `sceneFromFile`.
  Pair this with **[Spectral Scene Data](Spectral-Scene-Data)** for current
  datasets to download with `ieWebGet`.

* **[s_opticsMicrolens](https://github.com/ISET/isetcam/blob/main/samples/optics/s_opticsMicrolens.m)** (`samples/optics/`)
  Models the microlens array placed above a sensor and shows how its
  placement depends on the assumptions about the main lens — a practical
  camera-design calculation.

* **[s_sensorSNR](https://github.com/ISET/isetcam/blob/main/samples/sensor/s_sensorSNR.m)** (`samples/sensor/`)
  Works through the sensor SNR formula and how pixel and sensor parameters
  (conversion gain, shot noise, read noise, DSNU, PRNU) determine it.

* **[s_metricsMacbethDeltaE](https://github.com/ISET/isetcam/blob/main/samples/metrics/s_metricsMacbethDeltaE.m)** (`samples/metrics/`)
  A fully automated, full-pipeline sample: create a Macbeth Color Checker
  scene, compute the optical image and sensor response, fit a sensor-to-MCC
  color transform, and evaluate the rendered color error in CIELAB.

* **[s_ipSRGB](https://github.com/ISET/isetcam/blob/main/samples/image/s_ipSRGB.m)** (`samples/image/`)
  Demonstrates sRGB display calculations and their relationship to XYZ and
  linear RGB values, the last step before an image reaches the screen.

## Checking a sample before you adapt it

Before relying on any sample beyond the five above:

* Confirm it is not marked deprecated in its header comment — a few older
  scripts under `samples/human/` predate the ISETCam/ISETBio split and say
  so explicitly.
* Check for a `% SkipFile` marker near the top, which means the script is
  excluded from automated `ieSampleTest` runs (often because it requires
  user interaction, external data, or specific hardware). A
  `% SkipUnlessFull` marker means it runs only in a full-mode run,
  usually because it is slow.
* Run it once yourself. `ieSampleTest` runs the full suite; see the
  source repository's `testing-workflow` skill for how to run a single
  file.

## Finding samples in MATLAB

```matlab
s_<TAB>        % Lists all sample scripts
s_scene<TAB>   % Lists sample scripts for scenes
s_sensor<TAB>  % Lists sample scripts for sensors
```
