#' The widget model specification
#'
#' @description
#' `widget_schema()` reads a widget model specification: a JSON file in the
#' format of ipywidgets' `packages/schema/jupyterwidgetmodels.latest.json`,
#' which describes each model, its view, and its attributes. By default, the
#' one of the ipywidgets version that the package ships.
#'
#' A package that ships widgets of its own, written in Python with
#' ipywidgets, can write such a file with ipywidgets'
#' `packages/schema/generate-spec.py`, and generate its R classes from it.
#'
#' `ipywidgets_version()` is the version of ipywidgets whose specification
#' the package ships.
#'
#' @param path The path of the JSON file.
#'
#' @returns `widget_schema()`: a list of models, named by model name, each a
#'   list of `model` (`module`, `name`, `version`), `view` (the same) and
#'   `attributes`, a list named by attribute name. `ipywidgets_version()`: a
#'   string.
#'
#' @examples
#' schema <- widget_schema()
#' names(schema)
#' schema$IntSliderModel$attributes$value
#'
#' @export
widget_schema <- function(path = NULL) {
  path <- path %||% schema_path()
  models <- jsonlite::read_json(path, simplifyVector = FALSE)
  names(models) <- vapply(models, function(x) x$model$name, character(1))
  lapply(models, function(model) {
    names(model$attributes) <- vapply(
      model$attributes,
      function(x) x$name,
      character(1)
    )
    model
  })
}

#' @rdname widget_schema
#' @export
ipywidgets_version <- function() {
  sub("^ipywidgets-(.*)[.]json$", "\\1", basename(schema_path()))
}

schema_path <- function() {
  files <- list.files(
    system.file("schema", package = "jupyter.widgets.generate"),
    pattern = "^ipywidgets-.*[.]json$",
    full.names = TRUE
  )
  files[[length(files)]]
}
