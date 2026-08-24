# Scenes and light

Tutorials on creating and describing scene spectral radiance, the first
stage of the ISETCam pipeline. See **[Scene Radiance](Scene-radiance)** for
the conceptual page and **[Tutorials](Tutorials)** for the full topic index.

* **[t_sceneIntroduction](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/scene/t_sceneIntroduction.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/scene/t_sceneIntroduction.m))
  How to create, inspect, and modify a scene object using the
  `*Create`/`*Get`/`*Set`/`*Plot`/`*Window` pattern, including how dependent
  properties such as sample spacing update automatically when you change
  field of view or distance.

* **[t_sceneRGB2Radiance](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/scene/t_sceneRGB2Radiance.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/scene/t_sceneRGB2Radiance.m))
  Converts an ordinary RGB image into an estimate of scene spectral
  radiance.

* **[t_sceneSurfaceModels](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/scene/t_sceneSurfaceModels.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/scene/t_sceneSurfaceModels.m))
  Uses linear models to approximate surface reflectances for scene
  rendering.

For real measured scene datasets (hyperspectral, multispectral, and HDR),
see **[Spectral Scene Data](Spectral-Scene-Data)**. For an adaptable
longer example that reads multispectral scene files, see
**[Examples](Examples)**.

## Next

* [Optics and optical images](Tutorials-Optics-and-Optical-Images)
* [Sensors and camera systems](Tutorials-Sensors-and-Camera-Systems)
* [Image processing, color, metrics, and displays](Tutorials-Image-Processing-Color-Metrics-and-Displays)
