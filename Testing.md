# Testing

ISETCam's automated tests help contributors check a focused change before
sharing it. They are developer tools, not a prerequisite for installing or
using ISETCam. Start MATLAB with ISETCam on the path, use a clean session for
tutorial or sample tests, and begin with the smallest relevant check.

## Test levels

| Change | First check | Broader check |
| --- | --- | --- |
| A function or object component | The nearby `_tests_` runner, such as `sceneUnitTest` | `ieUnitTest` |
| A tutorial in `tutorials/` | `ieTutorialTest('selection', 't_name')` | `ieTutorialTest` |
| A sample in `samples/` | `ieSampleTest('selection', 's_name')` | `ieSampleTest` |

`ieUnitTest` discovers and runs the function-based MATLAB tests in ISETCam's
colocated `_tests_` directories. Area runners, including `sceneUnitTest`,
`sensorUnitTest`, `opticsUnitTest`, and `displayUnitTest`, are useful while
developing because they limit the check to one component.

```matlab
% Run the focused tests for a scene change.
results = sceneUnitTest;

% Run all ISETCam unit tests before a substantial shared change.
results = ieUnitTest;
```

The [unit-test runner](https://github.com/ISET/isetcam/blob/main/validate/ieUnitTest.m)
returns a MATLAB `TestResult` array and prints a summary.

## Tutorial and sample smoke tests

A "sample" is a code sample: a standalone `s_*.m` program in `samples/`.
That directory was called `examples/`, and its runner `ieExampleTest`, until
December 2026; those names no longer exist. "Example" now refers only to the
runnable code blocks under an `Examples:` comment inside a source file,
which these runners do not execute.

Tutorials (`t_*.m`) and samples (`s_*.m`) are executable teaching and
workflow material. Their runners reset ISETCam state between scripts, so a
script must not depend on objects or variables left by an earlier one.

```matlab
% Check one tutorial or one sample while editing it.
tutorialRun = ieTutorialTest('selection', 't_cameraIntroduction');
sampleRun  = ieSampleTest('selection', 's_metricsSPD');

% Run every tutorial or sample.
tutorialRun = ieTutorialTest;
sampleRun  = ieSampleTest;

% Start at a named tutorial and continue through the path-sorted suite.
tutorialRun = ieTutorialTest('start', 't_cameraIntroduction');
```

`'selection'` accepts a script stem, filename, path relative to the tutorial
or sample directory, or full path. Use `'start'` after correcting a failure
in a long suite; it begins a new run rather than resuming an old one.

### Core and full runs

The runners have two modes. Core mode, the default, runs every script except
those marked as too slow or heavy for routine use. Full mode runs those as
well:

```matlab
tutorialRun = ieTutorialTest('mode', 'full');
sampleRun  = ieSampleTest('mode', 'full', 'start', 's_metricsSPD');
```

`'mode'` can be combined with `'selection'` or `'start'`. See
[Scripts that run only in full mode](#scripts-that-run-only-in-full-mode)
for how a script is marked.

### Figure windows

A whole-suite or `'start'` run does not open any figure or ISETCam app
window, so you can keep working while it runs. The scripts execute in a
second MATLAB process started with `-noFigureWindows`. Its output appears in
your command window and the run record is returned as usual. Starting the
second process adds some seconds to the run.

A `'selection'` run executes the script in your own session with its figures
showing, since you are usually checking that one script.

Pass `'visible'` to override either default:

```matlab
% Run the whole suite in this session, with figures showing.
tutorialRun = ieTutorialTest('visible', true);

% Check one script without opening any windows.
run = ieTutorialTest('selection', 't_cameraIntroduction', 'visible', false);
```

Because a windowless run happens in another process, the scripts' variables
are not in your workspace afterward. Use a visible run to debug a script.

## Scripts that cannot run unattended

If a tutorial or sample genuinely needs unavailable data or hardware, manual
interaction, an optional toolbox, or an impractically long run, place this
marker on its own line in the script:

```matlab
% SkipFile
```

Use it sparingly and document why the script is unsuitable for automated
smoke testing. A script with this marker is skipped in both modes, and also
when it is named with `'selection'`. Scripts that create or refresh
repository data should instead use the `data_*.m` naming convention; they
are not tutorial or sample smoke tests.

## Scripts that run only in full mode

If a tutorial or sample works unattended but is too slow or heavy to run on
every pass, mark it with this comment instead:

```matlab
% SkipUnlessFull
```

The runners skip it in core mode and run it with `'mode', 'full'`. Naming
the script with `'selection'` also runs it, without needing full mode.

Scripts under some directories, including `data`, `development`, and
`deprecated`, are excluded by path. They are never run by the runners,
whatever marker they carry and whichever mode is used.

## Read the results

All runners print a summary. `ieTestReport` can also report a unit-test result
or list specific statuses from a tutorial/sample run:

```matlab
ieTestReport(results, 'ieUnitTest');
ieTestReport(tutorialRun, 'List', {'failed', 'skipped'});
ieTestReport(sampleRun, 'List', 'all');
```

Tutorial and sample runs save a timestamped checkpoint, progress log, and
planned-file list under ISETCam's `local/` directory. If MATLAB closes before
a run returns, pass the checkpoint file or its containing run directory to
`ieTestReport` to inspect it.

## Scope and further guidance

Use ISETCam's built-in runners for ordinary repository development. The
separate [ISETValidate](https://github.com/ISET/isetvalidate) project is for
broader system and regression validation; it is not required for routine
ISETCam use or a focused contribution.

For the current operational details, including authoring tests and diagnosing
failures, see the source repository's
[testing workflow](https://github.com/ISET/isetcam/blob/main/.github/skills/testing-workflow/SKILL.md)
and the implementations of [tutorial testing](https://github.com/ISET/isetcam/blob/main/validate/ieTutorialTest.m),
[sample testing](https://github.com/ISET/isetcam/blob/main/validate/ieSampleTest.m),
and [test reporting](https://github.com/ISET/isetcam/blob/main/validate/ieTestReport.m).
