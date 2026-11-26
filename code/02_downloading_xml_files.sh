# shebang line

#!/bin/bash
conda activate env_2873980

# Define query
QUERY='("Methicillin-Resistant Staphylococcus aureus"[MeSH Terms] OR MRSA[Title/Abstract] OR "methicillin resistant Staphylococcus aureus"[Title/Abstract] OR "meticillin resistant Staphylococcus aureus"[Title/Abstract]) AND ("2000"[Date - Publication] : "2025"[Date - Publication])'

## Search Pubmed using ESearch
curl -G "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi" \
  --data-urlencode "db=pubmed" \
  --data-urlencode "term=$QUERY" \
  --data-urlencode "retmax=10000" \
  --data-urlencode "usehistory=y" \
  --data-urlencode "retmode=xml" \
  -o raw/search_results.xml

# Extract WebEnv and QueryKey
WEBENV=$(xtract -input raw/search_results.xml -pattern "eSearchResult" -element WebEnv)
QUERYKEY=$(xtract -input raw/search_results.xml -pattern "eSearchResult" -element QueryKey)

## E-fetch - to dowbload full records in XML format
curl -G "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi" \
    --data-urlencode "db=pubmed" \
    --data-urlencode "query_key=$QUERYKEY" \
    --data-urlencode "WebEnv=$WEBENV" \
    --data-urlencode "retmode=xml" \
    --data-urlencode "retmax=10000" \
    -o raw/pubmed_articles.xml 