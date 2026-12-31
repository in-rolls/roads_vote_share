# Rural roads and incumbent vote share

[Article](https://doi.org/10.1086/726973) · [Deposited scripts](upstream/dataverse/0_Scripts) · [File fingerprints](upstream/dataverse/inputs.sha256)

The original Goyal replication scripts come from [Harvard Dataverse](https://doi.org/10.7910/DVN/AVGNPB). The [DataCite record](https://api.datacite.org/dois/10.7910/DVN/AVGNPB) lists CC0 for that deposit. This independent review keeps the analysis datasets local.

## Computational reproduction

Using the deposited Stata data, R reproduces all 25 coefficients, standard errors and sample sizes across [Tables 1 and 2](reproduction/elections.csv), [Table 3, D7 and D8](reproduction/booths.csv) and [C2](reproduction/pretrends.csv). The four first stages and F statistics also match. Targets use Goyal_RoadsFinal_JOP.pdf in the deposit. This covers selected tables, without running Stata, rebuilding geographic links or verifying every figure.

Place the four AC and PC files, three upboothdataset files and two pretrends files listed in the manifest in data/deposit. Run `make restore` and `make reproduce` with R and shasum. The R library is pinned with renv. A clean installation remains untested. The scripts read selected columns directly. The label 25km corresponds to 2.5 km in D8.

[Model definitions](R/data.R) follow scripts 2, 8, 9 and 10. The regressions compare observations within the same geographic group. We retain singleton groups, count absorbed effects for areg and omit finite-sample corrections for the ivreg2 coefficient. [Checks](reproduction/run.R) stop on a mismatch at printed precision. The SD in published.csv records the narrative for comparison.

## Evidence ranked by consequence

The results provide little support for an electoral reward. The no-road subgroups, treatment at different radii and turnout precision need separate qualifications. The ordering reflects my judgment. Each link supplies a quotation, executable check, output and implications. #1 established the baseline.

| Evidence | PR | Implications |
|---|---|---|
| [Distinguish incomplete road coverage from zero coverage](findings/f001_coverage) | [#3](https://github.com/in-rolls/roads_vote_share/pull/3) | At 1 km, 28,398 of 41,237 rows labeled no road in 2011 show positive all-weather coverage. For 2001, 40,633 of 47,569 show positive paved coverage. Median coverage is 50% in both groups. Requiring zero on both measures used in each flag changes −0.12 to −1.49 points and −0.07 to −3.79. |
| [Trace projects that disappear at wider radii](findings/f002_radius) | [#5](https://github.com/in-rolls/roads_vote_share/pull/5) | Of 12,761 treated stations on common support, 1,836 lose treatment at 2 km and 2,400 at 2.5 km. Keeping earlier exposures changes the matched 2 km estimate from −0.221 to −0.179 (SE 0.124). |
| [Trace impossible turnout values to the elector counts](findings/f008_turnout) | [#17](https://github.com/in-rolls/roads_vote_share/pull/17) | 523 of 83,916 observations have votes above electors. Excluding them moves the turnout mean from 14.303 to 1.341 points and the slope from −3.446 (SE 7.562) to −0.021 (0.071). The full-sample conclusion of little detectable association survives with much greater precision. Table 3 moves from +0.062 to +0.078. |
| [Compare the earlier and current eligibility gradients on common rows](findings/f006_pretrend) | [#13](https://github.com/in-rolls/roads_vote_share/pull/13) | Among 1,760 matched constituencies the earlier slope is −0.045 and the current slope −0.033. The difference is +0.012 (district SE 0.054). This check has limited ability to distinguish the observed gradient from a preexisting one. |
| [Compare the state election estimates with their joint uncertainty](findings/f003_inference) | [#7](https://github.com/in-rolls/roads_vote_share/pull/7) | The state IV estimate is −2.98 vote points per SD. The 95% Anderson–Rubin interval with district clustering spans −6.96 to +0.47. A large loss remains compatible with little evidence of reward. |
| [Check repeated polling station identifiers](findings/f004_station_ids) | [#9](https://github.com/in-rolls/roads_vote_share/pull/9) | The 93,017 rows represent 92,097 IDs. Excluding all repeated IDs shifts +0.062 to +0.074. At 2 km the estimate moves from −0.251 (0.124) to −0.218 (0.124). |
| [Restore the polling station summary in the deposited appendix](findings/f007_summary) | [#15](https://github.com/in-rolls/roads_vote_share/pull/15) | The block repeats the preceding national values, including N = 320. Table 3 correctly uses 93,017 outcomes with mean −8.417. The main fit is unaffected. |
| [Check the scale of post-delimitation connectivity](findings/f005_dispersion) | [#11](https://github.com/in-rolls/roads_vote_share/pull/11) | The state post-delimitation SD is 8.465, consistent with B2. Scaling the OLS estimate gives +0.434 instead of +0.503 points. |

Run `make check` for all comparisons, including the four Table D5 estimates. The turnout check uses Python 3 and curl to read one checksum-pinned XML file from Raphael Susewind’s repository. Original polling station forms and the village-to-buffer construction files are still needed to establish replacements. All references to table numbers and quotations use the supplied PDF version.
