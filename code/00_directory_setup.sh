## make main directory which will become zip file
mkdir AHDS_assessment_code_2873980

## make subdirectories 
mkdir AHDS_assessment_code_2873980/raw
mkdir AHDS_assessment_code_2873980/clean
mkdir AHDS_assessment_code_2873980/code
mkdir AHDS_assessment_code_2873980/results
mkdir AHDS_assessment_code_2873980/profiles
mkdir AHDS_assessment_code_2873980/profiles/bluepebble

## Set up new git repository and initialise git 
cd AHDS_assessment_code_2873980/code

git remote add origin https://github.com/nl26926/AHDS_assessment_code_2873980.git
git init

## Commit directory set script to git repository

cd code
git status
git add 00_directory_setup.sh
git commit -m "Created project directories"
git push -u origin main
