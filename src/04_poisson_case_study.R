source("src/00_setup.R")

set.seed(123)

lambda <- 10
incidents <- rpois(7, lambda = lambda)

days <- factor(
  c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"),
  levels = c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday")
)

df <- data.frame(day = days, incidents = incidents)

plot_incidents <- ggplot(df, aes(x = day, y = incidents)) +
  geom_col(fill = "pink", color = "black") +
  labs(
    title = "Simulated Weekly Road Incidents",
    x = "Day of the Week",
    y = "Number of Incidents"
  ) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

save_plot(plot_incidents, "poisson_case_study.png", width = 8, height = 5)

write.csv(df, file.path("output/data", "poisson_case_study.csv"), row.names = FALSE)