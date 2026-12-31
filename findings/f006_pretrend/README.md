# Compare the earlier and current eligibility gradients on common rows

## Published evidence

[Article](https://doi.org/10.1086/726973) · Table C2 and discussion

> assuages concerns that the instrument is correlated with underlying pre-trends in outcomes

## Implications

Among 1,760 matched constituencies the earlier slope is −0.045 and the current slope −0.033. The difference is +0.012 (district SE 0.054). This check has limited ability to distinguish the observed gradient from a preexisting one.

Match state and seat once each. Verify identical eligibility at single precision and identical district partitions. Regress the within-seat difference of vote changes on eligibility with district effects. The earlier outcome can involve different incumbent parties. Neither an exclusion violation nor its absence follows from this test.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f006_pretrend/run.sh` from the project root.

[check.R](check.R) · [results.csv](results.csv) · [run.sh](run.sh)
