# qsvaR 1.18.2

* This release version now has the same code as the development version
1.19.3, with the changes listed below for versions 1.19.1 to 1.19.3.

# qsvaR 1.19.3

BUG FIXES

* Fixed the `R CMD check` NOTE about "no visible binding for global variable"
`tx` in `select_transcripts()`, which uses that column name with `dplyr`.

# qsvaR 1.19.2

SIGNIFICANT USER-VISIBLE CHANGES

* `qsvaR` now uses `cli` and `rlang` for its error, warning, and other
messages, following the tidyverse style, as done in `biocthis` for
<https://github.com/lcolladotor/biocthis/issues/47>. When `sva::num.sv()`
fails, `k_qsvs()` now gives a single error that includes the likely cause
and the original error, instead of a warning followed by the original error.

# qsvaR 1.19.1

MINOR IMPROVEMENTS

* Updated the GitHub Actions workflow with `biocthis::use_bioc_github_action()`
from `biocthis` version 1.25.24, keeping the lines specific to `qsvaR`.
* Added the R-universe GitHub Actions workflow with
`biocthis::use_bioc_runiverse_action()`. It runs the same build, check, and
`BiocCheck` steps that R-universe runs for Bioconductor packages. The `README`
now has two R-universe badges: one for the Bioconductor R-universe checks at
<https://bioc.r-universe.dev/qsvaR> and one for the results of this workflow.
* The `URL` field of `DESCRIPTION` and `_pkgdown.yml` now include the URL of
the documentation website, as `pkgdown::check_pkgdown()` requires. `BugReports`
and the links to the Bioconductor support site now use the
`https://support.bioconductor.org/tag/qsvaR` format.

# qsvaR 1.13.2

# qsvaR 1.7.0

BUG FIXES

* Fixed the error messages displayed by `getDegTx()`, `k_qsvs()`,`get_qsvs()`, `getPCs()`, `DEqual()` and `qSVA()` to handle different types of situations. 

* Improved unit tests for `getDegTx()`, `k_qsvs()`,`get_qsvs()`, `getPCs()`,`DEqual()` and `qSVA()`.

# qsvaR 1.6.0

BUG FIXES

* `getDegTx()` can handle ENSEMBL IDs as input. 
* `DEqual()` can handle ENSEMBL IDs as input. 
* Improved unit tests for `getDegTx()` and `DEqual()`.

# qsvaR 1.5.3

BUG FIXES

* Fixed the error messages displayed by `k_qsvs()` to handle different types
of situations. We implemented this update with @HediaTnani, @reneegf, and
@lahuuki.

# qsvaR 1.5.2

BUG FIXES

* Fixed a bug in `qSVA()` which was not passing `sig_transcripts` to 
`getDegTx()`. Related to https://github.com/LieberInstitute/qsvaR/issues/29.
* Fixed the documentation to highlight when users should use `set.seed()` to
ensure the reproducibility of their results. Related to
https://github.com/LieberInstitute/qsvaR/issues/28.

# qsvaR 1.5.1

SIGNIFICANT USER-VISIBLE CHANGES

* Hedia Tnani is now the maintainer of qsvaR.

# qsvaR 0.99.0

NEW FEATURES

* This is the initial version of the second iteration of the qSVA framework,
which was initially described by Jaffe et al, PNAS, 2017
<https://doi.org/10.1073/pnas.1617384114>.
