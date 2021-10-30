**We implemented the new appdesigner windows (e.g., sceneWindow, oiWindow, etc.) in Matlab 2020a/b, and have also run them with Matlab 2021a/b**
**Mathworks introduced changes so that Matlab 2019b will not run the latest versions of ISETcam correctly.  Please update if you can. Sorry.**

***

Download from [the ISETcam github repository](https://github.com/imageval/isetcam). 
Add the isetcam folder and sub-folders to your Matlab path.
ISETcam uses methods from the following Matlab toolboxes

* [Image Processing Toolbox](http://www.mathworks.com/products/image/)
* [Signal Processing Toolbox](http://www.mathworks.com/products/signal/)
* [Statistics and Machine Learning Toolbox](https://www.mathworks.com/products/statistics/)
* [Optionally, evaluating camera designs with neural networks uses the Deep Learning Toolbox by default](https://www.mathworks.com/products/deep-learning.html)

Not every function (or even project) depends on all of these toolboxes.  The image processing toolbox and signal processing toolbox are both used often; the statistics toolbox less often.

## Installation options

Using _git clone_ to download the repository on your machine is a simple way to install the toolbox and stay up-to-date. You can use _git pull_ the repository to stay up-to-date as we fix bugs and add new computations. If you find errors we should fix, or you wish to add a new function, you can make a git pull request.

Downloading a zipped copy of the distribution (see Download ZIP button on gitHub page) is a second way to obtain the code. This approach makes it harder to stay coordinated as the code evolves. 

If you are comfortable with git, and you want to develop extensively, you might fork the repository.  You can still pull from our repository to stay in sync with our developing code, and when you have suggestions about changes you can submit pull requests.

## Related toolboxes
* [ISET3d toolbox](https://github.com/iset/iset3d/wiki).  Used to create 3D scenes.  This toolbox requires that you install [docker](https://github.com/iset/iset3d/wiki/Installation).
* [ISETcloud toolbox](https://github.com/iset/isetcloud/wiki).  Interface to Google Cloud Platform for running multiple 3D renderings and for machine-learning.
* [ISETlens toolbox](https://github.com/iset/isetlens/wiki).  Think about optics; analyze simple lens, create point spread functions.
* [ISETL3 toolbox](https://github.com/iset/isetL3/wiki).  An implementation of the L3 methods for learning image processing pipelines. [See patent and licensing information](https://github.com/ISET/isetL3/blob/master/README.md).
* [ISETbio toolbox](https://github.com/isetbio/isetbio/wiki).  Parallel toolbox designed to model the human eye. Differs in many ways, but shares certain features.
* [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki). Used to access data stored on our Cloud storage (AWS).
* [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox/wiki). Needed to run the validation code, which downloads validation data from the Cloud site.
* [ExampleTestToolbox](https://github.com/isetbio/ExampleTestToolbox).  Lists or runs examples that are embedded in the code
