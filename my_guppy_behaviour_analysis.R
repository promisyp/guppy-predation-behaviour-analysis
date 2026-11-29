#install.packages(c("tidyverse", "lme4", "patchwork"))
# Load packages into memory
library(tidyverse)
library(lme4)
library(patchwork)

# List all CSV files inside the project folders
list.files(pattern = "\\.csv$", recursive = TRUE)
# Replace the path below with the exact path printed in your Console
guppy_data <- read_csv("shortTerm_exp/01_behavioural_analysis/YOUR_FILE_NAME.csv")

# Open the spreadsheet in a visual tab and inspect column names
View(guppy_data)
glimpse(guppy_data)
guppy_data <- read_csv("shortTerm_exp/data/clean/all_cue_data.csv")

View(guppy_data)
glimpse(guppy_data)
# Step 8: Summarize freezing and feeding behaviour by cue and time
summary_table <- guppy_data %>%
  filter(!is.na(frozen_s), !is.na(cue), !is.na(time)) %>%
  group_by(cue, time) %>%
  summarize(
    observations = n(),
    avg_freezing_sec = mean(frozen_s),
    avg_feeding_sec = mean(feeding_s, na.rm = TRUE),
    avg_dashes = mean(dash_nb, na.rm = TRUE),
    .groups = "drop"
  )

print(summary_table)
# Step 9: Plot freezing behaviour before vs. after cue exposure
p1 <- ggplot(guppy_data, aes(x = time, y = frozen_s, fill = cue)) +
  geom_boxplot(alpha = 0.7) +
  facet_wrap(~ cue) +
  labs(
    title = "Guppy Freezing Response to Predator Alarm Cues",
    subtitle = "Comparing 5 minutes before vs. after cue exposure",
    x = "Time Relative to Cue",
    y = "Time Spent Frozen (seconds)",
    fill = "Cue Type"
  ) +
  theme_minimal()

print(p1)
# Step 10: Mixed-effects model accounting for repeated measurements per fish
model <- lmer(frozen_s ~ cue * time + sex + (1 | fish_ID), data = guppy_data)
summary(model)