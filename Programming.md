There are a few general rules that we follow in isetcam and the related projects (isetbio, isetlens, iset3d).  This page summarizes these ideas.

## Data representation

ISETCAM is structured around a few key structures that represent important data within the image acquisition pipeline. These are the _scene, optical image, sensor, image processor and display_. The ISETCAM programming style creates these structures and use set/get functions to read and write their properties. There is also a plot function to help visualize parameters. By using isetcam structures properly, the code and analysis are much easier to understand.
```
scene = sceneCreate('macbeth');      % Create a Macbeth color checker scene
ieAddObject(scene);  sceneWindow;    % Visualize the scene in a window

scene = sceneSet(scene,'fov',10);    % Set field of view to 10 deg
rows  = sceneGet(scene,'rows');      % How many rows in this scene?

% Plot the radiance along a middle row
scenePlot(scene,'hline radiance',[1,round(rows/2)]);   
```
<p align="center">
<img src="https://github.com/imageval/isetcam/wiki/images/sceneMCC.png" width="288" height="192">
<img src="https://github.com/imageval/isetcam/wiki/images/sceneRadiance.png" width="288" height="192">
</p>

Many of you will recognize this style as object-based programming.  The **isetcam** programming style was set in 2003, before Matlab had a set of tools for building and maintaining classes. Despite being based on structures, rather than classes, the general principles are the same. For each object there are three fundamental operations: Create, set parameters, and get object parameters. The newer code in portions of isetbio and isetlens and iset3d use Matlab classes.

## Computation
As we work through the image processing pipeline, there is a computational method that converts between the different data representations.  For example, the scene radiance distribution is combined with the optics specification to create a sensor irradiance.  The computational code generally looks like this
```
scene = sceneCreate;
oi    = oiCreate('diffraction');
oi    = oiCompute(oi,scene);
```
This might be followed by
```
sensor = sensorCreate;
sensor = sensorCompute(sensor,oi);
```
## Data management

ieAddObject()

## Visualization

sceneWindow;


