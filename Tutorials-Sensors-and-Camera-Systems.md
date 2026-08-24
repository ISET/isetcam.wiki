# Sensors and camera systems

Tutorials on the sensor object (photodetector array, color filter array,
pixel electronics, and noise) and on camera-level effects that depend on
the sensor. See **[Sensor](Sensor)** for the conceptual page and
**[Tutorials](Tutorials)** for the full topic index.

### Sensor basics

* **[t_sensorColorFilters](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorColorFilters.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorColorFilters.m))
  Create, save, load, and attach a set of color filters to a sensor.

* **[t_sensorSpatialResolution](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorSpatialResolution.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorSpatialResolution.m))
  Illustrates how pixel size (sensor spatial resolution) relates to
  aliasing.

* **[t_sensorReadRaw](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorReadRaw.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorReadRaw.m))
  Reads a camera raw (DNG) file and places the data into a sensor
  structure.

### Exposure, noise, and color

* **[t_sensorExposureColor](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorExposureColor.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorExposureColor.m))
  Shows how over-exposure introduces color errors in the rendered image.

* **[t_sensorFPN](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorFPN.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorFPN.m))
  Illustrates control of fixed-pattern noise (DSNU/PRNU) in the sensor
  computation.

* **[t_sensorInputRefer](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorInputRefer.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorInputRefer.m))
  Calculates the mean photon absorption rate at a detector.

* **[t_sensorEstimation](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorEstimation.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/sensor/t_sensorEstimation.m))
  Reviews sensor spectral quantum-efficiency estimation (Psych 221).

### Camera-level effects

* **[t_cameraNoise](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraNoise.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraNoise.m))
  Uses the camera object to compare images rendered with different sensor
  noise and light levels.

* **[t_cameraAntiAliasing](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraAntiAliasing.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraAntiAliasing.m))
  Illustrates the effect of the sensor's anti-aliasing filter on a
  high-frequency scene.

* **[t_cameraCompute](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraCompute.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraCompute.m))
  Illustrates camera-object creation and computation as a compact
  alternative to separate oi/sensor/ip calls.

## Next

* [Image processing, color, metrics, and displays](Tutorials-Image-Processing-Color-Metrics-and-Displays)
* Back to [Tutorials](Tutorials)
