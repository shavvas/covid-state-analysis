# Sean Havas
# CIT 137 Final Project

library(tidyverse)

# Step 1: Creating a vector of dates
start_date <- as.Date("2020-04-12", format="%Y-%m-%d")
end_date <- as.Date("2022-12-31", format="%Y-%m-%d")

date_vector <- seq(start_date, end_date, by = "day")
formatted_dates <- format(date_vector, "%m-%d-%Y")

# Steps 2 and 3: Create a list of URLs
url <- "https://raw.githubusercontent.com/CSSEGISandData/COVID-19/master/csse_covid_19_data/csse_covid_19_daily_reports_us/"
all_urls <- c()
for (date in formatted_dates) {
  
  full_url <- paste0(url, date, ".csv")
  all_urls <- c(all_urls, full_url)
}

# Verifying
print(head(all_urls))
print(tail(all_urls))

# Step 4: Building the data frame
df <- data.frame()
for (url in all_urls) {
  temp <- read.csv(print(url))
  df <- rbind(df, temp) # Got an error because number of columns did not line up. Code still works though.
}

# Examining completed data frame
View(df)
print(summary(df))
print(head(df))
print(tail(df))


# Function 1: State Cases Per Day
state_cases_per_day <- function(df, state_name) {
  state_data <- df %>% 
    filter(Province_State == state_name) %>%
    mutate(Last_Update = as.Date(Last_Update),
      daily_cases = Confirmed - lag(Confirmed, n=59))
  
  ggplot(state_data, aes(x = as.Date(Last_Update), y = daily_cases/1000)) +
    geom_line(color = "blue") +
    labs(title = paste("Daily Cases in", state_name),
         x = "Date",
         y = "Daily Cases Per 1000") +
    scale_x_date(
      date_labels = "%m-%Y",
      date_breaks = "3 months") +
    theme_light()
}
state_cases_per_day(df, "Hawaii") # Example call


# Function 2: State Deaths Per Day
state_deaths_per_day <- function(df, state_name) {
  state_data <- df %>% 
    filter(Province_State == state_name) %>%
    mutate(Last_Update = as.Date(Last_Update),
      daily_deaths = Deaths - lag(Deaths, n=59))
  
  ggplot(state_data, aes(x = as.Date(Last_Update), y = daily_deaths)) +
    geom_line(color = "red") +
    labs(title = paste("Daily Deaths in", state_name),
         x = "Date",
         y = "Daily Deaths") +
    scale_x_date(date_labels = "%m-%Y",
      date_breaks = "3 months") +
    theme_light()
}
state_deaths_per_day(df, "Massachusetts") # Example call

# Function 3: State Percentage Positive Per Day
state_percentage_positive_per_day <- function(df, state_name) {
  state_data <- df %>% 
    filter(Province_State == state_name) %>%
    mutate(Last_Update = as.Date(Last_Update),
      daily_cases = Confirmed - lag(Confirmed, n=59),
      daily_tests = Total_Test_Results - lag(Total_Test_Results, n=59),
      positive_percentage = (daily_cases / daily_tests) * 100,)
  
  ggplot(state_data, aes(x = as.Date(Last_Update), y = positive_percentage)) +
    geom_line(color = "green") +
    labs(title = paste("Percentage of Positive Cases in", state_name),
         x = "Date",
         y = "Percentage of Positive Cases") +
    scale_x_date(date_labels = "%m-%Y",
                 date_breaks = "3 months") +
    theme_light()
}
state_percentage_positive_per_day(df, "California") # Example call