# First camera simulation

These three tutorials take you from a single overview script to the full
set of controls in an end-to-end camera simulation. See
**[Tutorials](Tutorials)** for the complete topic index and
**[Getting Started](Getting-Started)** for a five-line first run.

* **[t_introduction2ISET](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/introduction/t_introduction2ISET.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/introduction/t_introduction2ISET.m))
  A complete first tour of the pipeline: create a scene, compute the optical
  image, capture it with a sensor, and process it into a displayed image,
  including attaching calibrated camera color filters.

* **[t_cameraIntroduction](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraIntroduction.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_cameraIntroduction.m))
  Introduces the combined `camera` object, which bundles the optics, sensor,
  and image processor so a full simulation can run with fewer calls, and
  compares it against working with the individual objects.

* **[t_SystemSimulate](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_SystemSimulate.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/camera/t_SystemSimulate.m))
  A comprehensive end-to-end simulation that configures every stage
  explicitly: pixel geometry and noise, sensor size, and image-processing
  color balance.

See also [Introductory Tutorial Walkthroughs](Introductory-Tutorial-Walkthroughs) for annotated code
walkthroughs of the first two scripts above.

## Next

* [Scenes and light](Tutorials-Scenes-and-Light)
* [Optics and optical images](Tutorials-Optics-and-Optical-Images)
* [Sensors and camera systems](Tutorials-Sensors-and-Camera-Systems)
* [Image processing, color, metrics, and displays](Tutorials-Image-Processing-Color-Metrics-and-Displays)
