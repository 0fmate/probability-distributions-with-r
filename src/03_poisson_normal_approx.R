source("src/00_setup.R")

lambda_values <- c(5, 10, 20, 50, 100)
plots <- vector("list", length(lambda_values))

for (i in seq_along(lambda_values)) {
  lambda <- lambda_values[i]
  
  x_pois <- seq(0, lambda * 3, by = 1)
  y_pois <- dpois(x_pois, lambda = lambda)
  
  x_norm <- seq(0, lambda * 3, by = 0.1)
  y_norm <- dnorm(x_norm, mean = lambda, sd = sqrt(lambda))
  
  df_pois <- data.frame(x = x_pois, density = y_pois, distribution = "Poisson")
  df_norm <- data.frame(x = x_norm, density = y_norm, distribution = "Normal")
  df <- rbind(df_pois, df_norm)
  
  plots[[i]] <- ggplot(df, aes(x = x, y = density, color = distribution)) +
    geom_line(linewidth = 1) +
    labs(
      title = paste("Poisson vs Normal Approximation (lambda =", lambda, ")"),
      x = "x",
      y = "Density"
    ) +
    scale_color_manual(values = c("Poisson" = "darkgreen", "Normal" = "orange"))
}

combined <- do.call(gridExtra::grid.arrange, c(plots, ncol = 1))

ggsave(
  file.path("output/figures", "poisson_normal_approx.png"),
  combined,
  width = 9,
  height = 16,
  dpi = 300
)