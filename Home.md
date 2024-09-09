The Image Systems Engineering Toolbox for Cameras (**ISETCam**) is a Matlab toolbox used to design and evaluate imaging systems. ISETCam is implemented as an integrated suite of Matlab scripts, functions, and data structures that focus on modeling scene spectral radiance, optics, and image sensors.  The software is designed to:

* Represent quantitative radiometric properties of scenes and illuminants 
* Model image formation through optical elements such as microlens arrays and camera lenses
* Characterize the sensitivity and noise of sensors, including spatial and spectral sampling of color filter arrays (CFAs)
* Implement image processing algorithms
* Calculate a calibrated (radiometric) representation of the rendered image
* Throughout the simulations [real units matter](https://www.youtube.com/watch?v=KOO5S4vxi0o)

<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/ISETCAM-1.png" width="576" height="192">
</p>

We originally sold ISETCam through **ImageVal Consulting**, and also shared it freely with many academic colleagues -- including labs around the world and students who took our Stanford course on [Image Systems Engineering](https://online.stanford.edu/courses/psych221-image-systems-engineering). Many of our colleagues are using the software in innovative ways, integrating ISETCam with quantitative computer graphics (PBRT, [ISET3d](https://github.com/ISET/iset3d-tiny/wiki)), AR/VR design, machine learning applications for rendering ([isethdrsensor](https://github.com/ISET/isethdrsensor)), modeling human vision [ISETBio](https://github.com/ISETBIO/isetbio/wiki), and automotive sensor design ([ISETAuto](https://github.com/ISET/isetauto/wiki)). There are many repositories describing research papers in the [ISET](https://github.com/ISET) and [ISETBio](https://github.com/ISETBIO) organizations on GitHub.

At the time we open sourced the code, ISET had over 500 registered users who are working in more than 80 companies, 9 research institutes, and 65 universities in 24 different countries. As the usage increased, we decided that keeping ISET commercial would slow progress in developing innovative imaging systems for new applications in consumer, medical and industrial imaging.  This perception was reinforced by our experience with the [ISETBIO project](https://github.com/isetbio/isetbio/wiki), an effort that built on ISETCam to model the biology of the human visual system. 

By creating this open ISETCam repository, which includes the code that pertains to sensor and display models, we hope to support engineering reproducibility, provide educational tools for people entering the field, and speed progress in the exciting field of image systems engineering.


Joyce Farrell and Brian Wandell

## Download notes

* In May, 2024, we completed the refactoring of ISETCam/ISETBio. As of this time, the main branch of ISETBio depends on having the main branch of ISETCam on your Matlab path. (We also renamed the default branch to 'main' from 'master' to be compliant with GitHub's new defaults.)  As part of this merge, we validated the tutorials, numerical validations, scripts, and and examples in ISETCam. Locally, we have been running with this approach for more than six months; the system appears stable and accurate.

* In July 2023, we started to put scripts for quantitative validation of ISETCam into a separate repository (isetvalidate).  There are many such validations, and we consider them very important. Updates to the validations, however, should not interfere with the core ISETCam library itself.  Also, moving the validation into a separate repository allows us to develop additional validation tools that can apply to related repositories (e.g., ISETBio, ISET3D, ISETLens ...).  There will be a short time where the world is a bit shaky, but by September we expect that anyone wanting the validation scripts for ISETCam (or ISETBio) will need to download ISETValidate.

* As of September 2020 and the Matlab 2020a release, we are dividing the ISETCam downloads into distinct branches.  The reason for this is largely because recent Mathworks developments required that we re-write the different windows with their 'appdesigner' framework, replacing the deprecated 'guide' framework.  Mathworks has urged us to shift away from 'guide' and we are doing so.  However, the 'appdesigner' windows are not supported in 3-year old Matlab versions.

* The **'master'** branch is the current stable release that is tested using v_ISET, ieRunValidateAll, and ieRunScriptsAll.  The GUI in this branch was updated to appdesigner in September, 2020.
* The **'dev'** branch, and various offshoots of that, is where we do our development.

The core computations are the same in these branches and the differences are mainly confined to the CS framework and new features.

## How to cite this work

If you use this toolbox in your published work, please cite this repository and at least one of the articles below.  We list them in order of preference:

* [A simulation tool for evaluating digital camera image quality](http://scarlet.stanford.edu/~brian/papers/pdc/SPIE-2004-Simulator-5294-17.pdf) (2004).  J. E. Farrell, F. Xiao, P. Catrysse, B. Wandell . Proc. SPIE vol. 5294, p. 124-131, Image Quality and System Performance, Miyake and Rasmussen (Eds). January 2004

* [Digital camera simulation](http://scarlet.stanford.edu/~brian/papers/pdc/2012-DCS-OSA-Farrell.pdf) (2012). J. E. Farrell, P. B. Catrysse, B.A. Wandell . Applied Optics Vol. 51 , Iss. 4, pp. A80–A90

* [Image Systems Simulation](http://scarlet.stanford.edu/~brian/papers/pdc/2014-ISE-Farrell-Kriss.pdf) (2015). J.E. Farrell and B.A. Wandell Handbook of Digital Imaging (Edited by Kriss). Chapter 8. ISBN: 978-0-470-51059-9
