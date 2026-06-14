###################
# LOADING PACKAGES
###################
library(foreign)
library(lavaan)
library(semPlot)
library(ggplot2)
library(htmlTable)

# set wd to folder for analyses
setwd('/Users/brynnmaaskant/R/Thesis Project')

# read file
Stat_Anx <- read.csv("Study3.DeID.v10.14.Nov.2023.csv")
#clean file
Stat_Anx_clean <- Stat_Anx

nrow(Stat_Anx_clean)  
# check how many participants remain

# Define only the 18 ASI-3 items for T1 and T2 that we use in the model
obsnames_stats <- c(paste0("T1asi", 1:18), paste0("T2asi", 1:18))

# Subset the dataset to only these 36 columns
Stat_Anx_clean <- Stat_Anx_clean[, obsnames_stats]



#latent factors and their items
#Phys: 3, 4, 7, 8, 12, 15 
#cog: 2, 5, 10, 14, 16, 18 
#social: 1, 6, 9, 11, 13, 17 

#######################################################################################
#######################################################################################
#######################################################################################