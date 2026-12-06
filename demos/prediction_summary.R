################################################################################
# Prediction summary inspection
# Author: Giordano Jacuzzi, 2026
# 
## ---- pqc-setup ----
################################################################################

source(here("demos", "setup.R"))

audio_dir   <- here("data", "audio")
results_dir <- here("output", "predictions")

## ---- pqc-match ----
audio_files  <- list.files(audio_dir, pattern = "\\.wav$", recursive = TRUE)
result_files <- list.files(results_dir, pattern = "\\.txt$", recursive = TRUE, full.names = TRUE)

# BirdNET names each results file after its audio file:
#   SITE01_20250601_050000.wav -> SITE01_20250601_050000.BirdNET.results.csv
audio_ids  <- tools::file_path_sans_ext(basename(audio_files))
result_ids <- sub("\\.BirdNET.*$", "", basename(result_files))

## ---- pqc-load ----
preds <- bind_rows(lapply(result_files, function(f) {
  read_tsv(f) |> clean_names()
}))

library(dplyr)
library(ggplot2)

# How many species predictions overall?
sp <- preds %>% filter(species_code != "nocall") # drop BirdNET's "nocall" placeholders for silence
table(sp$common_name) |> sort()

# At what confidence scores?
ggplot(sp, aes(confidence)) +
  geom_histogram(binwidth = 0.05, boundary = 0) +
  geom_vline(xintercept = 0.5, colour = "gray70") +
  facet_wrap(~ common_name, scales = "free_y") +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(breaks = function(x) { b <- pretty(x); b[b == round(b)] }) +
  labs(x = "Confidence score", y = "Number of predictions")

# How many above a given score threshold?
threshold = 0.75
sp_thresholded = sp %>% filter(confidence > threshold)
table(sp_thresholded$common_name) |> sort()

# How many total predictions per file?
sp %>% count(file = basename(begin_path), name = "n_preds", sort = TRUE)

# How many predictions per species per file?
sp %>%
  count(file = basename(begin_path), common_name) %>%
  pivot_wider(names_from = common_name, values_from = n, values_fill = 0)
