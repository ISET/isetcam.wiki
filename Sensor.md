[Sensor Scripts and Tutorials](Sensor-tutorials-and-scripts)

***

## Overview
The first portion of ISETCam connects to computer graphics and modeling scene radiance. The second part connects to optics and modeling of the transformation of scene radiance to sensor irradiance.  

This is the third stage in the ISETCam system, in which we connect to the encoding of light by the image sensor. A sensor is comprised of multiple components, usually including some filters (e.g., IR filters), microlenses in front of the pixels, color filters in front of the photodetectors, and one or more photodetectors underneath the microlenses and filters. The ISETCam model groups the microlenses in the optics calculation. The IR filter, color filters, and photodetector parameters are part of the sensor model. The sensor model accounts for both the geometric and electrical properties of the sensor.

Like other fundamental ISETCam concepts, the sensor has basic functions (sensorCreate, sensorCompute, sensorSet/Get, sensorWindow, sensorPlot). A large number of sensor\<TAB\> functions are implemented for analyzing sensor properties along with [tutorials and scripts](Sensor-tutorials-and-scripts).

## CMOS sensor


## Critical sensor parameters

## Sensors with microlenses and ISET3d



## CCD sensor

## Camera

The camera object is a software convenience.  Do we break out a page here?

## Human models
For some years, we integrated human visual encoding by the retina into ISETCam.  But about 10 years ago, we (Dave Brainard, Joyce Farrell, and I) decided that the many specializations of the human encoding needed their own implementation.  In 2023-2024 we reorganized the code so that the right way to calculate for the human specializations is by using [ISETBio](https://github.com/ISETBIO/isetbio/wiki). The fundamental imaging computations remain in ISETCam. To experiment with the human visual system encoding, one must put both ISETCam and ISETBio on the Matlab path.  
