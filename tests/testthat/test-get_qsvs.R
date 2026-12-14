mod <- model.matrix(~ mitoRate + Region + rRNA_rate + totalAssignedGene + RIN, data = colData(rse_tx))
k <- k_qsvs(rse_tx, mod, "tpm")
qsv <- getPCs(rse_tx, "tpm")

test_that("number of qsvs is k", {
    expect_equal(length(colnames(get_qsvs(qsv, k))), k)
})

test_that("length of qsv rownames is the same as number of samples", {
    expect_equal(length(rownames(get_qsvs(qsv, k))), length(colnames(rse_tx)))
})

test_that("output is a matrix", {
    expect_equal(class(get_qsvs(qsv, k)), c("matrix", "array"))
})

test_that("k is lower than 0 throws an error", {
    expect_error(get_qsvs(qsv, -1), paste("must be between 1 and", ncol(qsv$x)))
})

test_that("k is 0 throws an error", {
    expect_error(get_qsvs(qsv, 0), paste("must be between 1 and", ncol(qsv$x)))
})

test_that("k is higher than the number of columns throws an error", {
    k <- ncol(qsv$x) + 1000
    expect_error(get_qsvs(qsv, k), paste("must be between 1 and", ncol(qsv$x)))
})

test_that("input has to be a prcomp", {
    expect_error(get_qsvs(rse_tx, 3), "must be a <prcomp> object")
})
