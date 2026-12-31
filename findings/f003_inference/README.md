# Compare the state election estimates with their joint uncertainty

## Published evidence

[Article](https://doi.org/10.1086/726973) · Introduction and Tables 1–2

> IV results reinforce the null findings from the OLS

## Implications

The state IV estimate is −2.98 vote points per SD. The 95% Anderson–Rubin interval with district clustering spans −6.96 to +0.47. A large loss remains compatible with little evidence of reward.

On the same observations, sum the two estimators’ residual contributions within each cluster before differencing. The state difference is −0.420 (SE 0.192, p = .029 by constituency or SE 0.234, p = .072 by district). This tests equality of slopes, without assuming equal causal targets. For each candidate effect subtract that multiple of connectivity from votes and test the instrument coefficient against zero. Inverting that test uses asymptotic normal critical values and unadjusted clustered variances, sensitive near zero. National results with only 13 state clusters warrant caution.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f003_inference/run.sh` from the project root.

[check.R](check.R) · [results.csv](results.csv) · [run.sh](run.sh)
