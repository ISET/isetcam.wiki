This page summarizes the **isetcam** programming conventions.  These conventions are also followed in the related projects (isetbio, isetlens, iset3d).  We are convinced that writing scripts that adhere to these conventions makes the code and analyses are much easier to understand.

More details are provided in the following pages and in the comments within the code.
***
## Names and documentation

* **Function names:** nounVerb, say sceneCreate.  That way scene<TAB> produces all the functions that are relevant to the scene object.  The other way, createScene, would mean we find all the create functions.  Less desirable.
* **Name space:**  most utilities are prepended by ie<>.  This has to do with the roots in image evaluation (imageval).
* **Function documentation:** We are evolving towards the [function documentation standards in isetbio](https://github.com/isetbio/isetbio/wiki/Documentation-&-Formatting). At present ```doc functionName``` generates useful help.
* **Validation:** We aim to produce a validation function for each new features.  See ieRunValidateAll.

## Data and function organization
**isetcam** is designed around a few Matlab structures that represent important data within the image acquisition pipeline: the _scene, optical image, sensor, image processor and display_. The **isetcam** programming style 
* creates these structures (e.g., sensorCreate)
* uses set/get functions to read and edit their properties (e.g., sensorGet)
* uses a plot function to visualize parameters (e.g., sensorPlot)
* uses a window function to bring up a graphical user interface (e.g. sensorWindow)
* and has a compute function to combine the structure with other parts of the pipeline (e.g. sensorCompute)

## Data management
We often create multiple versions of a structure, say two types of sensors, so that we can compare them. We maintain a very simple database in the global environment where you can store these objects.  You can add, get, or replace an object in the data base using the ```ieAddObject(), ieGetObject, ieReplaceObject``` functions.

## Visualization
There is a graphical user interface for visualizing the key structures.  We find these GUIs to be particularly helpful for debugging.  A quick look at a structure in the GUI can reveal many important details.

This simple example illustrates how the code feels
```
scene = sceneCreate('macbeth');    % Create a scene spectral radiance
scene = sceneSet(scene,'fov',1);   % Give it a small field of view
oi    = oiCreate('diffraction');   % Create some diffraction limited optics
oi    = oiCompute(oi,scene);       % Compute the spectral irradiance
ieAddObject(scene); sceneWindow;   % Add the scene and oi to the data management system
ieAddObject(oi); oiWindow;         % and visualize
```
<p align="center">
<img src="https://github.com/imageval/isetcam/wiki/images/oiSceneMCC.png" width="640" height="210">
</p>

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




## Historical note
The **isetcam** programming style was set in 2003, before Matlab had a set of tools for building and maintaining classes. Despite being based on structures, the style is like object-based programming.  The newer code in isetbio and isetlens and iset3d use Matlab classes.  At some point in time, someone may convert the structures in isetcam into Matlab classes. It wouldn't be hard - but it would take time and testing.

