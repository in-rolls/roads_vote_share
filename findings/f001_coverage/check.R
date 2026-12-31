source("R/data.R")
out <- list()
for (r in c("1", "2", "25")) {
  d <- booths(r)
  fields <- read_input(paste0("upboothdataset_", r, "km"), c("uniqueboothid", "allweatherroad2011", "puccaroad2001", "per_villagetreatedprior"))
  stopifnot(identical(d$uniqueboothid, fields$uniqueboothid))
  for (year in c(2011, 2001)) {
    coverage <- if (year == 2011) fields$allweatherroad2011 else 100 * fields$puccaroad2001
    flag <- d[[paste0("hasroad", year)]]
    prior <- fields$per_villagetreatedprior
    observed <- !is.na(flag)
    stopifnot(flag[observed] == (coverage[observed] == 100 | prior[observed] == 100))
    eligible <- !is.na(d$changesp)
    for (rule in c("published", "zero", "zero_inside_published", "both_zero")) {
      keep <- switch(rule,
        published = flag == 0,
        zero = coverage == 0,
        both_zero = coverage == 0 & prior == 0,
        zero_inside_published = coverage == 0 & flag == 0
      )
      i <- which(eligible & keep)
      a <- d[i, ]
      m <- areg(transform(a, y = changesp, x = treatedpmgsy, fe = ac_acnname, unit = uniqueboothid))
      wide <- areg(transform(a, y = changesp, x = treatedpmgsy, fe = ac_acnname, unit = ac_id_09))
      out[[length(out) + 1]] <- data.frame(radius = if (r == "25") 2.5 else as.numeric(r), year, rule, n = nobs(m), prior_positive = sum(prior[i] > 0), positive = sum(coverage[i] > 0, na.rm = TRUE), missing = sum(is.na(coverage[i])), median = median(coverage[i], na.rm = TRUE), treated = sum(a$treatedpmgsy), b = coef(m), se = se(m), ac_se = se(wide))
      if (r == "1" && rule == "published") {
        examples <- data.frame(booth = a$uniqueboothid, flag = flag[i], coverage_pct = coverage[i], prior_pct = prior[i])
        write.csv(head(examples[which(examples$coverage_pct > 0), ], 10), paste0("findings/f001_coverage/examples_", year, ".csv"), row.names = FALSE)
      }
    }
  }
}
write.csv(do.call(rbind, out), "findings/f001_coverage/results.csv", row.names = FALSE)
