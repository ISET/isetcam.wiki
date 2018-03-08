This page summarizes the **isetcam** programming conventions.  These conventions are also followed in the related projects (isetbio, isetlens, iset3d).  More details are provided in the following pages and in the comments within the code.
***
## Variable and function naming

## Data representation
**isetcam** is structured around a few Matlab structures that represent important data within the image acquisition pipeline. These are the _scene, optical image, sensor, image processor and display_. The isetcam programming style creates these structures and uses set/get functions to read and edit their properties, a plot function to visualize parameters, a window function to bring up a graphical user interface, and a compute function to combine the structure with other parts of the pipeline. 

By using isetcam structures properly, the code and analysis are much easier to understand.
```
scene = sceneCreate('macbeth');      % Create a Macbeth color checker scene structure
ieAddObject(scene);  sceneWindow;    % Visualize the scene in a window

% Plot the spectral radiance of the middle row
rows  = sceneGet(scene,'rows');      
scenePlot(scene,'hline radiance',[1,round(rows/2)]);   
```
<p align="center">
<img src="https://github.com/imageval/isetcam/wiki/images/sceneMCC.png" width="320" height="210">
<img src="https://github.com/imageval/isetcam/wiki/images/sceneRadiance.png" width="320" height="210">
</p>

## Computation
As we work through the image processing pipeline, there is a computational method that converts between the different data representations.  For example, the scene radiance distribution is combined with the optics specification to create a sensor irradiance.  The computational code generally looks like this
```
scene = sceneCreate;
scene = sceneSet(scene,'fov',1);
oi    = oiCreate('diffraction');
oi    = oiCompute(oi,scene);
ieAddObject(scene); sceneWindow;   % Adds the scene and oi to the data management system
ieAddObject(oi); oiWindow;
```
<p align="center">
<img src="https://github.com/imageval/isetcam/wiki/images/oiSceneMCC.png" width="640" height="210">
</p>

## Data management

ieAddObject()

## Visualization

sceneWindow;


## Historical note
The **isetcam** programming style was set in 2003, before Matlab had a set of tools for building and maintaining classes. Despite being based on structures, the style is like object-based programming.  The newer code in isetbio and isetlens and iset3d use Matlab classes.  At some point in time, someone may convert the structures in isetcam into Matlab classes. It wouldn't be hard - but it would take time and testing.

