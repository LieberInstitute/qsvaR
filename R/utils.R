#' Remove version number from Gencode/Ensembl transcript names
#'
#' This function removes the Gencode/ENSEMBL version from the transcript ID, while protecting _PAR_Y suffixes if present
#'
#' @param txnames A `character()` vector of GENCODE or ENSEMBL transcript IDs
#'
#'
#' @return A
#'  `character()` vector of transcript names without versioning
#'
#' @export
#'
#' @examples
#' ensIDs <- normalize_tx_names(rownames(rse_tx))
normalize_tx_names <- function(txnames) {
    sub("(ENST\\d+)\\.\\d+(.*)$", "\\1\\2", txnames, perl = TRUE)
}


#' Check validity of transcript vectors and return a vector matching indexes in tx1
#'
#' This function is used to check if tx1 and tx2 are GENCODE or ENSEMBL transcript IDs
#' and return an integer vector of tx1 transcript indexes that are in tx2.
#'
#' @param txnames A `character()` vector of GENCODE or ENSEMBL transcript IDs.
#' @param sig_tx A `character()` vector of GENCODE or ENSEMBL signature transcript IDs.
#'
#'
#' @return A
#'  `integer()` vector of `txnames` transcript indexes in `sig_tx`.
#'
#' @export
#'
#' @examples
#' sig_tx <- select_transcripts(cell_component = TRUE)
#' whichTx <- which_tx_names(rownames(rse_tx), sig_tx)
which_tx_names <- function(txnames, sig_tx) {
    ## Between releases 25 and 43, PAR genes and transcripts had the "_PAR_Y" suffix appended to their identifiers.
    ## Since release 44, these have their own IDs
    if (!all(grepl("^ENST\\d+", txnames))) {
        cli::cli_abort(
            "The transcript names in {.arg txnames} must be ENSEMBL or GENCODE
            IDs (ENST...)."
        )
    }
    if (!all(grepl("^ENST\\d+", sig_tx))) {
        cli::cli_abort(
            "The signature transcript names in {.arg sig_tx} must be ENSEMBL or
            GENCODE IDs (ENST...)."
        )
    }
    ## normalize the transcript names
    r_tx <- normalize_tx_names(txnames)
    s_tx <- normalize_tx_names(sig_tx)
    which(r_tx %in% s_tx)
}


## Check that 'rse_tx' is a RangedSummarizedExperiment object and that
## 'assayname' is one of its assays, as needed by getDegTx(), getPCs(),
## k_qsvs(), and qSVA(). 'call' is used to name the function the user called
## in the error message.
.check_rse_tx <- function(rse_tx, assayname, call = rlang::caller_env()) {
    if (!is(rse_tx, "RangedSummarizedExperiment")) {
        cli::cli_abort(
            c(
                "{.arg rse_tx} must be a {.cls RangedSummarizedExperiment}
                object.",
                "x" = "You supplied {.obj_type_friendly {rse_tx}}."
            ),
            call = call
        )
    }
    if (!assayname %in% assayNames(rse_tx)) {
        cli::cli_abort(
            c(
                "{.val {assayname}} is not in {.code assayNames(rse_tx)}.",
                "i" = "Available assays: {.val {assayNames(rse_tx)}}."
            ),
            call = call
        )
    }
    invisible(rse_tx)
}
