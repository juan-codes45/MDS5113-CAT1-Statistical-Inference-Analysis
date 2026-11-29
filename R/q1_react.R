# =====================================================================
# QUESTION 1
# Do the values of the react data set look reasonably normally
# distributed? Does the mean differ significantly from zero,
# according to a t test?
# =====================================================================
cat("\n\n==================== QUESTION 1 ====================\n")

# ---- Step 1.1: Look at the data ----
cat("\n-- Step 1.1: Structure and summary of 'react' --\n")
str(react)                 # react is a single numeric vector
print(summary(react))
cat("Number of observations:", length(react), "\n")
cat("Mean:", mean(react), "  SD:", sd(react), "\n")

# ---- Step 1.2: Graphical check of normality ----
cat("\n-- Step 1.2: Graphical normality checks --\n")
q1_plots <- function() {
  par(mfrow = c(2, 2))
  hist(react, breaks = 15, freq = FALSE, col = "lightblue",
       main = "Histogram of react", xlab = "react")
  lines(density(react), col = "red", lwd = 2)
  curve(dnorm(x, mean(react), sd(react)), add = TRUE, col = "darkgreen",
        lty = 2, lwd = 2)                                  # normal curve
  legend("topright", c("Density", "Normal"), col = c("red", "darkgreen"),
         lty = c(1, 2), bty = "n", cex = 0.8)
  boxplot(react, main = "Boxplot of react", horizontal = TRUE,
          col = "lightblue")
  qqnorm(react, main = "Normal Q-Q plot of react"); qqline(react, col = "red")
  plot(density(react), main = "Kernel density of react")
  par(mfrow = c(1, 1))
}
show_and_save("Q1_normality_plots", q1_plots)

# ---- Step 1.3: Identify potential outliers ----
cat("\n-- Step 1.3: Outliers (boxplot rule) --\n")
q1_out <- boxplot.stats(react)$out
cat("Outliers flagged by boxplot rule:", q1_out, "\n")

# ---- Step 1.4: One-sample t test, H0: mu = 0 ----
cat("\n-- Step 1.4: One-sample t test (H0: mean = 0) --\n")
q1_t <- t.test(react, mu = 0)
print(q1_t)

# ---- Step 1.5: Automatic interpretation ----
cat("\n-- Step 1.5: Interpretation --\n")
cat(sprintf("t = %.3f, df = %d, p-value = %.4g\n",
            q1_t$statistic, q1_t$parameter, q1_t$p.value))
cat(sprintf("95%% CI for the mean: (%.3f, %.3f)\n",
            q1_t$conf.int[1], q1_t$conf.int[2]))
if (q1_t$p.value < alpha) {
  cat("DECISION: Reject H0. The mean of react differs significantly from zero.\n")
} else {
  cat("DECISION: Fail to reject H0. No significant difference from zero.\n")
}
cat("NOTE: Judge normality from the Q-Q plot/histogram above (look for\n",
    "      heavy tails or outliers). If the data are not reasonably normal,\n",
    "      the t test is only approximate; see the Wilcoxon check below.\n")

# ---- Step 1.6: Robustness check (non-parametric) ----
cat("\n-- Step 1.6: Wilcoxon signed-rank test (robustness check) --\n")
print(wilcox.test(react, mu = 0, conf.int = TRUE))
