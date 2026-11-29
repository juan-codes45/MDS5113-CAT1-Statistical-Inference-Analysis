# =====================================================================
# STEP 0: SETUP (run once at the start)
# =====================================================================

# Install the package only if it is missing
if (!requireNamespace("ISwR", quietly = TRUE)) install.packages("ISwR")
library(ISwR)

# Folder to save all plots as PNG files (for pasting into your report)
dir.create("plots", showWarnings = FALSE)

# Helper: draws a plot on screen AND saves it to plots/<name>.png
show_and_save <- function(name, plot_fun, width = 900, height = 700) {
  plot_fun()                                   # show on screen
  png(file.path("plots", paste0(name, ".png")), width = width, height = height)
  plot_fun()                                   # save to file
  invisible(dev.off())
}

# Significance level used throughout
alpha <- 0.05

cat("\nSetup complete. ISwR loaded.\n")
