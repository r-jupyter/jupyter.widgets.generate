# jupyter.widgets.generate (development version)

* Rewritten for jupyter.widgets, which replaces jupyter.widgets.base and
  jupyter.widgets.controls. Generated classes now only declare: their
  traits, model and view, and an active binding per trait. jupyter.widgets
  does the rest.
* `generate_widgets()` writes the code of all the widgets of a
  specification, in one file. `widget_spec()` says what the specification
  doesn't, such as the class a widget extends.
* The package ships the specification of ipywidgets 8.1.9, as JSON
  (`widget_schema()`), in place of the `jupyterwidgetmodels` data set.
  Another specification can be read from a file.
* Fewer dependencies: cli and jsonlite.
