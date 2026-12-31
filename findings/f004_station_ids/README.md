# Check repeated polling station identifiers

## Published evidence

[Article](https://doi.org/10.1086/726973) · Table 3 note

> The unit of analysis is a polling station

## Implications

The 93,017 rows represent 92,097 IDs. Excluding all repeated IDs shifts +0.062 to +0.074. At 2 km the estimate moves from −0.251 (0.124) to −0.218 (0.124).

At 1 km 918 IDs recur. Every repeated ID agrees on treatment and outcome at each radius within that file. Clustering allows dependence but retains the extra weight. IDs may represent legitimate split stations. Exclusion checks sensitivity without deciding which row belongs.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f004_station_ids/run.sh` from the project root.

[check.R](check.R) · [examples.csv](examples.csv) · [results.csv](results.csv) · [run.sh](run.sh)
