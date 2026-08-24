* [Core Pipeline overview](Core-Pipeline)
* [Optics and optical image tutorials](Tutorials-Optics-and-Optical-Images)
* [Ray trace optics](Optics-raytrace)
* [Wavefront and PSF representations](ISETCam-PSF-representations)
* [Light field](Lightfield)
* [Zemax and Code V lens import](Zemax-and-Code-V)

***

## What the optical image represents

ISETCam uses the term **optical image** (`oi`) for the light that has
passed through the optics and arrives at the sensor surface — the
**spectral irradiance** at that surface. Where scene radiance is measured
in photons/sec/sr/nm/m², optical image irradiance is measured in
**photons/sec/nm/m²** (the steradian term drops out because the light has
already been collected by the aperture). The `oi*` functions operate on
this structure: `oiCreate`, `oiSet`/`oiGet`, `oiCompute`, `oiWindow`, and
`oiPlot`.

## Where the optical image fits in the pipeline

```text
Scene (radiance) --oiCompute--> Optical Image (irradiance) --sensorCompute--> Sensor --ipCompute--> Image Processor --> Display
```

`oiCompute` takes a scene and an optics model and produces the optical
image:

```matlab
scene = sceneCreate;
oi    = oiCreate('wvf');
oi    = oiCompute(oi,scene);
oiWindow(oi);
```

<p align="center">
<img width="512" alt="oiWindowMCC" src="https://github.com/ISET/isetcam/assets/1837145/16a44a41-ff5e-45b2-8f70-29a36013e859">
</p>

Typing `oi<TAB>` at the MATLAB prompt lists the full set of optical-image
functions. The image shown in `oiWindow` is an sRGB rendering computed from
the spectral irradiance (via `ieXYZFromPhotons` and then `xyz2srgb`), not
the underlying data itself — you can inspect the spectral data directly,
for example plotting the irradiance along one row:

```matlab
oiPlot(oi,'irradiance hline',[1 63]);
```

<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/oiWindowSpectral.png" width="660" height="220">
</p>

## The optics structure

The `oi` structure carries an `optics` sub-structure that describes the
imaging lens:

```matlab
>> oi.optics

ans =

  struct with fields:

             type: 'optics'
             name: 'wvf'
          offaxis: 'cos4th'
       vignetting: 0
              wvf: [1x1 struct]
            model: 'shiftinvariant'
          fNumber: 4.0000
      focalLength: 0.0039
              OTF: [1x1 struct]
    transmittance: [1x1 struct]
           cos4th: [1x1 struct]

>> oiGet(oi,'optics f number')

ans =

     4
```

## Two optical models

ISETCam includes two optical models, both designed for **planar scenes**
(objects at a roughly uniform distance, or far away). For depth-dependent
effects, see [Boundaries](#boundaries-when-you-need-more-than-a-planar-scene)
below.

### Shift-invariant optics (wavefront aberrations)

The default and most commonly used model treats the optics as
**shift-invariant**: the point spread function (PSF) is the same across the
visual field, though it varies with wavelength. `oiCreate('wvf')` (or the
default `oiCreate`) builds this model. The PSF is not stored directly;
ISETCam stores the wavefront aberration as **Zernike polynomial**
coefficients (defocus, coma, astigmatism, and so on) and computes the PSF
from them on the fly inside `oiCompute`, at the spatial sampling resolution
the current scene requires. See
[Wavefront and PSF representations](ISETCam-PSF-representations) for why
ISETCam moved to this representation and how the computation works.

**Diffraction-limited optics** is the important special case of an
aberration-free wavefront (all Zernike coefficients zero). ISETCam computes
this two ways: by setting the wavefront to all zeros, or with the closed-form
diffraction-limited point spread formula (the **Airy disk**), which depends
only on the lens f-number. The two methods agree almost exactly; the
closed-form version is retained mainly because it is fast, though it is
very slightly less accurate for high-dynamic-range scenes with flare (see
[isethdrsensor](https://github.com/iset/isethdrsensor/wiki)). `oiCreate`
with no arguments, or `oiCreate('diffraction limited')`, builds this model
directly.

### Shift-variant optics (ray trace)

The second model allows the PSF to vary with both wavelength and position
in the visual field (field height) — a **ray trace** calculation, together
with the lens's geometric distortion. The data for this model are extracted
from a lens-design program such as Zemax or Code V; see
[Zemax and Code V lens import](Zemax-and-Code-V). See
[Ray trace optics](Optics-raytrace) for the calculation itself.

## Recommended tutorials and examples

* [Optics and optical images](Tutorials-Optics-and-Optical-Images) — optical
  image and wavefront tutorials, including `t_oiIntroduction` and
  `t_wvfOverview`.
* [Examples](Examples) — `s_opticsMicrolens` models the microlens array
  above a sensor, a practical camera-design calculation that builds on the
  optical image.

## Related FISE concepts

The online [Foundations of Image Systems Engineering](https://wandell.github.io/FISE-git/)
(FISE) develops optical image formation, diffraction, and wavefront optics
as conceptual background.

## Boundaries: when you need more than a planar scene

The models above only describe optical image formation for a **planar**
scene. For three-dimensional effects — depth of field, bokeh, occlusion,
complex multi-element lenses — ISETCam's two-dimensional models are not
enough. [ISET3D](https://github.com/ISET/iset3d/wiki) takes 3D graphics
models and multi-element lens prescriptions as input and uses physically
based ray tracing (PBRT) to compute the spectral irradiance at the sensor,
correctly handling occlusion and depth of field. It can also place
microlenses at the sensor surface to model dual-pixel autofocus and light
field cameras — see [Light field](Lightfield). When ISET3D returns a result
for a real lens model, the result is an ISETCam **optical image**
structure, usable by the rest of the ISETCam pipeline exactly like one
computed by `oiCompute`.
