to_zeroone <- function(x) {
  x[x > 0] <- 1
  return(x)
}