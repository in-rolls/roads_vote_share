source("R/data.R")
# With one instrument, subtracting group means gives the two sample moments directly.
out <- lapply(5:8, function(i) {
  target <- read.csv("reproduction/elections.csv")[i, ]
  d <- elections(target$level, "pre")
  group <- if (i %% 2 == 1) d$unit else d$fe
  within_group <- function(v) v - ave(v, d$fe)
  y <- within_group(d$y)
  x <- within_group(d$x)
  z <- within_group(d$z)
  score <- function(v) as.numeric(rowsum(v, group))
  ols <- sum(x * y) / sum(x * x)
  iv <- sum(z * y) / sum(z * x)
  si <- score(z * (y - iv * x)) / sum(z * x)
  so <- score(x * (y - ols * x)) / sum(x * x)
  stopifnot(abs(iv - target$b) < 1e-7, abs(sqrt(sum(si^2)) - target$se) < 1e-7)
  # Invert the clustered test of zero slope on z for y - beta*x.
  # These samples all yield bounded sets. Fail if the quadratic changes shape.
  rf <- sum(z * y) / sum(z * z)
  first <- sum(z * x) / sum(z * z)
  u <- score(z * (y - rf * z)) / sum(z * z)
  v <- score(z * (x - first * z)) / sum(z * z)
  q <- qnorm(.975)^2
  poly <- c(rf^2 - q * sum(u^2), -2 * (rf * first - q * sum(u * v)), first^2 - q * sum(v^2))
  roots <- polyroot(poly)
  stopifnot(poly[3] > 0, all(abs(Im(roots)) < 1e-8))
  ci <- sort(Re(roots))
  gap_se <- sqrt(sum((si - so)^2))
  data.frame(level = target$level, cluster = target$cluster, groups = length(si), ols, iv, rf, rf_se = sqrt(sum(u^2)), gap = iv - ols, gap_se, p = 2 * pnorm(-abs(iv - ols) / gap_se), per_sd = iv * sd(d$x), ar_low = ci[1] * sd(d$x), ar_high = ci[2] * sd(d$x))
})
write.csv(do.call(rbind, out), "findings/f003_inference/results.csv", row.names = FALSE)
