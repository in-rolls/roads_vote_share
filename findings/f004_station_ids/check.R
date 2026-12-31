source("R/data.R")
out <- lapply(c("1", "2", "25"), function(r) {
  d <- subset(booths(r), !is.na(changesp))
  k <- d$uniqueboothid
  dup <- duplicated(k) | duplicated(k, fromLast = TRUE)
  a <- d[dup, ]
  different <- function(x) sum(tapply(x, a$uniqueboothid, function(v) length(unique(v)) > 1))
  if (r == "1") write.csv(head(as.data.frame(a[order(a$uniqueboothid), c("uniqueboothid", "changesp", "treatedpmgsy")]), 12), "findings/f004_station_ids/examples.csv", row.names = FALSE)
  m <- areg(transform(d[!dup, ], y = changesp, x = treatedpmgsy, fe = ac_acnname, unit = uniqueboothid))
  data.frame(radius = if (r == "25") 2.5 else as.numeric(r), n = nrow(d), unique_ids = length(unique(k)), repeated_ids = length(unique(a$uniqueboothid)), different_y = different(a$changesp), different_x = different(a$treatedpmgsy), single_n = nobs(m), b = coef(m), se = se(m))
})
write.csv(do.call(rbind, out), "findings/f004_station_ids/results.csv", row.names = FALSE)
