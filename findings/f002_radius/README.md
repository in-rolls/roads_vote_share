# Trace projects that disappear at wider radii

## Published evidence

[Article](https://doi.org/10.1086/726973) · Table 3 note and Tables D7–D8

> if any of the villages within a 1-kilometer radius of the polling station gets a PMGSY project

## Implications

Of 12,761 treated stations on common support, 1,836 lose treatment at 2 km and 2,400 at 2.5 km. Keeping earlier exposures changes the matched 2 km estimate from −0.221 to −0.179 (SE 0.124).

Among 91,178 unique IDs with identical coordinates, constituency name and vote change, station 1_74 has counts 1, 0, 0. All treatment indicators match positive roadpost2012perbooth. With fixed projects and village boundaries a larger circle should retain every previous intersection. Changing input sets or overlap rules could explain this. The union sensitivity assumes smaller-radius positives are valid. The paper acknowledges significance at 2 km. The original spatial joins are needed to resolve why exposure changes.

## Reproduce

After restoring the inputs and running `make reproduce`, run `sh findings/f002_radius/run.sh` from the project root.

[check.R](check.R) · [examples.csv](examples.csv) · [results.csv](results.csv) · [run.sh](run.sh)
