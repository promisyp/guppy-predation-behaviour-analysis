# guppy-predation-behaviour-analysis
Linear mixed-effects modeling and visualization of Trinidadian guppy freezing responses to acute predation alarm cues in R.
# Trinidadian Guppy Behavioural Plasticity Under Acute Predation Stress

An R data analysis project modeling acute anti-predator freezing responses in Trinidadian guppies (*Poecilia reticulata*) exposed to predator alarm cues versus control cues.

## Key Findings
* **Strong Anti-Predator Freezing Response:** Linear mixed-effects modeling (`lme4`) across 970 observations (60 individual fish) revealed a significant interaction between cue type and exposure time (`t = 5.55`).
* **Group Differences:** Control guppies remained near baseline freezing (< 0.5 seconds per observation bin) before and after exposure, whereas alarm-cue guppies increased freezing duration to ~4.5 seconds per bin post-exposure.
* **No Sex Effect:** Male and female guppies exhibited nearly identical freezing durations (`t = -0.17`).

## Visualization
![Guppy Freezing Response](guppy_freezing_plot.png)

## Tools & Methods
* **Language:** R (v4.6.1)
* **Packages:** `tidyverse` (data wrangling & `ggplot2` visualization), `lme4` (linear mixed-effects modeling with random intercepts for `fish_ID`)

## Data Attribution
Data sourced from the open-access repository by Janay Fox (`janayfox/Guppy-Cue-Exposure`), accompanying *Rapid neural DNA methylation responses to predation stress in Trinidadian guppies* (DOI: `10.1111/mec.17774`).
