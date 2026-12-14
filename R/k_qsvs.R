#' Apply num.sv algorithm to determine the number of pcs to be included
#'
#'
#'
#' @param rse_tx A [RangedSummarizedExperiment-class][SummarizedExperiment::RangedSummarizedExperiment-class] object containing
#' the transcript data desired to be studied.
#' @param mod  Model Matrix with necessary variables the you would
#' model for in differential expression
#' @param assayname character string specifying the name of the assay desired in rse_tx
#'
#' @return integer representing number of pcs to be included
#' @export
#' @importFrom sva num.sv
#' @import SummarizedExperiment
#' @examples
#' ## First we need to define a statistical model. We'll use the example
#' ## rse_tx data. Note that the model you'll use in your own data
#' ## might look different from this model.
#' mod <- model.matrix(~ mitoRate + Region + rRNA_rate + totalAssignedGene + RIN,
#'     data = colData(rse_tx)
#' )
#'
#' ## To ensure that the results are reproducible, you will need to set a
#' ## random seed with the set.seed() function. Internally, we are using
#' ## sva::num.sv() which needs a random seed to ensure reproducibility of the
#' ## results.
#' set.seed(20230621)
#' k_qsvs(rse_tx, mod, "tpm")
k_qsvs <- function(rse_tx, mod, assayname) {
    # Validate rse_tx is a RangedSummarizedExperiment object and check if
    # assayname is in assayNames
    .check_rse_tx(rse_tx, assayname)

    # Check if mod is a matrix
    if (!is(mod, "matrix")) {
        cli::cli_abort(c(
            "{.arg mod} must be a {.cls matrix}.",
            "x" = "You supplied {.obj_type_friendly {mod}}."
        ))
    }

    # Check if mod is full rank
    if (qr(mod)$rank != ncol(mod)) {
        cli::cli_abort("The {.arg mod} matrix is not full rank.")
    }
    if (nrow(mod) != ncol(rse_tx)) {
        cli::cli_abort(c(
            "The number of rows in {.arg mod} does not match the number of
            input {.arg rse_tx} columns.",
            "x" = "{.arg mod} has {nrow(mod)} row{?s} and {.arg rse_tx} has
            {ncol(rse_tx)} column{?s}."
        ))
    }

    # Get expression data normalized by log2
    expr <- log2(assays(rse_tx)[[assayname]] + 1)

    # Run num.sv
    k <- tryCatch(
        num.sv(expr, mod),
        error = function(e) {
            if (grepl("only 0's may be mixed with negative subscripts", e$message)) {
                hint <- c("i" = "Likely due to transcripts being not expressed
                    in most samples.")
            } else if (grepl("system is computationally singular", e$message)) {
                hint <- c("i" = "Likely due to having highly correlated
                    variables in your {.arg mod}.")
            } else {
                hint <- NULL
            }
            cli::cli_abort(
                c("Could not run {.fn sva::num.sv}.", hint),
                parent = e
            )
        }
    )
    return(k)
}
