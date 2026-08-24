* [Optics and Optical Images](Optics-and-Optical-Images)
* [Ray trace optics](Optics-raytrace)

***

# Importing Zemax and Code V lens data

ISETCam's [ray trace optics model](Optics-raytrace) needs, as input, the
geometric distortion, relative illumination, and a set of point spread
functions (as a function of wavelength and field height) extracted from a
lens design program. We have macros for extracting this information from
both **Zemax (OpticStudio)** and **Code V**.

This material is from Xin-Yi Pan and Zhenyi Liu; see their
[GitHub repository](https://github.com/PXY2202/mlp-tiny) for the scripts.
The summary below is drawn from their Psych 276 write-up, also in that
repository. Reach out to Pan or Zhenyi for more help with these tools.

<img width="716" alt="Zemax/Code V to ISETCam/ISET3D lens conversion diagram" src="https://github.com/user-attachments/assets/13773331-67ed-4b9d-b236-7e536ed952b9">

The following sections are not yet written up here; see the linked
repository for the current scripts and its write-up in the meantime.

## ISETCam: making the geometric distortion and PSF functions

_Not yet written._

## ISET3D: making the JSON lens file

_Not yet written._

## Inverse: moving an ISET3D lens file into Zemax

_Not yet written._

## Validation

We have validated that ISETCam's import of Zemax-derived data produces a
rendered image that matches the one calculated directly in Zemax. A
similar macro and validation exist for Code V.

Back to [Optics and Optical Images](Optics-and-Optical-Images).
