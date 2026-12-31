source("R/data.R")
p <- read_input("pretrends_change", c("stateid", "VD01_AC_id", "statedistrict", "changerulingparty", "percenteligiblevillage500"))
d <- elections("state", "pre")
key <- c("state", "id")
names(p)[match(c("stateid", "VD01_AC_id"), names(p))] <- key
stopifnot(!anyDuplicated(p[key]), !anyDuplicated(d[key]))
a <- na.omit(merge(d, p, by = key))
# One file stores eligibility as a Stata float. Check every match at this precision.
stopifnot(nrow(a) == 1760, a$z == readBin(writeBin(a$percenteligiblevillage500, raw(), size = 4), "numeric", n = nrow(a), size = 4), nrow(unique(a[c("fe", "statedistrict")])) == length(unique(a$fe)), length(unique(a$fe)) == length(unique(a$statedistrict)))
out <- list()
for (cluster in c("constituency", "district")) {
  if (cluster == "district") a$unit <- a$fe
  for (outcome in c("earlier", "current", "difference")) {
    target <- switch(outcome,
      earlier = a$changerulingparty,
      current = a$y,
      difference = a$y - a$changerulingparty
    )
    m <- areg(transform(a, y = target, x = z))
    out[[length(out) + 1]] <- data.frame(cluster, outcome, n = nobs(m), b = coef(m), se = se(m))
  }
}
write.csv(do.call(rbind, out), "findings/f006_pretrend/results.csv", row.names = FALSE)
