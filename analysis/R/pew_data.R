# ---------------------------------------------------------------------------
# Vote totals and Pew validated voter data for 2016, 2020 and 2024.
# Sourced by election_math_functions.Rmd and uncertainty_simulation.Rmd.
#
# The 2020 and 2024 data also carry Pew's margin of error (moe). These are 95%
# margins on a candidate's SHARE within the group, in percentage points. They are
# not margins on Dem minus Rep. Pew publishes no 2016 margins for Asian or Other.
# ---------------------------------------------------------------------------

# Vote totals
vote_dem_2016 <- 65853514
vote_rep_2016 <- 62984828
vote_total_2016 <- vote_dem_2016 + vote_rep_2016
vote_dem_2020 <- 81283501
vote_rep_2020 <- 74223975
vote_total_2020 <- vote_dem_2020 + vote_rep_2020
vote_dem_2024 <- 75017613
vote_rep_2024 <- 77302580
vote_total_2024 <- vote_dem_2024 + vote_rep_2024

# Read Pew Data 2022
pew_2022 <- read.csv(here::here("analysis", "data", "clean", "pew_2022_clean.csv"))

# Extract 2016
pew_2016 <- data.frame(pew_2022[7:11,c("X", 
                                       "X2016.Clinton.vote..official.result.48..", 
                                       "X2016.Trump.vote..official.result.46..", 
                                       "Group.as.a.share.of.all.2016.voters")])
colnames(pew_2016) <- c("race","unweighted_dem","unweighted_rep","pr_x_turnout")
pew_2016$race <- c("white","black","hispanic","asian","other")

# Impute Asian and Other
pew_2016_share_trump <- pew_2022[10:11,"Group.as.a.share.of.2016.Trump.voters"]

# Weighted mix
weights <- pew_2016$pr_x_turnout[4:5] / sum(pew_2016$pr_x_turnout)

# Imputed Rates are the share for trump divided by 
# the weights*vote total/republican votes
pew_2016$unweighted_rep[4:5] <- (pew_2016_share_trump/
                                   (weights*vote_total_2016/vote_rep_2016))
pew_2016$unweighted_dem[4:5] <- 100 - as.numeric(pew_2016$unweighted_rep[4:5])

# Convert to percentages
pew_2016$unweighted_dem <- as.numeric(pew_2016$unweighted_dem)/100
pew_2016$unweighted_rep <- as.numeric(pew_2016$unweighted_rep)/100
pew_2016$pr_x_turnout <- as.numeric(pew_2016$pr_x_turnout)/100

# Normalize vote shares to be 1 (accounts for independent candidates)
pew_2016$mean_dem <- (1/
                        (pew_2016$unweighted_dem+pew_2016$unweighted_rep)
                      )*pew_2016$unweighted_dem
pew_2016$mean_rep <- (1/
                        (pew_2016$unweighted_dem+pew_2016$unweighted_rep)
                      )*pew_2016$unweighted_rep

# extract 2020
pew_2020 <- data.frame(pew_2022[7:11,c("X", 
                                       "X2020.Biden.vote..official.result.51..", 
                                       "X2020.Trump.vote..official.result.47..", 
                                       "Group.as.a.share.of.all.2020.voters",
                                       "X2020.Vote.choice.margin.of.error......at.95..CI.")])

colnames(pew_2020) <- c("race","unweighted_dem","unweighted_rep","pr_x_turnout","moe")
pew_2020$race <- c("white","black","hispanic","asian","other")

# Convert to percentages
pew_2020$unweighted_dem <- as.numeric(pew_2020$unweighted_dem)/100
pew_2020$unweighted_rep <- as.numeric(pew_2020$unweighted_rep)/100
pew_2020$pr_x_turnout <- as.numeric(pew_2020$pr_x_turnout)/100
pew_2020$moe <- as.numeric(pew_2020$moe)

# Normalize vote shares to be 1 (accounts for independent candidates)
pew_2020$mean_dem <- (1/
                        (pew_2020$unweighted_dem+pew_2020$unweighted_rep)
                      )*pew_2020$unweighted_dem
pew_2020$mean_rep <- (1/
                        (pew_2020$unweighted_dem+pew_2020$unweighted_rep)
                      )*pew_2020$unweighted_rep


# Read Pew data 2024
pew_2024 <- read.csv(here::here("analysis", "data", "clean", "pew_2024_clean.csv"))
pew_2024 <- data.frame(pew_2024[7:11,c("X",
                                "X2024.Harris.vote..official.result.48..",
                                "X2024.Trump.vote..official.result.50..",
                                "Group.as.a.share.of.all.2024.voters",
                                "X2024.Vote.choice.margin.of.error......at.95..CI.")])

colnames(pew_2024) <- c("race","unweighted_dem","unweighted_rep","pr_x_turnout","moe")
pew_2024$race <- c("white","black","hispanic","asian","other")

# Convert to percentages
pew_2024$unweighted_dem <- as.numeric(pew_2024$unweighted_dem)/100
pew_2024$unweighted_rep <- as.numeric(pew_2024$unweighted_rep)/100
pew_2024$pr_x_turnout <- as.numeric(pew_2024$pr_x_turnout)/100
pew_2024$moe <- as.numeric(pew_2024$moe)

# Normalize vote shares to be 1 (accounts for independent candidates)
pew_2024$mean_dem <- (1/
                        (pew_2024$unweighted_dem+pew_2024$unweighted_rep)
                      )*pew_2024$unweighted_dem
pew_2024$mean_rep <- (1/
                        (pew_2024$unweighted_dem+pew_2024$unweighted_rep)
                      )*pew_2024$unweighted_rep
