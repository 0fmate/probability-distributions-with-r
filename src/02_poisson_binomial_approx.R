source("src/00_setup.R")

N_values <- c(7, 15, 50, 100, 500)
p_values <- c(0.3, 0.1, 0.02, 0.01, 0.005)

plots <- vector("list", length(N_values))

for (i in seq_along(N_values)) {
  N <- N_values[i]
  p <- p_values[i]
  lambda <- N * p
  
  x_bin <- 0:N
  y_bin <- dbinom(x_bin, size = N, prob = p)
  
  x_pois <- 0:round(lambda * 3 + 10)
  y_pois <- dpois(x_pois, lambda = lambda)
  
  df_bin <- data.frame(x = x_bin, density = y_bin, distribution = "Binomial")
  df_pois <- data.frame(x = x_pois, density = y_pois, distribution = "Poisson")
  df <- rbind(df_bin, df_pois)
  
  plots[[i]] <- ggplot(df, aes(x = x, y = density, color = distribution)) +
    geom_line(linewidth = 1) +
    labs(
      title = paste("Binomial vs Poisson Approximation (N =", N, ", p =", p, ")"),
      x = "x",
      y = "Probability"
    ) +
    scale_color_manual(values = c("Binomial" = "steelblue", "Poisson" = "firebrick"))
}

combined <- do.call(gridExtra::grid.arrange, c(plots, ncol = 1))

ggsave(
  file.path("output/figures", "binomial_poisson_approx.png"),
  combined,
  width = 9,
  height = 16,
  dpi = 300
)