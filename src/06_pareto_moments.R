source("src/00_setup.R")
source("src/utils_distributions.R")

alpha_values <- seq(5, 50, by = 1)
beta <- 1

result_df <- data.frame(
  alpha = alpha_values,
  mean = sapply(alpha_values, pareto_mean, beta = beta),
  variance = sapply(alpha_values, pareto_var, beta = beta),
  skewness = sapply(alpha_values, pareto_skewness),
  kurtosis = sapply(alpha_values, pareto_kurtosis)
)

write.csv(result_df, file.path("output/data", "pareto_moments.csv"), row.names = FALSE)

plot_mean <- ggplot(result_df, aes(alpha, mean)) +
  geom_line(color = "steelblue", linewidth = 1) +
  labs(title = "Pareto Mean vs Alpha", x = expression(alpha), y = "Mean")

plot_var <- ggplot(result_df, aes(alpha, variance)) +
  geom_line(color = "firebrick", linewidth = 1) +
  labs(title = "Pareto Variance vs Alpha", x = expression(alpha), y = "Variance")

plot_skew <- ggplot(result_df, aes(alpha, skewness)) +
  geom_line(color = "darkgreen", linewidth = 1) +
  labs(title = "Pareto Skewness vs Alpha", x = expression(alpha), y = "Skewness")

plot_kurt <- ggplot(result_df, aes(alpha, kurtosis)) +
  geom_line(color = "purple", linewidth = 1) +
  labs(title = "Pareto Kurtosis vs Alpha", x = expression(alpha), y = "Kurtosis")

combined <- gridExtra::grid.arrange(plot_mean, plot_var, plot_skew, plot_kurt, ncol = 2)

ggsave(
  file.path("output/figures", "pareto_moments.png"),
  combined,
  width = 10,
  height = 8,
  dpi = 300
)