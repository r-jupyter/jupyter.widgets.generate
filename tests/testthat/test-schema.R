test_that("the shipped specification is read by model", {
  schema <- widget_schema()
  expect_gt(length(schema), 60)
  expect_true("IntSliderModel" %in% names(schema))
  slider <- schema$IntSliderModel
  expect_identical(slider$view$name, "IntSliderView")
  expect_identical(slider$attributes$value$type, "int")
  expect_match(ipywidgets_version(), "^[0-9]+[.][0-9]+[.][0-9]+$")
})
