# Trace impossible turnout values to the elector counts

## Published evidence

[Article](https://doi.org/10.1086/726973) · Table D5 and script 10

> Change in turnout

## Implications

523 of 83,916 observations have votes above electors. Excluding them moves the turnout mean from 14.303 to 1.341 points and the slope from −3.446 (SE 7.562) to −0.021 (0.071). The full-sample conclusion of little detectable association survives with much greater precision. Table 3 moves from +0.062 to +0.078.

All four D5 estimates and SEs reproduce. There are 75 violations in 2012 and 448 in 2017. ID 204_305 maps to 2017 booth 326 with 725 votes and one elector. The [Auraiya XML](https://github.com/raphael-susewind/india-religion-politics/blob/c8e6bf40443ecc01b0e5232a2b7fe076e460a73c/upvidhansabha2017/204.xml#L20634-L20655) has “01 1247” in the elector cell and 386 + 339 votes. The [source notes](https://github.com/raphael-susewind/india-religion-politics/blob/c8e6bf40443ecc01b0e5232a2b7fe076e460a73c/KNOWN-ISSUES.md) document extraction problems. We exclude impossible rows for sensitivity. We do not impute counts or attribute the errors to a particular step. Original Forms 20 are needed for replacements.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f008_turnout/run.sh` from the project root.

[check.R](check.R) · [examples.csv](examples.csv) · [results.csv](results.csv) · [run.sh](run.sh)
