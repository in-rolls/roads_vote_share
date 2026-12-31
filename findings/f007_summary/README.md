# Restore the polling station summary in the deposited appendix

## Published evidence

[Article](https://doi.org/10.1086/726973) · Goyal_RoadsFinal_JOP.pdf, Table B2

> Uttar Pradesh Polling Station Data (1km buffer)

## Implications

The block repeats the preceding national values, including N = 320. Table 3 correctly uses 93,017 outcomes with mean −8.417. The main fit is unaffected.

Script 1 specifies the four station variables. The prior national sample reproduces the repeated vote mean −11.945 and SD 16.325. The output gives field-specific denominators and extrema. This finding concerns the supplied PDF version.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f007_summary/run.sh` from the project root.

[check.R](check.R) · [results.csv](results.csv) · [run.sh](run.sh)
