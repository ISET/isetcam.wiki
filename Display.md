
[Display tutorials and scripts](https://github.com/ISET/isetcam/wiki/Display-tutorials-and-scripts)

## Overview
ISETCam is designed to evaluate image system components and overall image processing quality. To measure the quality of an RGB image, it is essential to calculate how the image would appear on the physical display devices. After all, nobody looks directly at RGB values - these values are displayed and the eye responds to the spectral radiance distribution.  Hence, it is critical to have models of displays to achieve our goal of quantifying image systems quality.

<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/displayMCC.png" width="620" height="260">
</p>

ISETCam data structures and methods represent the physical properties of displays and use these to perform certain calculations, such as diplay gamut (displayCreate, displaySet/Get, displayWindow, and displayPlot). It is possible to convert from a display to a scene representation (spectral radiance) via the _sceneFromFile_ calculation. 

The display data and methods allow the user to incorporate the calibrated display models when evaluating image quality. When no display is explicitly defined, such as when we render the images in the scene, oi, and ip windows we use an implicit display color model: [sRGB](https://en.wikipedia.org/wiki/SRGB).  Explicit displays are typically used for image quality metrics, such as CIELAB and Spatial CIELAB.   We are aware, of course, that not many engineers follow this path.  They start with RGB and end with RGB. They don't pay attention to the physics of the display device or the viewing distance from the display device.  Oh well. The display is not part of the calculation for certain widely used metrics, such as SSIM.

