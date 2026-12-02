 This pipeline extracts articles about methicillin-resistant Staphylococcus aureus (MRSA), and finds the most common terms/themes across those articles. 

The start of the pipeline searches for its presence in PubMed article titles, abstracts or MeSH terms. 

From there, the articles are downloaded as .xml files, in a directory within the raw directory, called ‘articles’ then, the PMID, abstract, year and doi. 

Then, it found the most common words used in abstracts, by calculating frequency, then ranking them. Stop words or non-relevant words were excluded from 
the top 50, including: effect, effects, side, experienced, and, in, the, study,  studies, is, but, evidence, also, no, ml, grams. Any counts of ‘mrsa’ 
aswell as ‘methicillin’, ‘resistant’, ‘Staphylococcus’ and ‘aureus’ were also removed, as MRSA was the topic, therefore it would be expected to be the 
most common theme, and would not tell us any useful information. 

After the words and their frequencies were calculated and ranked, two data visualisations were plotted – a word cloud displaying the most used words 
across all 9984 articles, and a bar chart displaying how frequent the top 5 most used words were.


For successful use of this this pipeline, download/move this folder into the home directory of your bluepebble.

<<<<<<< HEAD
Check you also have conda installed in your bluepebble home directory.
=======
Pipeline ran (with successful test = true setting) using snakemake --profile profiles/bluepebble
>>>>>>> 2cc3749 (Final updat pre submission with successful test implementation)
