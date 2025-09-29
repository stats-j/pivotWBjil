test_that("make_long function workds by testing if AFG matmor in 2000 is 1450", {
  out <- make_long(maternal_mortality, "maternal_mortality")

  afg2000 <- suppressWarnings(
    as.numeric(out$maternal_mortality[out$iso == "AFG" & out$year == 2000])
  )

  expect_equal(afg2000, 1450)
})
