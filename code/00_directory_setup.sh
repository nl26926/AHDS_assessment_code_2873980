## make main directory which will become zip file
mkdir AHDS_assessment_code_2873980

## make subdirectories 
mkdir AHDS_assessment_code_2873980/raw
mkdir AHDS_assessment_code_2873980/clean
mkdir AHDS_assessment_code_2873980/code
mkdir AHDS_assessment_code_2873980/results

## Set up new git repository and initialise git 
cd AHDS_assessment_code_2873980/code
git init

## Commit directory set script to git repository
git status
git add 00_directory_setup.sh
git commit -m "Created project directories"

