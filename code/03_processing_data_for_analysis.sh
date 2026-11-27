DATADIR="raw"
OUTPUTDIR="clean"

# Directory containing individual PubMed XML files
ARTICLEDIR="${DATADIR}/articles"

# Find the number of XML articles
numArticles=$(find $ARTICLEDIR -name "*.xml" | wc -l)
echo "Number of XML articles: $numArticles"


# Look at the top of an example file
ls ${DATADIR}/articles | head
head ${DATADIR}/articles/28613502.xml

# Create output file and add column headings
printf "PMID\tTitle\tAbstract\tYear\tDOI\n" > "${DATADIR}/pubmed_articles.tsv"

# Process each individual XML file
for file in "${ARTICLEDIR}"/*.xml
do
    echo "Extracting information from: $file"

    xtract -mixed -input "$file" \
        -pattern PubmedArticle \
        -def "NA" \
        -element PMID \
        -element ArticleTitle \
        -block Abstract \
            -sep " " \
            -element AbstractText \
        -element Journal/Title \
        -block PubDate \
            -element Year \
        -block PubmedData/ArticleIdList/ArticleId \
            -if ArticleId@IdType -equals doi \
            -element ArticleId \
        >> "${OUTPUTDIR}/pubmed_articles.tsv"

done

echo "Extraction complete"

## List the number of articles in the .tsv file
wc -l "${OUTPUTDIR}/pubmed_articles.tsv"