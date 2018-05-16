[Scene Scripts and tutorials](Scene-tutorials-and-scripts)

***

The isetcam _scene_ structure is a simplified description of the scene spectral radiance. The basic _scene_ describes the spectral radiance at a set of points at different distances, and each point is assumed to emit light uniformly in all of the directions that reach the camera aperture. We can describe such a scene spectral radiance by the spectral power distribution at each visible point, with units of quanta/s/sr/nm/m^2. A simple scene representation is useful for many of calculations, such as a scene with all points at a distance or a scene with mainly a planar surface (e.g., test chart). This approximation suffices for many simple scenes used in image quality metrics and camera evaluation, and many users never need more than this basic structure.

A more complete scene description represents multiple parameters of the rays in every direction every point (light field). To fully account for the scene depth **isetcam** calculations use the related [iset3d toolbox](https://github.com/isetcam/iset3d/wiki). This toolbox uses computer graphics to trace rays through a model of the camera optics. The 3D scene rendering methods in **iset3d** calculate this full set of rays so that the rendered image at the sensor correctly accounts for depth and related optics effects (e.g., depth of field). 

The [iset3d](https://github.com/isetcam/iset3d/wiki) methods also extend the calculations to non-uniform emissions (bidirectional reflectance distribution functions) from each point and even retroreflective materials. These methods can also be used to simulate light field cameras based on microlens arrays.

## Scene data and methods

### sceneSet

### sceneGet

### scenePlot

### sceneWindow

### sceneFromFile
ISETCAM can read a typical RGB image and then convert the data into a scene radiance structure.  The method for doing the conversion is `sceneFromFile`.  

It is impossible to create a true spectral radiance from an RGB image.  The idea in `sceneFromFile` is to create the spectral radiance that one would measure if (a) the RGB data are displayed on a monitor, and (b) the scene illumination is the monitor white point.



```
d = displayCreate('LCD-Apple');
meanLuminance = 100;
scene = sceneFromFile('eagle.jpg','rgb',meanLuminance,d);
ieAddObject(scene); sceneWindow;
```
<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/sceneFromFileWindow.png" width=512>
</p>

Renderings produced by two display models can differ substantially.  Here is a comparison, created by the code snippets below.
```
d = displayCreate('LCD-Apple'); meanLuminance = 100;
scene = sceneFromFile('eagle.jpg','rgb',meanLuminance,d);
rgb1 = sceneGet(scene,'rgb'); imshow(rgb1);

d = displayCreate('CRT-Dell');
scene = sceneFromFile('eagle.jpg','rgb',meanLuminance,d);
rgb2 = sceneGet(scene,'rgb'); imshow(rgb2);
```
<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/sceneFromFile-LCDApple.png" width=256>
<img src="https://github.com/iset/isetcam/wiki/images/sceneFromFile-CRTDell.png" width=256>
</p>






