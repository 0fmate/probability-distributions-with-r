source("src/00_setup.R")
source("src/utils_distributions.R")

alphas <- c(1, 2, 3)
betas <- c(1, 2, 3)
x <- seq(0, 10, by = 0.1)

df_list <- list()
k <- 1

for (alpha in alphas) {
  for (beta in betas) {
    df_list[[k]] <- data.frame(
      x = x,
      cdf = pareto_cdf(x, alpha, beta),
      alpha = factor(alpha),
      beta = factor(beta)
    )
    k <- k + 1
  }
}

df <- do.call(rbind, df_list)

plot_cdf <- ggplot(df, aes(x = x, y = cdf, color = alpha, linetype = beta)) +
  geom_line(linewidth = 1) +
  labs(
    title = "Pareto CDF for Different Values of Alpha and Beta",
    x = "x",
    y = "CDF",
    color = expression(alpha),
    linetype = expression(beta)
  )

save_plot(plot_cdf, "pareto_cdf_grid.png", width = 9, height = 6)