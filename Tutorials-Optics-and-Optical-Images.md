# Optics and optical images

Tutorials on optical image formation: how scene radiance becomes the
irradiance arriving at the sensor. See
**[Optics and Optical Images](Optics-and-Optical-Images)** for the conceptual page and
**[Tutorials](Tutorials)** for the full topic index.

### Optical image basics

* **[t_oiIntroduction](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiIntroduction.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiIntroduction.m))
  Introduces the optical image object and its relationship to the scene.

* **[t_oiRadiance2Irradiance](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiRadiance2Irradiance.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiRadiance2Irradiance.m))
  Shows how `oiCompute` converts scene radiance into optical-image
  irradiance.

* **[t_oiPrinciples](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiPrinciples.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiPrinciples.m))
  Illustrates the principles behind the optics calculations that produce the
  optical image.

### Wavefront and diffraction

* **[t_wvfOverview](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfOverview.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfOverview.m))
  Introduces the wavefront representation of a shift-invariant optical
  system and its relationship to the point spread function.

* **[t_wvfZernike](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfZernike.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfZernike.m))
  Explains the Zernike polynomial parameters used to describe wavefront
  aberrations.

* **[t_wvfMTF](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfMTF.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfMTF.m))
  Computes the modulation transfer function (MTF) and point spread function
  (PSF) from a wavefront, including the effect of defocus.

* **[t_opticsAiryDisk](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsAiryDisk.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsAiryDisk.m))
  Computes the Airy disk, the diffraction-limited blur of a circular
  aperture.

### Ray trace and image-plane effects

* **[t_oiRTCompute](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiRTCompute.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiRTCompute.m))
  Runs a ray-trace optics calculation using multi-element lens data.

* **[t_opticsFresnel](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsFresnel.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsFresnel.m))
  Calculates Fresnel reflectance and transmission at an optical interface.

* **[t_opticsBarrelDistortion](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsBarrelDistortion.html)** ([source](https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsBarrelDistortion.m))
  Demonstrates removing barrel distortion from an image.

For depth-dependent effects (defocus, bokeh, light fields) and
multi-element lens prescriptions beyond the planar-scene models above, see
[ISET3D](https://github.com/ISET/iset3d/wiki).

## Next

* [Sensors and camera systems](Tutorials-Sensors-and-Camera-Systems)
* [Image processing, color, metrics, and displays](Tutorials-Image-Processing-Color-Metrics-and-Displays)
