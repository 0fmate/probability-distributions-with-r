required_packages <- c("ggplot2", "gridExtra", "dplyr", "moments", "VGAM")

install_if_missing <- function(pkgs) {
  missing <- pkgs[!(pkgs %in% installed.packages()[, "Package"])]
  if (length(missing) > 0) {
    # set a CRAN mirror explicitly when running from Rscript
    options(repos = c(CRAN = "https://cloud.r-project.org"))
    install.packages(missing, dependencies = TRUE)
  }
}

install_if_missing(required_packages)

invisible(lapply(required_packages, library, character.only = TRUE))

if (!dir.exists("output")) dir.create("output")
if (!dir.exists("output/figures")) dir.create("output/figures", recursive = TRUE)
if (!dir.exists("output/data")) dir.create("output/data", recursive = TRUE)

theme_set(theme_minimal())

save_plot <- function(plot_obj, filename, width = 9, height = 6, dpi = 300) {
  ggsave(
    filename = file.path("output/figures", filename),
    plot = plot_obj,
    width = width,
    height = height,
    dpi = dpi
  )
}