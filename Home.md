# ISETCam

The Image Systems Engineering Toolbox for Cameras models complete imaging
systems in physical units. It lets you connect the light in a scene to optics,
sensors, computation, and a displayed image—so you can ask not only whether a
camera works, but why.

<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/ISETCAM-1.png" width="576" height="192" alt="ISETCam imaging pipeline">
</p>


**New to ISETCam? Start with [Getting Started](Getting-Started).**

## Why image systems engineering?

Cameras bring together light, lenses, electronics, algorithms, perception,
and inference. That combination matters in consumer imaging, medicine,
robotics, automotive systems, and scientific measurement. ISETCam provides a
place to make the assumptions explicit, compute their consequences, and learn
how the parts of an image system interact.

## What can ISETCam compute?

ISETCam follows the physical and computational pipeline:

```text
scene radiance -> optical image -> sensor -> image processing -> display
```

Explore [scene radiance](Scene-radiance),
[optical images](OI-(optical-image)), [sensors](Sensor),
[image processing](Image-processing), and [displays](Display).

ISETCam also provides an integrated data foundation for these calculations:
the repository includes device and calibration data for displays, lenses,
optics, sensors, color filters, illuminants, and test targets. Its data tools
also access spectral, multispectral, hyperspectral, and HDR scene collections
in the Stanford Digital Repository. These resources work with the same ISETCam
representations and computations as data you provide yourself; see
[Spectral Scene Database](Spectral-scene-database) for the current collection.

## Real units matter

ISETCam keeps the quantities that connect a camera to the world—spectral scene
radiance, optical-image irradiance, and sensor photoelectrons and voltages—in
physical units. This makes it possible to reason about changes in illumination,
scene distance, field of view, aperture, exposure, pixel design, and
processing choices. By comparing simulations with lab measurements, you can
connect a camera model to a real device and real device components.

<p align="center">
<a href="https://www.youtube.com/watch?v=KOO5S4vxi0o">
<img src="goto-11-a.png" width="300" alt="These go to eleven — watch the Real Units Matter video">
</a>
<br>
<a href="https://www.youtube.com/watch?v=KOO5S4vxi0o">Watch “Real units matter” — this one goes to eleven.</a>
</p>

Simulations that capture the physical device parameters, usually called a 'digital twin',
are particularly helpful for system design and component selection.

## Learn the ideas and use the software

The evolving online [Foundations of Image Systems Engineering](https://wandell.github.io/FISE-git/)
(FISE) resource is a conceptual companion to ISETCam. Use it to develop the
scientific picture, then use this wiki's tutorials and examples to run and
adapt the software. FISE is a work in progress; the ISETCam source repository
is the authority for current runnable workflows.

## A foundation for the ISET ecosystem

ISETCam is a required MATLAB-path dependency for both
[ISET3D](https://github.com/ISET/iset3d/wiki), which adds physics-based 3D
rendering, and [ISETBio](https://github.com/ISETBIO/isetbio/wiki), which adds
models of human visual encoding. General scene, optical-image, sensor,
image-processing, display, color, and metric guidance belongs here; the
specialized 3D and biological workflows belong in those projects.

## Open, reproducible image science

ISETCam is open source so that image-system results can be inspected,
reproduced, taught, and extended. It grew from ImageVal work and Stanford
teaching; read [History](History) for that story, contributors, and detailed
citation guidance.

If ISETCam contributes to published work, cite the repository and an
appropriate foundational or validation paper. A suggested validation reference
is Lyu, Goossens, Wandell, and Farrell,
[“Validation of Physics-Based Image Systems Simulation With 3-D Scenes”](https://stanford.edu/~wandell/data/papers/2022-CornellBoxValidation-Lyu.pdf),
*IEEE Sensors* 22(20) (2022). See [History](History) for additional
references.
