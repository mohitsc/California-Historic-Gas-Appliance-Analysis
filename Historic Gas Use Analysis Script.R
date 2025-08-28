setwd("C:/Users/mchhabra/OneDrive - Natural Resources Defense Council/Data Analysis/CA_BE_Roadmap/HistoricAnalysis/Analysis")

library(dplyr)
library(tidyr)
library(ggplot2)
library(lubridate)
library(readxl)
library(readr)
library(ggpubr)
library(stringr)
library(viridisLite)


theme_nrdc <- function() {
  font <- "Knockout HTF49-Liteweight Medium"
  #font2 <- "Surveyor Text"
  theme_minimal() %+replace%
    theme(
      panel.grid.minor.y = element_blank(),
      plot.title = element_text(  #title
        family = font,            #set font family
        size = 20,                #set font size
        hjust = 0.5,              #center align
        vjust = 0.5,              #vertically center align
        margin=margin(0,0,10,0),
        color = rgb(0.074256515,
                    0.0520167766,
                    0.20266037)), #raise title slightly above figures
      plot.subtitle = element_text(          #subtitle
        family = font,            #font family
        size = 12),               #font size
      plot.caption = element_text(           #caption
        family = "Surveyor Text Book",            #font family
        size = 8,                 #font size
        hjust = 0,              #vertically center align
        margin=margin(3,0,0,0)),               #right align
      axis.title = element_text(             #axis titles
        family = font,            #font family
        size = 12,
        color = rgb(0.074256515,
                    0.0520167766,
                    0.20266037)),               #font size
      axis.text = element_text(              #axis text
        family = font,            #axis famuly
        size = 8,
        colour = "#5e5e5e"),
      legend.text = element_text(              #axis text
        family = font,            #axis famuly
        size = 10),
      legend.title = element_text(              #axis text
        family = font,            #axis famuly
        size = 12),
      strip.text = element_text(
        family = font,          
        size = 12
      )
    )
}

#### Import Raw Datasets ####

HDD_Raw <- read_csv("CA_HDD_NOAA.csv")

Gas_Rates <- read_csv("CEDU_2023_Gas_Rate.csv")

CEC_Indicators_Raw <- read_csv("CEDU_2024_Baseline_Form2.2.csv")

CEC_Forecast_Raw <- read_csv("CEDU_GasForecast_2023_Form1.1.csv")

EIA_Sales_Raw <- read_csv("EIA_Gas_Sales.csv")
