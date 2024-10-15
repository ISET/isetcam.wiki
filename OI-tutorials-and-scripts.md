These tutorials and scripts are part of the standard ISETCam distribution.  We routinely check them with ieValidate.  Over time, we hope to simplify the tutorials, make them look nicer as HTML files, and integrate these examples with online books: Foundations of Image Systems Engineering and/or Foundations of Vision.

# Tutorials
[sensorAliasing](https://htmlpreview.github.io/?https://github.com/ISET/psych221/blob/master/slides/slidesSensorAliasing.html)

### Optical image and wavefront optics
  * [t_oiIntroduction](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiIntroduction.html) Introduction to the optical image object
  * [t_oiRadiance2Irradiance](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiRadiance2Irradiance.html) Using the oiCompute function


### Wavefront aberrations
  * [t_oiPrinciples](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiPrinciples.html) Illustrating principles of the optics calculations
  * [t_wvfOverview](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfOverview.html) Wavefront calculations
  * [t_wvfZernike](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfZernike.html) Wavefront parameters explained
  * [t_wvfMTF](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_wvfMTF.html) Wavefront and MTF calculations, including defocus


### Ray trace model
  * [t_oiRTCompute](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/oi/t_oiRTCompute.html)

## Example calculations
  * [t_opticsAiryDisk](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsAiryDisk.html) Diffraction limited blur of a circular aperture (Airy)
  * [t_opticsFresnel](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsFresnel.html) Calculate expected Fresnel reflectance and transmission
  * [t_opticsBarrelDistortion](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/main/tutorials/optics/t_opticsBarrelDistortion.html) Barrel distortion removal.

# Scripts

### Blur
  * [s_opticsCoC](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsCoC.html) The circle of confusion
  * [s_opticsDefocusDisplacement](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsDefocusDisplacement.html) Displacement of the image plane to produce defocus
  * [s_opticsDepthDefocus ](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsDepthDefocus.html) Depth of field and defocus
  * [s_opticsMicrolens ](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsMicrolens.html) The microlens object and window
  * [s_opticsDefocusWVF](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsDefocusWVF.html) Wavefront defocus calculations
  * [s_opticsDefocusScene ](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsDefocusScene.html) Defocusing a scene
  * [s_wvfAstigmatism](https://stanford.edu/~wandell/data/isetcam/optics/t_wvfAstigmatism.html) Wavefront calculations of astigmatism

### Diffraction
  * [s_opticsDLPsf](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsDLPsf.html)  Diffraction limited point spread function calculations
  * [s_opticsSIIdeal](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsSIIdeal.html) Create shift-invariant optics model with no blurring (ideal) and compare to diffraction

### Shift invariant
  * [s_opticsSIExamples](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsSIExamples.html) Shift-invariant optics examples
  * [s_opticsGaussianPSF ](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsGaussianPSF.html) The shift-invariant optics model for spatial blurring

## Ray Trace
  * [s_opticsRTGridLines](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsRTGridLines.html) The ray trace optical model illustrated
  * [s_opticsRTPSF](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsRTPSF.html) The ray trace point spread function (PSF)
  * [s_opticsRTPSFView](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsRTPSFView.html) Calculating with the ray trace model (synthetic) 
  * [s_opticsRTSynthetic](https://stanford.edu/~wandell/data/isetcam/optics/s_opticsRTSynthetic.html) Ray trace optics model based on synthetic PSFs

## Deprecated

### Diffraction limited model
  * [t_opticsDiffraction](https://stanford.edu/~wandell/data/isetcam/optics/t_opticsDiffraction.html) Illustrate diffraction calculations
  * [t_opticsPSFPlot](https://stanford.edu/~wandell/data/isetcam/optics/t_opticsPSFPlot.html) Point spread function (PSF) plots
 
### Wavefront
  * [t_wvfPlot](https://stanford.edu/~wandell/data/isetcam/optics/t_wvfPlot.html)  Using the wvfPlot function
  * [t_wvfZernikeSet](https://stanford.edu/~wandell/data/isetcam/optics/t_wvfZernikeSet.html) Wavefront aberrations and the Zernike polynomial