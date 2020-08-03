[Scripts for optical image and optics](OI-tutorials-and-scripts)

***
## OI fundamentals

ISETCam uses the term **_optical image_** to describe the the light that has passed through the optics and is incident at the sensor surface. This light is also known as the irradiance at the sensor surface. We use the letters 'oi*' to begin the name of many functions that operate on the optical image. 
This includes the basic functions oiCreate, oiSet/Get, oiCompute, oiWindow, and oiPlot. 

For example, these lines of code create a scene, an optical image, and then compute the irradiance and show it in a window.

```
scene = sceneCreate;
oi = oiCreate;
oi = oiCompute(oi,scene);
oiWindow(oi);
```
<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/oiWindowMCC.png" width="376" height="308">
</p>


Typing 'oi<TAB>' into the Matlab command prompt will bring up a large number of functions. You can find a large number of scripts and tutorials that compute, plot and derive metrics from the optical image by looking for matlab scripts with 's_oi*' or 't_oi*'.

Whereas the scene spectral radiance is described in units of photons/sec/sr/nm/m^2, the optical image spectral irradiance is defined in terms of photons/sec/nm/m^2.  The relationship between the radiance and irradiance images is defined by the properties of the optics.  The optics structure is represented as a slot within the optical image structure.  

```
oi.optics

ans = 

  struct with fields:

             type: 'optics'
             name: 'standard (1/4-inch)'
            model: 'diffractionlimited'
          fNumber: 4
      focalLength: 0.0039
              OTF: [1×1 struct]
    transmittance: [1×1 struct]
          offaxis: 'cos4th'
       vignetting: 0
           cos4th: [1×1 struct]
```

To access the parameters of the optics, you can use oiGet('optics PARAM'), such as

```
>> oiGet(oi,'optics f number')

ans =

     4
```
The [link at the top of the page and this one](OI-tutorials-and-scripts) take you to a page of scripts and tutorials that show many calculations of the optical image.

## Types of optics
