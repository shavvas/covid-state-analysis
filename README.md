# COVID-19 State Data Analysis (R)

This project was submitted for a final for an R class from 2024. The code downloads daily U.S. COVID-19 reports from the Johns Hopkins dataset (2020–2022), combines them into one dataset, and creates visualization functions for:

- Daily cases
- Daily deaths
- Test positivity percentage

## Libraries Used
- tidyverse
- ggplot2

## Example Usage
state_cases_per_day(df, "Hawaii")
state_deaths_per_day(df, "Massachusetts")
state_percentage_positive_per_day(df, "California")