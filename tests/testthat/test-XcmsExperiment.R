if (requireNamespace(c("xcms", "MsExperiment", "faahKO"), quietly = TRUE)) {
    library(xcms)
    library(faahKO)
    xmse <- loadXcmsData()
}

test_that("RmzTabM,XcmsExperiment works", {
    skip_if_not_installed("xcms")
    skip_if_not_installed("MsExperiment")
    skip_if_not_installed("faahKO")

    expect_error(MzTabM(xmse), "Parameter 'id'")
    msr <- msRunCols(location = "spectraOrigin")
    ac <- assayCols(assay = "spectraOrigin")
    expect_error(MzTabM(xmse, id = "123", msRunCols. = msr, assayCols. = ac,
                        smfCols. = smfCols(exp_mass_to_charge = "aaa")),
                 "\"aaa\" not found")
    sc <- smfCols(exp_mass_to_charge = "mzmed")
    ## Minimalistic
    res <- MzTabM(xmse, id = "123", msRunCols. = msr,
                  assayCols. = ac, smfCols. = sc)
    expect_s4_class(res, "MzTabM")
    a <- as.matrix(res@smf[, grep("abundance_", colnames(res@smf)), ])
    b <- featureValues(xmse, method = "sum")
    rownames(a) <- NULL
    rownames(b) <- NULL
    colnames(a) <- NULL
    colnames(b) <- NULL
    expect_equal(a, b)
    expect_equal(res@smf$exp_mass_to_charge,
                 as.character(featureDefinitions(xmse)$mzmed))
    expect_true(all(res@smf$retention_time_in_seconds == "null"))
    ## Additional columns
    sc <- smfCols(exp_mass_to_charge = "mzmed",
                  retention_time_in_seconds = "rtmed", rtmin = "rtmin")
    res <- MzTabM(xmse, id = "123", msRunCols. = msr,
                  assayCols. = ac, smfCols. = sc)
    expect_equal(res@smf$exp_mass_to_charge,
                 as.character(featureDefinitions(xmse)$mzmed))
    expect_equal(res@smf$retention_time_in_seconds,
                 as.character(featureDefinitions(xmse)$rtmed))
    expect_equal(res@smf$opt_global_rtmin,
                 as.character(featureDefinitions(xmse)$rtmin))
})

test_that("smf,XcmsExperiment works", {
    skip_if_not_installed("xcms")
    skip_if_not_installed("MsExperiment")
    skip_if_not_installed("faahKO")

    res <- smf(xmse, smfCols. = smfCols(exp_mass_to_charge = "mzmed"))
    expect_true(is.data.frame(res))
    expect_true(all(res$SME_ID_REFS == "null"))
    expect_true(all(res$retention_time_in_seconds == "null"))
    expect_equal(res$exp_mass_to_charge,
                 as.character(featureDefinitions(xmse)$mzmed))
    a <- as.matrix(res[, grep("abundance_", colnames(res))])
    b <- featureValues(xmse, method = "sum")
    rownames(a) <- NULL
    rownames(b) <- NULL
    colnames(a) <- NULL
    colnames(b) <- NULL
    expect_equal(a, b)
})

test_that(".smf_from_xcms works", {
    skip_if_not_installed("xcms")
    skip_if_not_installed("MsExperiment")
    skip_if_not_installed("faahKO")

    expect_error(.smf_from_xcms(xmse), "\"exp_mass_to_charge\"")
    cols <- smfCols(exp_mass_to_charge = "mzmed")
    res <- .smf_from_xcms(xmse, smfCols. = cols)
    expect_true(is.data.frame(res))
    a <- as.matrix(res[, grep("abundance_", colnames(res))])
    b <- as.matrix(featureValues(xmse, method = "sum"))
    rownames(a) <- NULL
    rownames(b) <- NULL
    colnames(a) <- NULL
    colnames(b) <- NULL
    expect_equal(a, b)
    expect_true(all(res$retention_time_in_seconds == "null"))
})
