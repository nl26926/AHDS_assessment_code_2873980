library(ggplot2)

## Read in the top 50 ranked words and their frequencies
ranking_dta <- read_csv('~/AHDS_assessment_code_2873980/clean/word_rankings.csv')

## Extract just the top 5 most used words and their frequencies
top_5 <- head(ranking_dta, 5)

## Create bar chart of word frequencies, adding the frequencies to the top  
word_frequency_barchart <- ggplot(top_5) +
  geom_col(aes(x = word, y = word_frequency), 
           colour = c("cadetblue3", "#FFFF99", "#FFCCCC", "#CCFFCC","#CCC"),
           fill = c("cadetblue3", "#FFFF99", "#FFCCCC", "#CCFFCC","#CCC")) +
  geom_text(aes(x = word, y = word_frequency, label = word_frequency), 
            fontface = "bold") +
  labs(title = "Bar chart of the top 5 most common words in abstracts from articles 
       on MRSA and their frequencies",
       x = "Top 5 words found in abstracts",
       y = "Frequency")  + ylim(0,10000) +
theme_minimal()

## Save as pdf in the results directory 
ggsave("~/AHDS_assessment_code_2873980/results/word_frequency_barchart.pdf", 
       plot = word_frequency_barchart,
       width = 10,
       height = 8)