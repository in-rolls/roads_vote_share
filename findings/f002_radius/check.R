source("R/data.R")
# Require an unambiguous ID, stable coordinates and the same election outcome.
ds <- lapply(c("1", "2", "25"), function(r) {
  d <- booths(r)
  counts <- read_input(paste0("upboothdataset_", r, "km"), c("uniqueboothid", "roadpost2012perbooth"))
  stopifnot(identical(d$uniqueboothid, counts$uniqueboothid))
  d$projects <- counts$roadpost2012perbooth
  k <- d$uniqueboothid
  d[!duplicated(k) & !duplicated(k, fromLast = TRUE) & !is.na(d$changesp), ]
})
ids <- Reduce(intersect, lapply(ds, function(d) d$uniqueboothid))
ds <- lapply(ds, function(d) d[match(ids, d$uniqueboothid), ])
stable <- Reduce("&", lapply(ds, function(d) with(d, latitude_x == ds[[1]]$latitude_x & longitude_x == ds[[1]]$longitude_x & changesp == ds[[1]]$changesp & ac_acnname == ds[[1]]$ac_acnname)))
a <- lapply(ds, function(d) d[which(stable), ])
examples <- data.frame(booth = a[[1]]$uniqueboothid, one = a[[1]]$projects, two = a[[2]]$projects, two_half = a[[3]]$projects)
write.csv(head(subset(examples, one > 0 & two == 0), 12), "findings/f002_radius/examples.csv", row.names = FALSE)
out <- lapply(1:3, function(i) {
  d <- a[[i]]
  stopifnot(d$treatedpmgsy == (d$projects > 0))
  union_x <- Reduce(pmax, lapply(a[seq_len(i)], function(v) v$treatedpmgsy))
  nested <- areg(transform(d, y = changesp, x = union_x, fe = ac_acnname, unit = uniqueboothid))
  m <- areg(transform(d, y = changesp, x = treatedpmgsy, fe = ac_acnname, unit = uniqueboothid))
  wide <- areg(transform(d, y = changesp, x = treatedpmgsy, fe = ac_acnname, unit = ac_id_09))
  data.frame(radius = c(1, 2, 2.5)[i], n = nobs(m), treated = sum(d$treatedpmgsy), lost_since_1 = sum(d$treatedpmgsy < a[[1]]$treatedpmgsy), b = coef(m), se = se(m), ac_se = se(wide), union_b = coef(nested), union_se = se(nested))
})
write.csv(do.call(rbind, out), "findings/f002_radius/results.csv", row.names = FALSE)
