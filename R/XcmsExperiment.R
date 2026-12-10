## Functions and methods to build an mzTab-M from a  `XcmsExperiment`

#' @title Create a mzTab-M file from a `XcmsExperiment` object
#'
#' @name XcmsExperiment-mzTab-M
#'
#' @description
#'
#' The `MzTabM()` method for the [xcms::XcmsExperiment] class compiles a
#' [MzTabM] data object from the content and data of the `XcmsExperiment`
#' object passed through the function's first parameter (`mtd`). The function
#' extracts relevant information from the `XcmsExperiment`'s
#' `featureDefinitions()` and `sampleData()`. The `XcmsExperiment`'s
#' `featureDefinitions()` is expected to contain necessary information to
#' characterize the individual features. The `sampleData()` should
#' provide experiment and sample information for the mzTab-M metadata section.
#' `MzTabM()` uses the [mtdFromSampleData()] and `smf()` method (described
#' below) to compile the mzTab-M's MTD and SMF sections, respectively.
#'
#' - **MTD** section: information is extracted from the `XcmsExperiment`'s
#'   `sampleData()`. If not already present, relevant and required information
#'   should be added to the `sampleData()`. The [mtdFromSampleData()] function
#'   is used to extract and compile the MTD section.
#'
#' - **SMF** section: the small molecule feature section is compiled from the
#'   `XcmsExperiment`'s `featureDefinitions()` (for feature characteristics) and
#'   `featureValues()` (abundance matrix). The `smfCols.` parameter of the
#'   `smf()` and `MzTabM()` methods allows to define the mapping between
#'   feature *fields* and column names of the `featureDefinitions()` containing
#'   the relevant information.
#'
#' @section Generate mzTab-M content from a `XcmsExperiment`:
#'
#' - `MzTabM()`: function to compile a [MzTabM] object from the information
#'   available in the `XcmsExperiment`. The resulting `MzTabM` object
#'   should be completed by adding additional metadata through e.g.
#'   [setMtdInstrument()], [setMtdDatabase()], [setMtdCv()], [setMtdContact()],
#'   [setMtdProtocol()] or [setMtdField()]. See [mtdFromSampleData()] for
#'   details and parameters to compile the MTD section. See `smf()` below for
#'   information and parameters to compile the SMF section. Note that the SMF
#'   section is only created if `smfCols.` is defined and not empty.
#'   See [MTD-export] for more details on the mzTab-M metadata and [SMF-export]
#'   for fields/columns to characterize features in an SMF section.
#'
#' - `smf()`: generate a SMF matrix from `XcmsExperiment`'s *featureValues*
#'   which contains the feature abundances. Parameter `smfCols.` defines the
#'   mapping between SMF field names and column names in the `XcmsExperiment`'s
#'   `featureDefinitions()`. The `smfCols()` function can be used to assist
#'   compiling this mapping. SMF field *exp_mass_to_charge* is mandatory. See
#'   also [SMF-export] for details and description of the individual fields.
#'
#' - `smfCols()`: allows to define which columns of the `XcmsExperiment`'s
#'   `featureDefinitions()` should be used as columns characterizing the
#'   features in the mzTab-M SMF section. Each argument of the function (such as
#'   `exp_mass_to_charge`) represents one of the mzTab-M SMF fields (columns).
#'   Using e.g. `exp_mass_to_charge = "mzmed"` would use the `"mzmed"` column
#'   of the `featureDefinitions()` as `exp_mass_to_charge` field/column of the
#'   mzTab-M SMF section. See [SMF-export] for details on the individual SMF
#'   fields. Same function of [SummarizedExperiment-mzTab-M].
#'
#' @param assayCols. named `character` vector defining the columns in the
#'     `XcmsExperiment`'s `sampleData()` containing information for the
#'     individual assays fields (with names being the name of the mzTab-M field
#'     and values the respective column name in `sampleData()`). Parameter/field
#'     `assay` is mandatory. The [assayCols()] function can be used to assist
#'     compiling this parameter. See [mtdAssay()] and
#'     [mtdFromSampleData()] for more information.
#'
#' @param group_datatype For `MzTabM()`: optional `character` defining the data
#'     type of the values (i.e., study variables) for the study variable group.
#'     If provided, its length has to match the length of paramter `groups`.
#'     Supported values are `"xsd:string"`, `"xsd:integer"`, `"xsd:decimal"`,
#'     `"xsd:boolean"`, `"xsd:date"`, `"xsd:time"`, `"xsd:dateTime"`,
#'     `"xsd:anyURI"`, and `"Parameter"` (for *CV Parameters*). Date, time and
#'     dateTime values **must** be encoded in ISO 8601 format. If not provided
#'     the type is guessed by the data type of the respective column in the
#'     `XcmsExperiment`'s `sampleData()`.
#'
#' @param group_description For `MzTabM()`: `character` with an optional
#'     description of each study variable group. If provided its length has to
#'     match the length of parameter `groups`.
#'
#' @param group_type For `MzTabM()`: `character` defining the type for each
#'     study variable group. If provided its length has to match the length of
#'     parameter `groups`. Supported values are
#'     `"[STATO, STATO:0000252, categorical variable, ]"`,
#'     `"[STATO, STATO:0000228, ordinal variable, ]"` and
#'     `"[STATO, STATO:0000251, continuous variable, ]"` for categorical,
#'     ordinal or numerical values, respectively. If not provided (the default)
#'     the study variable group type will be inferred from the data type of the
#'     respective columns in the `SummarizeExperiment`'s `sampleData()`.
#'
#' @param group_unit For `MzTabM()`: optional `character` defining the unit of
#'     the group variable (for numeric data types). If provided, its length has
#'     to match the length of parameter `groups`. `NA` or `""` has to be
#'     provided for groups for which no unit should be reported. By default
#'     (`group_unit = character()`) no unit is reported for any group.
#'
#' @param groups For `MzTabM()`: `character` with the name(s) of the column(s)
#'     in the `XcmsExperiment`'s `sampleData()` that should be used as
#'     *study variable groups*. If not defined (the default) a single study
#'     variable group `"undefined"` and single study variable
#'     `"undefined"` will be used.
#'
#' @param id For `MzTabM()`: `character(1)` with an ID for the mzTab-M file.
#'     **Mandatory**.
#'
#' @param msRunCols. named `character` vector defining the columns in the
#'     `XcmsExperiment`'s `sampleData()` containing information on the MS
#'     runs (with names being the name of the mzTab-M field and values the
#'     respective column name in `sampleData()`). Required fields/parameters are
#'     `location`. The [msRunCols()] function can be used
#'     to define this parameter. See also [mtdMsRun()] and
#'     [mtdFromSampleData()] for more information.
#'
#' @param mtd For `MzTabM()`: `XcmsExperiment` containing all information
#'     to compile the `MzTabM` object.
#'
#' @param object A `XcmsExperiment`.
#'
#' @param sampleCols. named `character` vector defining the columns in the
#'     `XcmsExperiment`'s `sampleData()` containing information for the
#'     individual sample fields (with names being the name of the mzTab-M field
#'     and values the respective column name in `sampleData()`). The
#'     [sampleCols()] function can be used to define this parameter. See also
#'     [mtdSample()] and [mtdFromSampleData()] for more information.
#'
#' @param smfCols. For `MzTabM()` and `smf()`: named `character` defining which
#'     column names in the `XcmsExperiment`'s `featureDefinitions()` (values of
#'     `smfCols.`) contain information for which feature characteristics
#'     (names of `smfCols.`).
#'     Mappings to columns not present in the `XcmsExperiment`'s
#'     `featureDefinitions()` are ignored. Supports also the definition of
#'     additional, optional columns to be added as *opt* columns to the SMF
#'     section. For `MzTabM()`: an empty `character()` (the default) will skip
#'     generation of the SMF section.
#'
#' @param ... For `MzTabM()`: additional arguments to be passed to
#'     [mtdFromSampleData()] such as `average_function`, `variation_function`
#'     or `description`
#'
#' @return
#'
#' - The `MzTabM()` function returns a [MzTabM] object.
#'
#' - `smfCols()` returns a named `character` vector.
#'
#' - `smf()` returns a `data.frame`.
#'
#' @author Johannes Rainer, Philippine Louail, Gabriele Tomè
#'
#' @examples
#'
#' if (requireNamespace(c("xcms", "MsExperiment", "faahKO"), quietly = TRUE)) {
#' library(xcms)
#' xmse <- xcms::loadXcmsData()
#' xmse
#'
#' ## Information on the features:
#' xcms::featureDefinitions(xmse)
#'
#' ## Available information on samples/MS runs:
#' MsExperiment::sampleData(xmse)
#'
#' #############################################################################
#' ## Create a `MzTabM` object with only metadata defined
#'
#' ## Metadata information is extracted from the `XcmsExperiment`'s
#' ## `sampleData()` which is expected to contain the relevant information to
#' ## define and characterize the MS runs, the assays, the samples and the
#' ## experimental/phenotypic conditions. The mapping between the MTD fields
#' ## and the column names in `sampleData()` can be configured with parameters
#' ## `sampleCols.`, `msRunCols.` and `assayCols.`. We use the respective
#' ## helper functions to define these mappings:
#'
#' ## We use available `sampleData()` columns `"sample_name"`, and
#' ## `"cell_type"` for the MTD sample fields *sample*, *cell_type*:
#' s_cols <- sampleCols(sample = "sample_name", cell_type = "sample_type")
#'
#' ## We use `sampleData()` columns `"spectraOrigin"` for *location*
#' ## (i.e., the originating MS data file):
#' m_cols <- msRunCols(location = "spectraOrigin")
#'
#' ## For the present data set one MS run corresponds to one *assay*, hence we
#' ## use also the MS data file name for the MTD field *assay*:
#' a_cols <- assayCols(assay = "spectraOrigin")
#'
#' ## For the experimental design we use column `"sample_group"`,
#' ## which we provide with parameter `groups`. Having all these parameters
#' ## defined we create now a `MzTabM` from the `XcmsExperiment`:
#' m <- MzTabM(xmse, id = "faahKO", sampleCols. = s_cols, msRunCols. = m_cols,
#'     assayCols. = a_cols, groups = c("sample_group"))
#' m
#' head(mtd(m))
#'
#' ## Importantly, depending on the provided information, the MTD section might
#' ## be needed to be completed. See also the help for `MzTabM` for more
#' ## information and helper functions to add/replace metadata content.
#'
#' #############################################################################
#' ## Create a `MzTabM` with MTD + SMF
#'
#' ## We need to specify which columns in the `XcmsExperiment`'s
#' ## `featureDefinitions()` contain information characterizing the individual
#' ## features.
#' colnames(xcms::featureDefinitions(xmse))
#'
#' ## - *mzmed* defines the features *m/z* value and can be mapped to the SMF
#' ##   field (column) *exp_mass_to_charge*.
#' ## - *rtmed* reports the median retention time of the feature and can be
#' ##   used for the SMF field *retention_time_in_seconds*.
#' ## We will in addition add an optional field *feature_id* to report and add
#' ## the IDs of the individual features from the `XcmsExperiment`:
#' ## add a column `"feature_id"` to the `featureDefinitions()`
#' xcms::featureDefinitions(xmse)$feature_id <-
#'     rownames(xcms::featureDefinitions(xmse))
#'
#' ## Define the mapping of SMF fields to `featureDefinitions()` columns:
#' smf_cols <- smfCols(exp_mass_to_charge = "mzmed",
#'     retention_time_in_seconds = "rtmed", feature_id = "feature_id")
#'
#' ## We can use the `smf()` function to create the SMF section.
#' tmp <- smf(xmse, smfCols. = smf_cols)
#' head(tmp)
#'
#' ## We use the same parameters in the `MzTabM()` function to create a mzTab-M
#' ## with MTD + SMF content. For the MTD we re-use all parameters defined above
#' m <- MzTabM(xmse, id = "faahKO", sampleCols. = s_cols, msRunCols. = m_cols,
#'     assayCols. = a_cols, groups = c("sample_group"), smfCols. = smf_cols)
#' m
#' head(smf(m))
#' }
NULL

#' @rdname XcmsExperiment-mzTab-M
#'
#' @importFrom utils packageVersion
setMethod("MzTabM", signature(mtd = "XcmsExperiment"),
          function(mtd, id = character(),
                   sampleCols. = sampleCols(), msRunCols. = msRunCols(),
                   assayCols. = assayCols(), groups = character(),
                   group_description = character(), group_type = character(),
                   group_datatype = character(), group_unit = character(),
                   smfCols. = character(), ...) {
            if (!requireNamespace("MsExperiment", quietly = TRUE))
                stop("Required package 'MsExperiment' is missing. ",
                    "Please install it and try again.", call. = FALSE)

            xcms_v <- paste0("[MS, MS:1001582, xcms, ",
                            packageVersion("xcms"), "]")
            m <- mtdSkeleton(
                id = id,
                software = xcms_v
            )
            m <- rbind(m, mtdFromSampleData(
                        as.data.frame(MsExperiment::sampleData(mtd)),
                        sampleCols. = sampleCols.,
                        msRunCols. = msRunCols., assayCols. = assayCols.,
                        groups = groups, group_description = group_description,
                        group_type = group_type,
                        group_datatype = group_datatype,
                        group_unit = group_unit, ...))
            res <- MzTabM(mtd = mtdSort(m))
            if (length(smfCols.)) {
                res@mtd <- setMtdField(mtd(res), field = "mzTab-profile",
                                        value = "M+F", replace = TRUE)
                res@smf <- .smf_from_xcms(mtd, smfCols. = smfCols.)
            }
            res
          })

#' @rdname XcmsExperiment-mzTab-M
#'
#' @exportMethod smf
setMethod("smf", signature(object = "XcmsExperiment"),
          function(object, smfCols. = smfCols()) {
              .smf_from_xcms(object, smfCols. = smfCols.)
          })

#' @param x `XcmsExperiment`
#'
#' @param smfCols. named `character` defining which `featureDefinitions()`
#'     columns should be used to characterize each feature.
#'
#' @noRd
.smf_from_xcms <- function(x, smfCols. = smfCols()) {
    if (!requireNamespace("xcms", quietly = TRUE))
        stop("Required package 'xcms' is missing. ",
            "Please install it and try again.", call. = FALSE)

    if (!any(names(smfCols.) %in% "exp_mass_to_charge") ||
        !any(colnames(xcms::featureDefinitions(x)) %in% smfCols.["exp_mass_to_charge"]))
        stop("Column \"", smfCols.["exp_mass_to_charge"], "\" not found in ",
             "the object's 'featureDefinitions()'. This column is mandatory. Please ",
             "provide the respective column name with ",
             "'smfCols. = smfCols(exp_mass_to_charge = <column name>, ...)'.",
             call. = FALSE)
    smfCols. <- smfCols.[smfCols. %in% colnames(xcms::featureDefinitions(x))]
    xcols <- xcms::featureDefinitions(x)[, smfCols., drop = FALSE]
    colnames(xcols) <- names(smfCols.)
    do.call(smfCreate,
            c(list(x = as.matrix(xcms::featureValues(x, method = "sum"))),
              as.list(xcols)))
}
