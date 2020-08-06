
[Display tutorials and scripts](https://github.com/ISET/isetcam/wiki/Display-tutorials-and-scripts)

## Overview
An important mission for ISETCam is to support quantitative measures for evaluating both the components and the overall image processing system. To achieve this goal, it is essential to express the abstract 'RGB' values in digital images with respect to the physical devices that display or acquire them.  It is also important to recognize that nobody looks directly at RGB values.  Rather these values are displayed on a device that produces a spectral radiance distribution.  Hence, it is critical to have models of displays to achieve our goal of quantifying image systems quality.

There are many applications in which the relevant test scene is a flat display screen, such as an LCD or (in the old days) a CRT.  ISETCam includes a set of methods that define the properties of various calibrated displays and that allow the user to model the displays.  (displayCreate, displaySet/Get, displayPlot). 