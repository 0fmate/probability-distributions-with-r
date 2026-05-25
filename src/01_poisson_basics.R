source("src/00_setup.R")

lambda_values <- c(5, 15, 70, 100)

data_prob <- data.frame(
  x = rep(0:100, length(lambda_values)),
  lambda = rep(lambda_values, each = 101)
)
data_prob$prob <- dpois(data_prob$x, lambda = data_prob$lambda)

data_cdf <- data.frame(
  x = rep(0:100, length(lambda_values)),
  lambda = rep(lambda_values, each = 101)
)
data_cdf$cdf <- ppois(data_cdf$x, lambda = data_cdf$lambda)

plot_pmf <- ggplot(data_prob, aes(x = x, y = prob, color = factor(lambda))) +
  geom_line(linewidth = 1) +
  labs(
    title = "Poisson Probability Mass Function",
    x = "x",
    y = "PMF",
    color = expression(lambda)
  )

plot_cdf <- ggplot(data_cdf, aes(x = x, y = cdf, color = factor(lambda))) +
  geom_line(linewidth = 1) +
  labs(
    title = "Poisson Cumulative Distribution Function",
    x = "x",
    y = "CDF",
    color = expression(lambda)
  )

grid_plot <- gridExtra::grid.arrange(plot_pmf, plot_cdf, nrow = 2)

ggsave(
  file.path("output/figures", "poisson_pmf_cdf.png"),
  grid_plot,
  width = 9,
  height = 10,
  dpi = 300
)