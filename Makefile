.PHONY: restore reproduce

restore:
	Rscript -e 'renv::restore(prompt = FALSE)'

reproduce:
	grep -E '/(AC_|PC_|upboothdataset_|pretrends_)' upstream/dataverse/inputs.sha256 | shasum -a 256 -c -
	Rscript reproduction/run.R
