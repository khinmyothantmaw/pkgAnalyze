test_that("Error when input length is less than 2", {
    expect_error(
        analyze_data(as.numeric(c(10)),
                     "at least 2 elements"
        )
    )
})
