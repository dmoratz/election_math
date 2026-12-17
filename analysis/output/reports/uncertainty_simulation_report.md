# Sampling-uncertainty simulation, 2020 vs 2024: results report

December 17, 2026. This report is the source for new `.tex` tables. All numbers come from `analysis/uncertainty_simulation.Rmd` (10,000 draws per run, seed 3184).

> **MARKED CHANGE FROM THE HANDOFF: variance of the rate draws.**
> The handoff's Step 2 specified `p0 * (1 - p0) / n_eff`. **This simulation uses `0.25 / n_eff` instead**, approved by Donald on December 17, 2026 before the simulation was run. The same change applies to `s2` in Step 4, which is `4 * 0.25 / n_eff` rather than `4 * p0 * (1 - p0) / n_eff`.
>
> - **Why:** the effective sample sizes are backed out of Pew's margins of error at 0.25. Drawing at 0.25 reproduces those published margins exactly. The original formula shrinks them for lopsided groups; for Black voters in 2020 it would turn a margin of 5.7 points into about 3.1.
> - **Consistency:** the handoff's own expected ranges match 0.25, not the Step 2 formula.
> - **Effect:** wider ranges, mostly for Black voters. The run A range for the Black rate is about -4.9M to -0.1M, against about -4.1M to -0.9M under the original formula (both from the variance formulas).
> - **Any text or table note describing the method should state 0.25.**

## Main results

- **Signed total LDD error:** 0.60M at the published inputs. The 95% range includes zero in both runs: -0.24M to 1.47M in run A, and -0.48M to 1.77M in run B.
- **Absolute total LDD error:** 1.26M at the published inputs, with a range of 0.54M to 2.14M in run A and 0.69M to 2.71M in run B. An absolute total cannot be negative, so a range above zero is not by itself evidence of error.
- **By group:** in run A the LDD error range excludes zero for Black, Hispanic and Other voters. In run B it excludes zero only for Other voters.
- **Total RCVD composition is negative** in 100% of run A draws (10,000 of 10,000) and 88.81% of run B draws (8,881 of 10,000). The run B range, -2.92M to 0.68M, includes zero.
- **Total RCVD rate** is negative throughout the 95% range in both runs.

## How to read the tables

- **Run A:** rates drawn, shares fixed at published values. **Run B:** rates and shares drawn.
- **Columns:** value at the published inputs, mean across draws, and 2.5th and 97.5th percentiles. Columns 2 to 5 are in millions of votes; the last four are the same values in votes. Round from the vote columns if more digits are needed.
- **Sign:** positive favors Democrats for the RCVD components. The LDD error is Calc minus Actual, matching "Var to Act" in `tab_2020_2024_decomp.tex`. The R function `derivative_analysis()` returns the opposite sign, and the script flips it.
- **Total** is the signed sum of group errors. **Total (absolute)** sums the absolute values of the group errors within each draw, and applies only to the LDD error.
- **Percentiles do not add up:** group percentiles will not sum to the Total row's percentiles.
- **Names:** "Composition" is `Mix` in the R code. "Volume" is the RCVD volume component.
- **Total volume has no spread** because each year's national margin and vote total are both held fixed.

## Run A: rates drawn, shares fixed

### Run A: RCVD Rate 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -2.50 | -2.50 | -4.84 | -0.10 | -2,499,545 | -2,501,254 | -4,844,830 | -95,474 |
| Hispanic | -3.54 | -3.51 | -5.88 | -1.22 | -3,536,690 | -3,514,484 | -5,878,493 | -1,217,294 |
| Asian | -1.40 | -1.40 | -2.99 | 0.20 | -1,397,964 | -1,399,261 | -2,989,892 | 196,620 |
| Other | -0.94 | -0.94 | -1.74 | -0.14 | -935,182 | -941,198 | -1,742,983 | -139,413 |
| White | 0.00 | -0.01 | -3.30 | 3.34 | -1 | -13,968 | -3,296,985 | 3,343,989 |
| Total | -8.37 | -8.37 | -8.90 | -7.83 | -8,369,383 | -8,370,165 | -8,901,124 | -7,834,521 |

### Run A: RCVD Composition 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -0.97 | -0.97 | -1.10 | -0.84 | -970,038 | -969,659 | -1,098,507 | -842,407 |
| Hispanic | 0.00 | 0.00 | -0.01 | 0.02 | 4,760 | 4,870 | -10,717 | 20,305 |
| Asian | 0.01 | 0.01 | 0.00 | 0.02 | 11,012 | 10,950 | 1,609 | 20,162 |
| Other | -0.43 | -0.42 | -0.93 | 0.07 | -425,244 | -424,913 | -927,145 | 74,469 |
| White | 0.24 | 0.24 | 0.20 | 0.28 | 244,273 | 244,296 | 204,882 | 283,910 |
| Total | -1.14 | -1.13 | -1.67 | -0.60 | -1,135,239 | -1,134,455 | -1,670,098 | -603,498 |

### Run A: RCVD Volume 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -0.22 | -0.22 | -0.25 | -0.19 | -223,392 | -223,305 | -252,978 | -194,000 |
| Hispanic | -0.01 | -0.01 | -0.04 | 0.02 | -9,756 | -9,982 | -41,617 | 21,966 |
| Asian | -0.02 | -0.02 | -0.04 | 0.00 | -22,570 | -22,444 | -41,325 | -3,298 |
| Other | 0.02 | 0.02 | 0.00 | 0.04 | 17,259 | 17,246 | -3,022 | 37,629 |
| White | 0.28 | 0.28 | 0.23 | 0.33 | 279,897 | 279,924 | 234,762 | 325,316 |
| Total | 0.04 | 0.04 | 0.04 | 0.04 | 41,439 | 41,439 | 41,439 | 41,439 |

### Run A: LDD Error 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -0.28 | -0.28 | -0.51 | -0.03 | -275,391 | -275,558 | -513,159 | -31,349 |
| Hispanic | -0.04 | -0.04 | -0.06 | -0.01 | -36,666 | -36,433 | -61,193 | -12,343 |
| Asian | -0.01 | -0.01 | -0.03 | 0.00 | -14,306 | -14,321 | -30,989 | 2,409 |
| Other | 0.93 | 0.93 | 0.13 | 1.72 | 926,192 | 932,212 | 134,547 | 1,724,584 |
| White | 0.01 | 0.00 | -0.12 | 0.13 | 5,007 | 4,475 | -120,020 | 131,794 |
| Total | 0.60 | 0.61 | -0.24 | 1.47 | 604,834 | 610,375 | -244,981 | 1,470,553 |
| Total (absolute) | 1.26 | 1.31 | 0.54 | 2.14 | 1,257,562 | 1,313,013 | 537,031 | 2,139,689 |


## Run B: rates and shares drawn

### Run B: RCVD Rate 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -2.50 | -2.51 | -4.90 | -0.03 | -2,499,545 | -2,512,721 | -4,896,295 | -34,707 |
| Hispanic | -3.54 | -3.54 | -5.88 | -1.21 | -3,536,690 | -3,536,183 | -5,876,858 | -1,207,998 |
| Asian | -1.40 | -1.39 | -3.00 | 0.20 | -1,397,964 | -1,386,754 | -2,996,924 | 199,951 |
| Other | -0.94 | -0.93 | -1.80 | -0.14 | -935,182 | -934,387 | -1,804,404 | -136,476 |
| White | 0.00 | -0.02 | -3.52 | 3.47 | -1 | -15,083 | -3,519,040 | 3,471,675 |
| Total | -8.37 | -8.39 | -10.19 | -6.59 | -8,369,383 | -8,385,129 | -10,185,353 | -6,586,756 |

### Run B: RCVD Composition 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -0.97 | -0.96 | -2.45 | 0.50 | -970,038 | -959,833 | -2,449,604 | 504,303 |
| Hispanic | 0.00 | 0.00 | -0.12 | 0.14 | 4,760 | 4,872 | -122,407 | 143,909 |
| Asian | 0.01 | 0.01 | -0.26 | 0.28 | 11,012 | 10,498 | -255,297 | 278,668 |
| Other | -0.43 | -0.42 | -1.00 | 0.07 | -425,244 | -424,574 | -999,598 | 73,756 |
| White | 0.24 | 0.25 | -0.11 | 0.64 | 244,273 | 249,546 | -110,072 | 643,449 |
| Total | -1.14 | -1.12 | -2.92 | 0.68 | -1,135,239 | -1,119,491 | -2,917,862 | 680,737 |

### Run B: RCVD Volume 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -0.22 | -0.22 | -0.26 | -0.19 | -223,392 | -223,189 | -258,850 | -189,807 |
| Hispanic | -0.01 | -0.01 | -0.04 | 0.02 | -9,756 | -9,752 | -41,752 | 21,952 |
| Asian | -0.02 | -0.02 | -0.04 | 0.00 | -22,570 | -22,600 | -42,140 | -3,958 |
| Other | 0.02 | 0.02 | 0.00 | 0.04 | 17,259 | 17,225 | -3,027 | 38,410 |
| White | 0.28 | 0.28 | 0.23 | 0.33 | 279,897 | 279,754 | 232,682 | 326,112 |
| Total | 0.04 | 0.04 | 0.04 | 0.04 | 41,439 | 41,439 | 41,439 | 41,439 |

### Run B: LDD Error 

| Group | Published | Mean | 2.5th | 97.5th | Published (votes) | Mean (votes) | 2.5th (votes) | 97.5th (votes) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | -0.28 | -0.27 | -0.76 | 0.08 | -275,391 | -267,178 | -755,217 | 75,997 |
| Hispanic | -0.04 | -0.04 | -0.56 | 0.48 | -36,666 | -35,547 | -561,292 | 483,789 |
| Asian | -0.01 | -0.01 | -0.39 | 0.37 | -14,306 | -12,178 | -393,999 | 366,251 |
| Other | 0.93 | 0.93 | 0.12 | 1.88 | 926,192 | 925,624 | 118,577 | 1,876,077 |
| White | 0.01 | 0.00 | -0.16 | 0.13 | 5,007 | -2,387 | -162,241 | 131,688 |
| Total | 0.60 | 0.61 | -0.48 | 1.77 | 604,834 | 608,334 | -476,668 | 1,772,118 |
| Total (absolute) | 1.26 | 1.58 | 0.69 | 2.71 | 1,257,562 | 1,580,674 | 686,759 | 2,707,314 |

## Share of draws with negative total RCVD composition

| Run | Share negative | Draws |
|---|---:|---:|
| A: rates drawn, shares fixed | 100.00% | 10,000 of 10,000 |
| B: rates and shares drawn | 88.81% | 8,881 of 10,000 |

## Inputs

| Group | MOE 2020 | MOE 2024 | Effective n 2020 | Effective n 2024 | Dem. two-party share 2020 | Dem. two-party share 2024 | Share of voters 2020 | Share of voters 2024 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Black | 5.7 | 5.0 | 296 | 384 | 92.0% | 84.7% | 11.0% | 10.1% |
| Hispanic | 6.0 | 5.3 | 267 | 342 | 62.9% | 51.5% | 10.0% | 10.1% |
| Asian | 10.8 | 7.5 | 82 | 171 | 70.0% | 58.8% | 4.0% | 4.0% |
| Other | 10.1 | 8.1 | 94 | 146 | 58.3% | 43.3% | 2.0% | 4.0% |
| White | 1.8 | 1.7 | 2,964 | 3,323 | 43.9% | 43.9% | 73.0% | 71.7% |
| Total | | | 3,703 | 4,366 | | | 100% | 100% |

Margins of error are Pew's 95% margins on a candidate's share, in percentage points. Shares of voters are rescaled to sum to one (Pew's 2024 shares sum to 99%). Two-party vote totals are fixed at 155,507,476 (2020) and 152,320,193 (2024).

## Checks

| Check | Result |
|---|---|
| Margins of error match the handoff table | Pass |
| Effective sample sizes match | Pass |
| Published inputs reproduce the paper's 2020 to 2024 decomposition | Pass |
| National margin holds on every draw (tolerance 1e-12) | Pass |
| Run A means are within 4 standard errors of the published values | Pass, all 24 quantities |
| Run A ranges match the handoff's expected ranges | Pass, all within 0.1M |
| Independent recalculation of every draw from its saved inputs | Pass, within 3 votes (the pipeline rounds votes to whole numbers) |
| Full rerun gives identical results | Pass |

Run A ranges against those expected in the handoff, in millions:

| Quantity | Expected | Simulated |
|---|---|---|
| Total rate | -8.9 to -7.8 | -8.90 to -7.83 |
| Total composition | -1.7 to -0.6 | -1.67 to -0.60 |
| Hispanic rate | -5.9 to -1.2 | -5.88 to -1.22 |
| Black rate | -4.9 to -0.1 | -4.84 to -0.10 |
| White rate | -3.3 to 3.3 | -3.30 to 3.34 |

## Differences and limits to know about

1. **Rate variance is 0.25 / n_eff**, as marked at the top.
2. **The absolute total is exempt from the run A mean check.** Absolute values are not linear, so its mean (1.31M) sits above its published value (1.26M) as expected.
3. **A few draws exceed a 100-point margin.** The normal draws are unbounded, and using 0.25 makes this possible for Black voters in 2020: 20 of 10,000 draws in run A and 12 of 10,000 in run B. They were kept, not truncated. Dropping them moves the total LDD error percentiles by less than 1,000 votes, and the Black rate percentiles by less than 30,000.
4. **The national margins held are the ones Pew's inputs imply, not the certified ones.** Step 4 defines them this way. They are +4.81 points in 2020 (certified two-party: +4.54) and -1.30 in 2024 (certified: -1.50). Text should not say the draws reproduce the certified margin.
5. **Run B's shares use the effective sample sizes backed out of the vote-choice margins.** Pew publishes no intervals for the shares.

## Files

- `analysis/uncertainty_simulation.Rmd`: the script
- `analysis/output/results/uncertainty_simulation.rds`: results tables and all raw draws. `results_rates_only` and `results_rates_shares` hold the tables above in votes, plus standard deviations.
- `analysis/output/figures/ldd_error_rates_only.png`: LDD error figure, run A
- `analysis/output/figures/ldd_error_rates_shares.png`: LDD error figure, run B

In both figures the dot is the published-input value, the bar is the 2.5th to 97.5th percentile range, and the Total row is the signed total. The Asian bar in run A is barely wider than its dot, so it is hard to see.

## Instructions for creating the .tex tables

- Use the values above without recalculating them.
- Match the existing appendix tables: `booktabs`, `threeparttable`, `adjustbox`, `siunitx` `S` columns, votes in millions with two decimals.
- Keep the row order Black, Hispanic, Asian, Other, White, Total. Show both totals for the LDD error.
- Table notes should give: 10,000 draws; Pew's 95% margins of error; rate variance of 0.25 / n_eff; Pew-implied national margins and vote totals held fixed; percentile ranges; and the Calc minus Actual sign of the LDD error.
