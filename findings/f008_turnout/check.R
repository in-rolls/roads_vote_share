source("R/data.R")
d <- read_input("upboothdataset_1km", c("uniqueboothid", "booth_id_17_x", "electors_12", "turnout_12", "electors_17", "turnout_17", "change_turnout", "treatedpmgsy", "ac_acnname", "changesp", "hasroad2011", "roadprior2012", "hasroad2001"))
bad <- function(v, e) !is.na(v) & !is.na(e) & (v > e | v < 0 | e <= 0)
d$invalid <- with(d, bad(turnout_12, electors_12) | bad(turnout_17, electors_17))
d$calculated <- with(d, 100 * (turnout_17 / electors_17 - turnout_12 / electors_12))
print(with(d, summary(abs(change_turnout - calculated))))
write.csv(head(d[order(-abs(d$change_turnout)), c("uniqueboothid", "booth_id_17_x", "electors_12", "turnout_12", "electors_17", "turnout_17", "change_turnout", "calculated")], 15), "findings/f008_turnout/examples.csv", row.names = FALSE)
out <- list()
for (dep in c("change_turnout", "changesp")) {
  for (sample in c("all", "hasroad2011", "roadprior2012", "hasroad2001")) {
    a <- d[!is.na(d[[dep]]), ]
    if (sample != "all") a <- a[which(a[[sample]] == 0), ]
    for (rule in c("published", "exclude_invalid")) {
      b <- if (rule == "published") a else a[!a$invalid, ]
      b$y <- b[[dep]]
      m <- areg(transform(b, x = treatedpmgsy, fe = ac_acnname, unit = uniqueboothid))
      out[[length(out) + 1]] <- data.frame(dep, sample, rule, n = nobs(m), invalid = sum(b$invalid), mean = mean(b$y), b = coef(m), se = se(m))
    }
  }
}
out <- do.call(rbind, out)
p <- subset(out, dep == "change_turnout" & rule == "published")
stopifnot(p$n == c(83916, 37527, 58465, 42932), round(p$b * 1000) == c(-3446, 6876, 5509, 425), round(p$se * 1000) == c(7562, 12013, 12463, 10472))
write.csv(out, "findings/f008_turnout/results.csv", row.names = FALSE)
a <- subset(d, !is.na(change_turnout))
stopifnot(abs(a$calculated - a$change_turnout) < 0.004, sum(a$turnout_12 > a$electors_12) == 75, sum(a$turnout_17 > a$electors_17) == 448)
b <- subset(a, uniqueboothid == "204_305")
stopifnot(nrow(b) == 1, b$booth_id_17_x == 326, b$electors_17 == 1, b$turnout_17 == 725)
