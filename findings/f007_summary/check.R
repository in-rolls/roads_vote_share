source("R/data.R")
d <- read_input("upboothdataset_1km", c("changesp", "treatedpmgsy", "changebjpvote", "change_turnout"))
summary_row <- function(x) {
  v <- na.omit(x)
  c(mean = mean(v), sd = sd(v), min = min(v), max = max(v), n = length(v))
}
out <- t(vapply(d, summary_row, numeric(5)))
write.csv(out, "findings/f007_summary/results.csv")
pc <- elections("national", "post")
stopifnot(round(mean(pc$y), 3) == -11.945, round(sd(pc$y), 3) == 16.325, nrow(pc) == 320, round(mean(pc$x), 3) == 8.341)
