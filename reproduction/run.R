source("R/data.R")
p <- read.csv("reproduction/published.csv")
rows <- lapply(seq_len(nrow(p)), function(i) {
  a <- p[i, ]
  d <- elections(a$level, a$period)
  if (a$cluster != "constituency") d$unit <- d$fe
  if (a$table == 1) {
    m <- areg(d)
    f <- s <- NA_real_
  } else {
    m <- feols(y ~ 1 | fe | x ~ z, d, vcov = ~unit, fixef.rm = "none", ssc = ssc(K.adj = FALSE, G.adj = FALSE))
    stage <- areg(transform(d, y = x, x = z))
    f <- coef(stage)[1]
    s <- se(stage)[1]
  }
  data.frame(n = nobs(m), mean = mean(d$y), sd = sd(d$x), b = coef(m)[1], se = se(m)[1], first = f, first_se = s, F = (f / s)^2)
})
out <- cbind(p[, 1:5], do.call(rbind, rows))
print(out, digits = 5)
write.csv(out, "reproduction/elections.csv", row.names = FALSE)
stopifnot(out$n == p$n, round(out$b, 3) == p$b, round(out$se, 3) == p$se, round(out$F[5:8], 2) == p$first_F[5:8], round(out$first[5:8], 3) == p$first[5:8], round(out$first_se[5:8], 3) == p$first_se[5:8])
up <- lapply(c("1", "2", "25"), function(r) {
  d <- booths(r)
  do.call(rbind, lapply(c("all", "hasroad2011", "roadprior2012", "hasroad2001"), function(sample) {
    a <- if (sample == "all") d else d[which(d[[sample]] == 0), ]
    m <- areg(transform(a, y = changesp, x = treatedpmgsy, fe = ac_acnname, unit = uniqueboothid))
    data.frame(radius_km = if (r == "25") 2.5 else as.numeric(r), sample, n = nobs(m), units = length(unique(a$uniqueboothid[!is.na(a$changesp)])), b = coef(m), se = se(m), mean = mean(a$changesp, na.rm = TRUE))
  }))
})
up <- do.call(rbind, up)
print(up, digits = 5)
write.csv(up, "reproduction/booths.csv", row.names = FALSE)
stopifnot(
  up$n == c(93017, 41237, 64755, 47569, 97674, 66331, 43035, 75989, 99120, 74726, 33751, 83194),
  round(up$b * 1000) == c(62, -121, -57, -73, -251, -553, -715, -363, -112, -340, -578, -159),
  round(up$se * 1000) == c(164, 236, 208, 221, 124, 143, 214, 135, 119, 132, 235, 126)
)
pre <- lapply(1:5, function(i) {
  state <- i <= 3
  cols <- c(c("changerulingparty", "changebjp", "changeturnout", "changebjp", "changeturnout")[i], "percenteligiblevillage500", if (state) "VD01_AC_id" else "PC_no_2001", "stateid", if (state) "statedistrict")
  d <- as.data.frame(read_input(if (state) "pretrends_change" else "pretrends_pcchange", cols))[, cols]
  names(d) <- c("y", "x", "id", "state", if (state) "fe")
  if (!state) d$fe <- d$state
  m <- areg(transform(d, unit = interaction(id, state)))
  data.frame(column = i, outcome = cols[1], n = nobs(m), b = coef(m), se = se(m))
})
pre <- do.call(rbind, pre)
print(pre)
write.csv(pre, "reproduction/pretrends.csv", row.names = FALSE)
stopifnot(pre$n == c(1783, 1525, 2405, 280, 280), round(pre$b * 1000) == c(-50, 36, -14, 25, -11), round(pre$se * 1000) == c(32, 37, 12, 39, 20))
