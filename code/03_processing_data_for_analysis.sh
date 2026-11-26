DATADIR="raw"

# Directory containing individual PubMed XML files
ARTICLEDIR="${DATADIR}/articles"

# FFind the number of XML articles
numArticles=$(find $ARTICLEDIR -name "*.xml" | wc -l)
echo "Number of XML articles: $numArticles"


# look at the top of an example file
ls ${DATADIR}/original/accel | head
echo "Top of example file:"
head ${DATADIR}/articles/accel/accel-31128.xml

# print top of example accel file
awk -F'\t' '{print NF}' ${DATADIR}/original/accel/accel-31128.txt | head



#### check that all lines in all the accel files (except first) have 8 columns

# check that all lines have 8 columns
echo "Number of columns found in the xml files, different from 8:"
cat ${DATADIR}/articles/accel/accel-*.xml | grep -v '<' | awk -F'\t' '{print NF}' | grep -v 8 | sort -u


for file in "${ARTICLESDIR}"/*.xml
do

    echo "Extracting information from: $file"

    xtract -input "$file" \
        -pattern PubmedArticle \
        -element MedlineCitation/PMID \
        -element MedlineCitation/Article/ArticleTitle \
        -block MedlineCitation/Article/Abstract \
            -sep " " \
            -element AbstractText \
        -element MedlineCitation/Article/Journal/Title \
        -element MedlineCitation/Article/Journal/JournalIssue/PubDate/Year \
        -block PubmedData/ArticleIdList \
            -if ArticleId@IdType -equals doi \
            -element ArticleId \
        >> "${DATADIR}/pubmed_articles.tsv"
done

echo "Extraction complete"

wc -l "${DATADIR}/pubmed_articles.tsv"