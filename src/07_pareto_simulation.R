source("src/00_setup.R")
source("src/utils_distributions.R")

set.seed(123)

alpha <- 5
beta <- 1
n <- 10000

x_grid <- seq(beta + 0.1, 6, by = 0.01)
density_values <- pareto_pdf(x_grid, alpha, beta)

sample_pareto <- rpareto_custom(n, alpha, beta)

moments_summary <- data.frame(
  mean = mean(sample_pareto),
  variance = var(sample_pareto),
  skewness = moments::skewness(sample_pareto),
  kurtosis = moments::kurtosis(sample_pareto),
  q1 = quantile(sample_pareto, 0.25),
  q3 = quantile(sample_pareto, 0.75),
  iqr = IQR(sample_pareto)
)

plot(
  x_grid, density_values, type = "l", lwd = 2, col = "blue",
  main = "Pareto Distribution: Moments and IQR",
  xlab = "Value", ylab = "Density", xlim = c(0, 6)
)

abline(v = moments_summary$mean, col = "red", lwd = 2)
abline(v = moments_summary$q1, col = "orange", lwd = 2, lty = 2)
abline(v = moments_summary$q3, col = "orange", lwd = 2, lty = 2)

legend(
  "topright",
  legend = c("Density", "Mean", "Q1", "Q3"),
  col = c("blue", "red", "orange", "orange"),
  lwd = 2,
  lty = c(1, 1, 2, 2),
  bg = "white"
)

write.csv(moments_summary, file.path("output/data", "pareto_simulation_summary.csv"), row.names = FALSE)