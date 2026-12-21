# AGENTS.md

Instructions for coding agents and contributors.

## What this is

Generates the R code of Jupyter widget classes, for
[jupyter.widgets](https://github.com/r-jupyter/jupyter.widgets), from a
widget model specification. A developer tool: its output is committed to
jupyter.widgets (`R/generated.R`, from `data-raw/generate.R` there). It has
no runtime dependency on the kernel, and jupyter.widgets doesn't depend on
it.

- `R/schema.R`: reads a specification, by default the one in
  `inst/schema/`.
- `R/generate.R`: `generate_widgets()` and `widget_spec()`.
- `inst/schema/ipywidgets-<version>.json`: ipywidgets'
  `packages/schema/jupyterwidgetmodels.latest.json` at that release.
  `Rscript data-raw/schema.R <version>` replaces it. Model versions must
  match the widget manager that users run.

## Generated code

- Generated classes only declare: traits (`trait_*()` of jupyter.widgets),
  model and view, active bindings, documentation. Behaviour belongs in
  jupyter.widgets' hand-written classes, which `widget_spec(inherit =)`
  names.
- The code uses jupyter.widgets' interface: `traits_extend()`,
  `private$.binding()`, `$new(..., .call =)`, the `trait_*()` constructors
  and the base classes. When it changes, change both packages together.
- After a change, regenerate jupyter.widgets and check that package: it
  is the real test of the output.
- R code is ASCII: `r_string()` escapes other characters.

## Build and check

```r
devtools::document()
devtools::test()
devtools::check()
```

Format with [Air](https://posit-dev.github.io/air/) (`air format .`); CI
checks it. Run R with `LANGUAGE=en`, so that messages are in English.
