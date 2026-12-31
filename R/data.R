library(fixest)
setFixest_nthreads(1)
read_input <- function(name, cols) {
  haven::read_dta(paste0("data/deposit/", name, ".dta"), col_select = tidyselect::all_of(cols))
}
elections <- function(level, period) {
  state <- level == "state"
  file <- paste0(if (state) "AC_" else "PC_", period, "-delim_dataset", if (!state) "_select")
  cols <- c("change_incumbentvoteshare", "totalvillconn", if (state) "statedistrict2" else "state2", if (state) "VD01_AC_id" else "PC_no_2001", "stateid", if (period == "pre") "percenteligiblevillage500")
  d <- as.data.frame(read_input(file, cols))[, cols]
  names(d) <- c("y", "x", "fe", "id", "state", if (period == "pre") "z")
  d$unit <- interaction(d$id, d$state, drop = TRUE)
  na.omit(d)
}
booths <- function(radius) {
  read_input(paste0("upboothdataset_", radius, "km"), c("changesp", "treatedpmgsy", "ac_acnname", "uniqueboothid", "hasroad2011", "roadprior2012", "hasroad2001", "ac_id_09", "latitude_x", "longitude_x"))
}
areg <- function(d) {
  feols(y ~ x | fe, d, vcov = ~unit, fixef.rm = "none", ssc = ssc(K.fixef = "full"))
}
