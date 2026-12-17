# Analysis

## Run order

Paths are built with `here::here()` from the repository root, so scripts work when knit or run chunk by chunk.

| Step | Script | Reads | Writes |
|---|---|---|---|
| 1 | `election_math_functions.Rmd` | `data/clean/` | `output/results/election_analysis.rds`; prints the values for the paper's tables |
| 2 | `election_math_graphs.Rmd` | `output/results/election_analysis.rds` | 11 figures in `output/figures/` |
| 3 | `uncertainty_simulation.Rmd` | `data/clean/` | `output/results/uncertainty_simulation.rds` and the two `ldd_error_*.png` figures |

Step 3 takes about three minutes and does not need steps 1 or 2 to be run first. `hispanic_four_year_growth_avg.Rmd` stands alone; it needs a Census API key and saves no files.

## Folders

- `R/`: code shared by steps 1 and 3. `decomposition_functions.R` holds the vote table, LDD and RCVD functions; `pew_data.R` holds the vote totals and Pew data.
- `data/raw/`: Pew validated voter tables as downloaded
- `data/clean/`: CSV files the scripts read
- `data/workbook/`: `election_margin_mix_v3.xlsx`, the source of the worked example and robustness tables
- `output/figures/`: current figures. `main.tex` uses these filenames, except `rate_mix_chart.png`, which is kept but not in the paper, and the two `ldd_error_*.png` figures.
- `output/results/`: saved `.rds` results
- `output/reports/`: written reports on results
- `archive/`: retired scripts and older figures. `figures_a/` was `analysis/archive/` and `figures_b/` was `analysis/figures/archive/`; the filenames match but the images differ. Nothing here feeds the paper.

The inputs for the worked example and robustness tables are typed into `election_math_functions.Rmd`, so no script reads the workbook.
