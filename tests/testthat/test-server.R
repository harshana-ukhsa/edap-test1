library(shiny)
library(testthat)

source("../../R/server.R")

test_that("filter_cars filters by cylinders and hp", {
  expect_equal(nrow(filter_cars(mtcars, "All", c(50, 350))), nrow(mtcars))
  d <- filter_cars(mtcars, "4", c(50, 100))
  expect_true(all(d$cyl == 4 & d$hp <= 100))
})

test_that("server computes summary outputs", {
  testServer(server, {
    session$setInputs(cyl = "6", hp = c(50, 350), x = "wt")
    expect_equal(output$n_cars, "7")
  })
})
