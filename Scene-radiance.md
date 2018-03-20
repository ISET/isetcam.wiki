[Scene Scripts and tutorials](Scene-tutorials-and-scripts)

***

The isetcam _scene_ structure is a simplified description of the scene spectral radiance. A complete description represents  multiple parameters of the rays in every direction every point. For isetbio calculations only that arrive at the corneal surface are needed.  This information - sometimes called the plenoptic function and sometimes called the light field - includes the angle of the incident rays. 

The 3D scene rendering methods work with this full set of rays. But many scientific analyses use an even simpler representation:  we assume that each point in the scene send rays uniformly to all points in the pupil. In this case, we can describe the scene spectral radiance as a spectral power distribution at each visible point. The units of the scene radiance are q/s/sr/nm/m^2. The scene structure stores this simplified description:  the pointwise spectral radiance and the distance to each point. This simple scene representation is used for many of the calculations, such as stimuli presented on a display.

The sceneEye class and methods extend the isetbio calculations to more complex 3D scenes, including non-uniform emissions (bidirectional reflectance distribution functions) from each point and the plenoptic function.

## Scene data and methods

### sceneSet

### sceneGet

### scenePlot

### sceneWindow





