# Distinguish incomplete road coverage from zero coverage

## Published evidence

[Article](https://doi.org/10.1086/726973) · Table 3, columns 2 and 4, and accompanying text

> previously lacked roads in 2011, had no prior PMGSY provision, and lacked roads in 2001

## Implications

At 1 km, 28,398 of 41,237 rows labeled no road in 2011 show positive all-weather coverage. For 2001, 40,633 of 47,569 show positive paved coverage. Median coverage is 50% in both groups. Requiring zero on both measures used in each flag changes −0.12 to −1.49 points and −0.07 to −3.79.

Across three files every observed hasroad flag equals one when either the relevant coverage or per_villagetreatedprior equals 100%, zero otherwise. Booth 1_10 has 75% paved coverage and 0% prior projects. Both-zero samples retain 10,007 and 5,776 rows. Constituency-clustered SEs are 0.82 and 1.15. Prior projects can postdate 2001. Restricting only the census measure to zero gives −1.02 and −3.10. These are alternative subgroups, neither a causal correction nor evidence of electoral reward. The 2001 result changes sign at wider radii.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f001_coverage/run.sh` from the project root.

[check.R](check.R) · [examples_2001.csv](examples_2001.csv) · [examples_2011.csv](examples_2011.csv) · [results.csv](results.csv) · [run.sh](run.sh)
