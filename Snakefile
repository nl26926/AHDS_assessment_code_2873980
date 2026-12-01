configfile: "config.yml"

rule all:
    "The default rule"
    input: 
        "clean/pubmed_articles.tsv",
        "clean/word_rankings.csv",
        "results/most_common_words_abstracts.pdf",
        "results/word_frequency_barchart.pdf"

rule pubmed_search:
    "Extracting MRSA articles from Pubmed"
    output:
        search_results="raw/search_results.xml",
        all_pmids="raw/pmids.txt",
    shell:   
        "bash code/02_downloading_xml_files.sh"

rule downloading_articles:
    "Downloading extracted articles"
    input:
        "raw/pmids.txt"
    output:
        "raw/articles/"
    shell:
        "bash code/02_downloading_xml_files.sh"

rule processing_articles:
    "Creating a .tsv file of extracted articles"
     input:
        "raw/articles/"
    output:
        "clean/pubmed_articles.tsv"
    shell:
        "bash code/03_processing_data_for_analysis.sh"

rule word_rankings:
    "Create a ranked list of most used words across the abstracts and their frequencies"
     input:
        "clean/pubmed_articles.tsv"
    output:
        "clean/word_rankings.csv"
    shell:
        "Rscript code/04_processing_data_for_analysis.R"

rule generate_wordcloud:
    "Generate a wordlcoud of the top 50 most used words across abstracts"
     input:
        "clean/word_rankings.csv"
    output:
        "clean/wordcloud_most_common_abstract_terms.pdf"
    shell:
        "Rscript code/05_generate_wordcloud.R"

rule generate_barchart:
    "Creating a barchart (with labelled frequencies) of 5 most used words in abstracts"
     input:
        "clean/word_rankings.csv"
    output:
        "clean/word_frequency_barchart.pdf"
    shell:
        "Rscript code/06_plot_word_frequencies_barchart.R"