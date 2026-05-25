source("src/00_setup.R")
source("src/utils_distributions.R")

pareto_data <- function(alpha, beta, n = 1000) {
  x <- seq(beta, 10 * beta, length.out = n)
  y <- pareto_pdf(x, alpha, beta)
  data.frame(x = x, y = y, alpha = factor(alpha), beta = factor(beta))
}

params <- expand.grid(alpha = c(1, 2, 3), beta = c(1, 2))
data_list <- lapply(seq_len(nrow(params)), function(i) {
  pareto_data(params$alpha[i], params$beta[i])
})

df <- do.call(rbind, data_list)

plot_pareto <- ggplot(df, aes(x = x, y = y, color = alpha, linetype = beta)) +
  geom_line(linewidth = 1) +
  scale_y_continuous(trans = "log10") +
  labs(
    title = "Pareto Density for Different Values of Alpha and Beta",
    x = "x",
    y = "Density",
    color = expression(alpha),
    linetype = expression(beta)
  )

save_plot(plot_pareto, "pareto_density_grid.png", width = 9, height = 6)