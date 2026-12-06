################################################################################
# Prediction data quality check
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

# Audio files with no results file (failed or skipped)
setdiff(audio_ids, result_ids)

## ---- pqc-load ----
preds <- bind_rows(lapply(result_files, function(f) {
  d = read_tsv(f) |> clean_names()
  d$result_file = f
  d
}))

## ---- pqc-empty ----
# Results files with zero predictions: real silence, or a problem with the audio?
setdiff(basename(result_files), unique(basename(preds$result_file)))
