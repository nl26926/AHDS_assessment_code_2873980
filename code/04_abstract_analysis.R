## Read in data
dta <- read_tsv('~/AHDS_assessment_code_2873980/clean/pubmed_articles.tsv')

## Check if theres any missingness across abstracts
length(dta$Abstract)
sum(complete.cases(dta$Abstract))
## they match therefore the  data is complete

# Get tokens and remove stop words and irrelevant words including filler words and words in mrsa
tokens <-dta %>% 
  unnest_tokens(word, Abstract) %>% #tokenize reviews
  anti_join(stop_words) %>% #
  filter(! word %in% c('effect','effects','side',
                       'experienced', 'and', 'in', 'the', 'study', 'studies', 
                       'is', 'but', 'evidence', 'also', 'no',  'mrsa', 'aureus',
                       'ml', 'grams', 'staphylococcus', 'resistant', 
                       'methicillin')) %>% filter(str_detect(word, "[a-z]"))

# Find the most common words in the abstract
words <- tokens %>%
  count(word, sort=TRUE) %>% #count instances of each word
  head(50) #top 100

# Save the top 50 words and their frequences into a tiblble
results <- tibble('rank' = c(1:50),
                  'word' = words$word,
                  'word_frequency' = words$n) 

# Save this tibble as a .csv file in the clean folder
write_csv(results, '~/AHDS_assessment_code_2873980/clean/word_rankings.csv')