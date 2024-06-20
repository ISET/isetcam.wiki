
[Display tutorials and scripts](https://github.com/ISET/isetcam/wiki/Display-tutorials-and-scripts)

## Overview
ISETCam has tools to evaluate image system components and overall image processing quality. To measure the quality of an RGB image, it is essential to calculate how the image would appear on a display device. After all, nobody looks directly at RGB values - they are always displayed and the eye responds to the spectral radiance distribution.  Hence, the display model must be part of simulation. 

<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/displayMCC.png" width="620" height="260">
</p>

ISETCam data structures and methods represent the physical properties of displays and use these to perform certain calculations, such as diplay gamut (displayCreate, displaySet/Get, displayWindow, and displayPlot). It is possible to convert from a display to a scene representation (spectral radiance) via the _sceneFromFile_ calculation. 

The display data and methods allow the user to incorporate the calibrated display models when evaluating image quality. When no display is explicitly defined, such as when we render the images in the scene, oi, and ip windows we use an implicit display color model: [sRGB](https://en.wikipedia.org/wiki/SRGB).  Explicit displays are typically used for image quality metrics, such as CIELAB and Spatial CIELAB.   We are aware, of course, that not many engineers follow this path, and the only use RGB values without accounting for factors such as the physics of the display device or the viewing distance from the display device.  This is true, for example, of SSIM which is only a luminance metric in any event.

