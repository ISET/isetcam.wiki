* [Sensor](Sensor)
* [Built-in sensor models](Sensor-models-built-in)

***

# Color filter arrays

Most ISETCam sensors place a **color filter array (CFA)** over the pixel
grid so that each pixel samples a different part of the spectrum (a Bayer
pattern is the most common example). The CFA pattern and the spectral
transmission of each filter are both part of the sensor structure and both
settable independently.

## Selecting a built-in pattern

The easiest way to get a CFA is to pick a named preset in `sensorCreate` —
see [Built-in sensor models](Sensor-models-built-in) for the full list of
Bayer, multi-channel, and vendor-calibrated options, for example:

```matlab
sensor = sensorCreate('bayer-rggb');
sensor = sensorCreate('bayer (cyym)');   % A CMY Bayer-style pattern
```

## Setting the pattern and filter spectra directly

The pattern layout and the filter transmission curves can also be set
independently with `sensorSet`:

```matlab
sensor = sensorSet(sensor,'cfa pattern', pattern);   % Filter-letter layout
sensor = sensorSet(sensor,'filter spectra', data);    % Transmission curves
sensor = sensorSet(sensor,'filter names', filterNames);
```

`ieReadColorFilter` reads transmission curves and filter names from a
calibration file, resampled to the sensor's wavelength sampling:

```matlab
wave = sensorGet(sensor,'wave');
fname = fullfile(isetRootPath,'data','sensor','colorfilters','nikon','NikonD100.mat');
[data,filterNames] = ieReadColorFilter(wave,fname);
sensor = sensorSet(sensor,'filter spectra',data);
sensor = sensorSet(sensor,'filter names',filterNames);
```

This is how a generic sensor is given the calibrated spectral quantum
efficiency of a real camera — see `t_sensorColorFilters` in
[Sensors and camera systems](Tutorials-Sensors-and-Camera-Systems) for a
complete, runnable version of this pattern.

Back to [Sensor](Sensor).
