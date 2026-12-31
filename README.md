# Rural roads and incumbent vote share

[Article](https://doi.org/10.1086/726973) · [Deposited scripts](upstream/dataverse/0_Scripts) · [File fingerprints](upstream/dataverse/inputs.sha256)

## Computational reproduction

Using the deposited Stata data, R reproduces all 25 coefficients, standard errors and sample sizes across [Tables 1 and 2](reproduction/elections.csv), [Table 3, D7 and D8](reproduction/booths.csv) and [C2](reproduction/pretrends.csv). The four first stages and F statistics also match. Targets use Goyal_RoadsFinal_JOP.pdf in the deposit. This covers selected tables, without running Stata, rebuilding geographic links or verifying every figure.

Place the four AC and PC files, three upboothdataset files and two pretrends files listed in the manifest in data/deposit. Run `make restore` and `make reproduce` with R and shasum. The R library is pinned with renv. A clean installation remains untested. The scripts read selected columns directly. The label 25km corresponds to 2.5 km in D8.

[Model definitions](R/data.R) follow scripts 2, 8, 9 and 10. The regressions compare observations within the same geographic group. We retain singleton groups, count absorbed effects for areg and omit finite-sample corrections for the ivreg2 coefficient. [Checks](reproduction/run.R) stop on a mismatch at printed precision. The SD in published.csv records the narrative for comparison.
