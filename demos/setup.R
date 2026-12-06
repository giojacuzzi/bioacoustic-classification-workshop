################################################################################
# Global configuration, packages, data, and helper functions sourced by the demo scripts
# Author: Giordano Jacuzzi, 2026
# 
################################################################################

# Load required packages (automatically install any missing) -------------------

if (!exists("pkgs", envir = .GlobalEnv)) {
  message("Loading required packages (automatically installing any missing)")
  pkgs = c(
    # data manipulation
    "tidyverse",        # general purpose
    # visualization and plotting
    "ggplot2",
    # statistics
    "PRROC",            # classifier performance evaluation
    # utility
    "janitor",          # data cleaning and formatting
    "here",             # directory navigation
    "crayon",           # console warnings
    "progress"          # dynamic progress bar
  )
  print(sapply(pkgs, function(pkg) {
    if (!pkg %in% installed.packages()[, "Package"]) install.packages(pkg, dependencies = TRUE)
    library(pkg, character.only = TRUE)
    as.character(packageVersion(pkg)) # print package version
  }))
}

# Helper functions -------------------------------------------------------------

# Confidence score to logit scale (i.e. `qlogis`)
conf_to_logit = function(c) {
  c = min(max(c, 0.00001), 1.0 - 0.00001) # prevent undefined logit for extreme scores due to rounding error
  return(log(c / (1 - c)))
}

# Logit to confidence score scale (i.e. `plogis`)
logit_to_conf = function(l) {
  return(1 / (1 + exp(-l)))
}

# Simulate species data for demonstration
simulate_eval_data = function(seed = 1,
                              n = 100,
                              b0 = -4, # intercept (log-odds of true positive at score = 0)
                              b1 =  8 # slope (log-odds per unit score)
                              ){
  set.seed(seed)
  eval_data = tibble(
    score = rbeta(n, shape1 = 1.2, shape2 = 1.5)
  ) %>% mutate(
    presence = rbinom(n, size = 1, prob = plogis(b0 + b1 * score))
  ) %>% arrange(score)
}

# Set ggplot theme -------------------------------------------------------------

theme_sleek = function(base_size = 11, base_family = "") {
  half_line = base_size/2
  theme_light(base_size = base_size, base_family = base_family) +
    theme(
      panel.grid.major = element_blank(),
      panel.grid.minor = element_blank(),
      axis.ticks.length = unit(half_line / 2.2, "pt"),
      strip.background = element_rect(fill = NA, colour = NA),
      strip.text.x = element_text(colour = "grey30"),
      strip.text.y = element_text(colour = "grey30"),
      axis.text = element_text(colour = "grey30"),
      axis.title = element_text(colour = "grey30"),
      legend.title = element_text(colour = "grey30", size = rel(0.9)),
      panel.border = element_rect(fill = NA, colour = "grey70", linewidth = 1),
      legend.key.size = unit(0.9, "lines"),
      legend.text = element_text(size = rel(0.7), colour = "grey30"),
      legend.key = element_rect(colour = NA, fill = NA),
      legend.background = element_rect(colour = NA, fill = NA),
      plot.title = element_text(colour = "grey30", size = rel(1)),
      plot.subtitle = element_text(colour = "grey30", size = rel(.85))
    )
}
theme_set(theme_sleek())
