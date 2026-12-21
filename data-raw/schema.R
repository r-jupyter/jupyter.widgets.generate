# Downloads the widget model specification of an ipywidgets release into
# inst/schema/, in place of the one there:
#
#   Rscript data-raw/schema.R 8.1.9
#
# Then regenerate jupyter.widgets' classes, and check that package.

version <- commandArgs(trailingOnly = TRUE)[[1]]
url <- sprintf(
  "https://raw.githubusercontent.com/jupyter-widgets/ipywidgets/%s/packages/schema/jupyterwidgetmodels.latest.json",
  version
)
unlink(list.files("inst/schema", pattern = "^ipywidgets-", full.names = TRUE))
download.file(url, sprintf("inst/schema/ipywidgets-%s.json", version))
