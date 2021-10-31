* This page summarizes **ISETCam** programming conventions; these are also followed in the related projects (ISETBio, ISETLens, ISET3d).  Writing scripts that adhere to these conventions makes the code and analyses much easier to understand.
* Our work flow treats **ISETCam** as a library (toolbox).  Specific projects rely on **ISETCam** functions.  During the course of these projects we sometimes make changes to **ISETCam** itself.
***

## Data and function organization
**ISETCam** is designed around a few Matlab structures that represent important data within the image acquisition pipeline: the _scene, optical image, sensor, image processor and display_. The **ISETCam** programming style uses
* **create** to initiate the main structures (e.g., sensorCreate)
* **set/get** to read and edit structure properties (e.g., sensorGet)
* **compute** to combine the structure with other parts of the pipeline (e.g. sensorCompute)
* **plot** to visualize parameters (e.g., sensorPlot)
* **window** functions to bring up a graphical user interface (e.g. sensorWindow)

## Function browser
This [link browses through the ISETCam functions](https://scarlet.stanford.edu/~brian/isetcam/manuals/index.html).  This is a dated overview.  We cannot always keep these pages up-to-date and the authoritative documentation is the open-source code itself.

## Names and documentation

* **Function names:** nounVerb, say ```sceneCreate```.  That way scene<TAB> produces all the functions that are relevant to the scene object.  The other way, createScene, would mean we find all the create functions.  Less desirable.
* **Name space:**  most utilities are prepended by ie<>, which has its roots in image evaluation (imageval). There are some functions that prepend 'vc'; which arises from an even earlier time when the project was called 'virtual camera'.
* **Documentation:** we are evolving towards the [function documentation standards in ISETbio](https://github.com/isetbio/isetbio/wiki/Documentation-&-Formatting). At present ```doc functionName``` generates useful help.
* **Validation:** we aim for a validation function to test each basic feature.  We execute ```ieRunValidateAll``` before a git push.  We are aiming to automate continuous integration.

## Data management
We often create multiple versions of a structure, say two types of sensors, so that we can compare them. We maintain a very simple database in the global environment where you can store these objects.  You can add, get, or replace an object in the data base using the ```ieAddObject(), ieGetObject(), ieReplaceObject()``` functions.

## Visualization
There is a graphical user interface for visualizing the key structures.  We find these GUIs to be particularly helpful for debugging.  A quick look at a structure in the GUI can reveal many important details.

This simple example illustrates how the code feels
```
scene = sceneCreate('macbeth');    % Create a scene spectral radiance
scene = sceneSet(scene,'fov',1);   % Give it a small field of view
oi    = oiCreate('diffraction');   % Create some diffraction limited optics
oi    = oiCompute(oi,scene);       % Compute the spectral irradiance
sceneWindow(scene);                % Add the scene or oi to the data management system
oiWindow(oi);                      % and visualize
ieAddObject(scene); sceneWindow;   % Explicitly add and show; ieReplaceObject() 
ieAddObject(oi); oiWindow;         % is another option.  Just calling sceneWindow or oiWindow
                                   % shows the currently selected object.
```
In this case the scene is very small (1 deg fov), so the sharp scene spectral radiance (left) is blurred by the lens into an optical image spectral irradiance (right).

<p align="center">
<img src="https://github.com/imageval/isetcam/wiki/images/oiSceneMCC.png" width="640" height="210">
</p>

## Plotting
In addition to viewing the image, there are many ways to plot values indicating true units. For example, to plot the spectral radiance along a horizontal line in the scene, you can use this code.

```
scene = sceneCreate('macbeth');     % Create a Macbeth color checker scene structure
sceneWindow(scene);                 % Add scene to database and visualize the scene in a window
rows  = sceneGet(scene,'rows');     % Plot the middle row  
scenePlot(scene,'hline radiance',[1,round(rows/2)]);   
```
<p align="center">
<img src="https://github.com/imageval/isetcam/wiki/images/sceneMCC.png" width="320" height="210">
<img src="https://github.com/imageval/isetcam/wiki/images/sceneRadiance.png" width="320" height="210">
</p>
One axis in the mesh (right) shows the spatial position (mm) and the second axis shows the wavelength (nm).  The height of the mesh shows the radiance (q/s/sr/nm/m^2).

### Scripts, Tutorials, and Validation functions
* Tutorials (t_<mainName>) teach about the code (```ieRunTutorialsAll```)
* Scripts (s_<mainName>) illustrate basic operations (```ieRunScriptsAll```)
* Validations (v_<mainName>) perform unit and regression tests (```ieRunValidationAll```)

## Historical note - Matlab classes
The **ISETCam** programming style was set in 2003, before Matlab had a set of tools for building and maintaining classes. Despite being based on structures, the style emulates object-based programming.  The newer code in **ISETBio**, **ISETLens**, **ISET3d**, and the Computational Photography toolbox in **ISETCam** was written later and uses Matlab classes.  Someone may convert the **ISETCam** structures into Matlab classes - it wouldn't be hard conceptually, but it would take time and testing.

