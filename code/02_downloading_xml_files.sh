# Shebang line
#!/bin/bash
cd ~/AHDS_assessment_code_2873980

# Activate conda environment
conda activate env_2873980

# Define query
QUERY='("Methicillin-Resistant Staphylococcus aureus"[MeSH Terms] OR MRSA[Title/Abstract] OR "methicillin resistant Staphylococcus aureus"[Title/Abstract] OR "meticillin resistant Staphylococcus aureus"[Title/Abstract]) AND ("2000"[Date - Publication] : "2025"[Date - Publication])'

## Make directory to store articles in
mkdir raw/articles

# Search Pubmed using ESearch
curl -G "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi" \
  --data-urlencode "db=pubmed" \
  --data-urlencode "term=$QUERY" \
  --data-urlencode "retmax=10000" \
  --data-urlencode "retmode=xml" \
  -o raw/search_results.xml

# Read each PMID separated by tabs
tr '\t' '\n' < raw/pmids.txt | while read -r PMID
do

  # Remove any unwanted whitespace
  PMID=$(echo "$PMID" | tr -d '[:space:]')


  echo "Downloading article: $PMID"

  curl -fLsS --retry 3 \
    --get "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi" \
    --data-urlencode "db=pubmed" \
    --data-urlencode "id=$PMID" \
    --data-urlencode "retmode=xml" \
    -o "raw/articles/${PMID}.xml"

  sleep 0.2

done
