# jupyter.widgets.generate

<!-- badges: start -->
[![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![R-CMD-check](https://github.com/r-jupyter/jupyter.widgets.generate/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/r-jupyter/jupyter.widgets.generate/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

Generates the R code of Jupyter widgets for
[jupyter.widgets](https://github.com/r-jupyter/jupyter.widgets), from a
widget model specification: the JSON that ipywidgets writes, in
`packages/schema/jupyterwidgetmodels.latest.json`, which describes each
model, its view and its attributes.

It is a tool for developers, not a dependency: the generated code is
committed to the package that uses it, as jupyter.widgets does in
`data-raw/generate.R`.

```r
library(jupyter.widgets.generate)

generate_widgets(models = "IntSliderModel")
```

For each model, it writes a function, such as `IntSlider()`, and an R6
class, such as `jupyter.widget.IntSlider`, that only declare: their traits,
their model and view, an active binding per trait, and their roxygen2
documentation. The classes of jupyter.widgets do the rest.

The package ships the specification of an ipywidgets release
(`ipywidgets_version()`). A package with widgets of its own, written in
Python with ipywidgets, can write its specification with ipywidgets'
`packages/schema/generate-spec.py`, and generate its R classes from it with
`widget_schema(path)`.

## Installation

```r
pak::pak("r-jupyter/jupyter.widgets.generate")
```
