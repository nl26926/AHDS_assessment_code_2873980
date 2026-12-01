# Load packages
library(tidyverse)
library(wordcloud)

# Define arguments
args = 	commandArgs(trailingOnly = TRUE)
CONDITION = args[1]

# Read in the data
ranked_data <- read_csv('~/AHDS_assessment_code_2873980/clean/word_rankings.csv')

pal <- brewer.pal(8,"Dark2")

# Save as pdf in results folder 
pdf("~/AHDS_assessment_code_2873980/results/wordcloud_most_common_abstract_terms.pdf", 
       width = 8,
       height = 8)

# Create a wordcloud for words
wordcloud(ranked_data$word, ranked_data$word_frequency, random.order = FALSE, 
          colors=pal)

# Stops pdf tool
dev.off()




