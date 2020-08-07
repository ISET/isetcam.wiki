
[Display tutorials and scripts](https://github.com/ISET/isetcam/wiki/Display-tutorials-and-scripts)

## Overview
ISETCam is designed to evaluate image system components and overall image processing quality. To measure the quality of an RGB image, it is essential to calculate how the image would appear on the physical display devices. After all, nobody looks directly at RGB values - these values are displayed and the eye responds to the spectral radiance distribution.  Hence, it is critical to have models of displays to achieve our goal of quantifying image systems quality.

We are aware, of course, that not many engineers follow this path.  They start with RGB and end with RGB. They don't pay attention to the physics of the display device or the viewing distance from the display device.  Oh well.

ISETCam includes a set of methods that represent the physical properties of displays and methods for allowing the user to incorporate the display models when evaluating image quality (displayCreate, displaySet/Get, displayWindow, and displayPlot).   These displays are implicit when we render the images in the scene, oi, and ip windows.  The displays are also used to help measure image quality metrics, such as CIELAB and S-CIELAB.  

<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/displayMCC.png" width="620" height="260">
</p>