# Data

| File | What it is |
|------|------------|
| `audio/` | Workshop test recordings. Not in git: download them (link in the slides) and unzip here. |
| `example_test_dataset.csv` | **Simulated.** Multi-class test dataset: one row per annotated clip × species, with `confidence` (classifier score) and `present` (1/0). Used in Section 5. |
| `example_hour_predictions.csv` | **Simulated.** BirdNET-style output (`--rtype csv`, `--min_conf 0.1`) for one hour-long recording. Used in Section 6. |
| `example_validation.csv` | **Simulated.** Single-class test dataset: reviewed predictions with `outcome` 1 = correct, 0 = incorrect. Used in Section 6.2. |

The simulated files exist so every demo script runs out of the box. Replace them with real data from the workshop recordings when it's ready, keeping the same column names, or update the scripts to match.
