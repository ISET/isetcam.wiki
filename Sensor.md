[Sensor Scripts and Tutorials](Sensor-tutorials-and-scripts)

***

## Overview
The first portion of ISETCam connects to computer graphics and modeling scene radiance. The second part connects to optics and modeling of the transformation of scene radiance to sensor irradiance.  

This is the third stage in the ISETCam system, in which we connect to the encoding of light by the image sensor. A sensor is comprised of multiple components, usually including some filters (e.g., IR filters), microlenses in front of the pixels, color filters in front of the photodetectors, and one or more photodetectors underneath the microlenses and filters. The ISETCam model groups the microlenses in the optics calculation. The IR filter, color filters, and photodetector parameters are part of the sensor model. The sensor model accounts for both the geometric and electrical properties of the sensor.

Like other fundamental ISETCam concepts, the sensor has basic functions (sensorCreate, sensorCompute, sensorSet/Get, sensorWindow, sensorPlot). A large number of sensor\<TAB\> functions are implemented for analyzing sensor properties along with [tutorials and scripts](Sensor-tutorials-and-scripts).

## Sensor overview

## Sensor model
To dive deeper into the sensor structure and its computations, visit the [Sensor model](Sensor-Model) page.

## Human visual system

For many years, we also modeled human visual encoding using portions and specialization in ISETCam.  Around 2015, Dave Brainard, Joyce Farrell, and Brian Wandell decided that the many specializations of the human encoding needed their own implementation. Until about 2023, we maintained parallel repositories for ISETCam and ISETBio.

In 2023-2024 we refactored the code in the two repositories, making ISETCam the base and ISETBio a specialization that built on ISETCam. These days the way we calculate for the human specializations is by using [ISETBio](https://github.com/ISETBIO/isetbio/wiki) and including both ISETCam and ISETBio on the Matlab path.
