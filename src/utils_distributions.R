pareto_pdf <- function(x, alpha, beta) {
  ifelse(x >= beta, alpha * beta^alpha / x^(alpha + 1), 0)
}

pareto_cdf <- function(x, alpha, beta) {
  ifelse(x < beta, 0, 1 - (beta / x)^alpha)
}

rpareto_custom <- function(n, alpha, beta) {
  u <- runif(n)
  beta / (1 - u)^(1 / alpha)
}

pareto_mean <- function(alpha, beta) {
  if (alpha <= 1) return(Inf)
  alpha * beta / (alpha - 1)
}

pareto_var <- function(alpha, beta) {
  if (alpha <= 2) return(Inf)
  alpha * beta^2 / ((alpha - 1)^2 * (alpha - 2))
}

pareto_skewness <- function(alpha) {
  if (alpha <= 3) return(Inf)
  (2 * (1 + alpha) / (alpha - 3)) * sqrt((alpha - 2) / alpha)
}

pareto_kurtosis <- function(alpha) {
  if (alpha <= 4) return(Inf)
  6 * (alpha^3 + alpha^2 - 6 * alpha - 2) / (alpha * (alpha - 3) * (alpha - 4))
}