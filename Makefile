.PHONY: restore reproduce

restore:
	Rscript -e 'renv::restore(prompt = FALSE)'

reproduce:
	grep -E '/(AC_|PC_|upboothdataset_|pretrends_)' upstream/dataverse/inputs.sha256 | shasum -a 256 -c -
	Rscript reproduction/run.R

.PHONY: check
check: reproduce
	for f in findings/f*/run.sh; do sh "$$f" || exit 1; done
	git diff --exit-code -- reproduction findings
