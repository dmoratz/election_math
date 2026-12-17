# ---------------------------------------------------------------------------
# Shared functions for the vote tables and the LDD and RCVD decompositions.
# Sourced by election_math_functions.Rmd and uncertainty_simulation.Rmd.
# Requires dplyr.
#
#   generate_vote_columns()    vote totals by group
#   create_margin_mix_table()  margin and mix table
#   derivative_analysis()      LDD decomposition
#   rcv_analysis()             RCVD decomposition (rate, composition, volume)
# ---------------------------------------------------------------------------

# Create a function that generates vote totals by racial group
generate_vote_columns <- function(data, vote_total) {
  # Calculate new columns using mutate()
  # The `.data` pronoun is used to avoid issues if the function is called
  # with a data frame that has the same column names as variables in the environment.
  if("pr_x_turnout" %in% names(data)){
    data <- data %>%
      mutate(
        weighted = pr_x_turnout / sum(.data$pr_x_turnout),
        draw = weighted*vote_total
      )
  } else{
    data <- data %>%
    mutate(
      pr_x_turnout = .data$mean_prob * .data$mean_turnout,
      weighted = pr_x_turnout / sum(.data$pr_x_turnout),
      draw = weighted*vote_total
    )
  }
  
  
  return(data)
}

create_margin_mix_table <- function(data) {
  # Calculate new columns and return a new data frame
  data %>%
    transmute(
      Race = .data$race,
      Dem = round(.data$draw * .data$mean_dem,0),
      Repub = .data$draw - .data$Dem,
      Total = .data$Dem + .data$Repub,
      Gross_Margin = .data$Dem - .data$Repub,
      Trad_Mar = .data$Gross_Margin / .data$Total,
      Trad_Mix = .data$Total / sum(.data$Total)
    )
}

derivative_analysis <- function(data1, data2) {
  # Calculate B/W (Dem vs Repub across 2 years) Table ---
  # This part directly calculates the differences between the 2nd election and 
  # the first election data.
  b_w_df <- data2 %>%
    select(Race, Dem, Repub, Total, Gross_Margin, Trad_Mar, Trad_Mix) %>%
    mutate(
      Dem = Dem - data1$Dem,
      Repub = Repub - data1$Repub,
      Total = Total - data1$Total,
      Gross_Margin = Gross_Margin - data1$Gross_Margin,
      Trad_Mar = Trad_Mar - data1$Trad_Mar,
      Trad_Mix = Trad_Mix - data1$Trad_Mix
    )
  
  # The following calculations are done on a row-by-row basis (by race)
  # The `get_total_sum()` function pulls the total from the data frame.
  
  final_df <- b_w_df %>%
    mutate(
      # The formulas are interpreted based on standard variance analysis.
      # Rate Variance: 
      # Change in `Trad_Mar` * Total from 1st election * `Trad_Mix` from 1st election
      Rate = (data2$Trad_Mar - data1$Trad_Mar) * sum(data1$Total) * data1$Trad_Mix,
      
      # Mix Variance: Change in `Trad_Mix` * Total from 1st election * `Trad_Mar` from 1st election
      Mix = (data2$Trad_Mix - data1$Trad_Mix) * sum(data1$Total) * data1$Trad_Mar,
      
      # Volume Variance: Change in `Total` * `Trad_Mar` from 1st election * `Trad_Mix` from 1st election
      Volume = (sum(data2$Total) - sum(data1$Total)) * data1$Trad_Mar * data1$Trad_Mix,
      
      # The total of the three variances should equal the change in Gross Margin.
      # This is your `Calc Mar Chng` column.
      Calc_Mar_Chng = Rate + Mix + Volume,
      
      # `Var to Act` (Variance to Actual) is the difference between the
      # change in Gross Margin and the calculated change.
      Var_to_Act = b_w_df$Gross_Margin - Calc_Mar_Chng,
      
      # `Variance %`
      Variance_pct = Var_to_Act / b_w_df$Gross_Margin
    ) %>%
    # select only the outcome columns
    select(Race, Rate, Mix, Volume, Calc_Mar_Chng, Var_to_Act, Variance_pct)
  
  # Return the final table, which includes all the calculated components.
  return(final_df)
}

rcv_analysis <- function(data1, data2) {
  # Calculate B/W (Dem vs Repub across 2 years) Table ---
  # This part directly calculates the differences between the 2nd election and 
  # the first election data.
  b_w_df <<- data2 %>%
    select(Race, Dem, Repub, Total, Gross_Margin, Trad_Mar, Trad_Mix) %>%
    mutate(
      Dem = Dem - data1$Dem,
      Repub = Repub - data1$Repub,
      Total = Total - data1$Total,
      Gross_Margin = Gross_Margin - data1$Gross_Margin,
      Trad_Mar = Trad_Mar - data1$Trad_Mar,
      Trad_Mix = Trad_Mix - data1$Trad_Mix
    )
  
  # The following calculations are done on a row-by-row basis (by race)
  # The `get_total_sum()` function pulls the total from the data frame.
  
  final_df <- b_w_df %>%
    mutate(
      # The formulas are interpreted based on standard variance analysis.
      # Rate Variance: 
      # Change in `Trad_Mar` * Total from 1st election * `Trad_Mix` from 1st election
      Rate = (data2$Trad_Mar - data1$Trad_Mar) * sum(data1$Total) * data1$Trad_Mix,
      
      # Mix Variance: Change in `Trad_Mix` * Total from 1st election * `Trad_Mar` from 1st election
      Mix = (data2$Trad_Mix - data1$Trad_Mix) * sum(data1$Total) * data2$Trad_Mar,
      
      # Volume Variance: Change in `Total` * `Trad_Mar` from 1st election * `Trad_Mix` from 1st election
      Volume = (sum(data2$Total) - sum(data1$Total)) * data2$Trad_Mar * data2$Trad_Mix,
      
      # The total of the three variances should equal the change in Gross Margin.
      # This is your `Calc Mar Chng` column.
      Calc_Mar_Chng = Rate + Mix + Volume,
      
      # `Var to Act` (Variance to Actual) is the difference between the
      # change in Gross Margin and the calculated change.
      Var_to_Act = b_w_df$Gross_Margin - Calc_Mar_Chng,10,
      
      # `Variance %`
      Variance_pct = Var_to_Act / b_w_df$Gross_Margin
    ) %>%
    # select only the outcome columns
    select(Race, Rate, Mix, Volume, Calc_Mar_Chng, Var_to_Act, Variance_pct)
  
  # Return the final table, which includes all the calculated components.
  return(final_df)
}
