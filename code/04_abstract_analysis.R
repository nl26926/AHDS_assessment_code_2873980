## read in data
dta <- read_tsv('~/AHDS_assessment_code_2873980/clean/pubmed_articles.tsv')

## check if theres any missingness across abstracts
length(dta$Abstract)
sum(complete.cases(dta$Abstract))


## they match otherefore the  data is complete
#get tokens
tokens <-dta %>% 
  unnest_tokens(word, Abstract) %>% #tokenize reviews
  anti_join(stop_words) %>% #remove stopwords
  filter(! word %in% c('effect','effects','side',
                       'experienced', 'and', 'in', 'the', 'study', 'study', 'is',
                       'but', 'evidence', 'also', 'no',  'mrsa', 'aureus',
                       'staphylococcus', 'resistance', 'methicillin')) %>%
  filter(str_detect(word, "[a-z]"))

#find most common words side effects
words <- tokens %>%
  count(word, sort=TRUE) %>% #count instances of each word
  head(100) #top 100

