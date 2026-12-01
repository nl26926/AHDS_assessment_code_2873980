cd ~/AHDS_assessment_code_2873980

## Create conda environment 
conda create -n env_2873980
conda activate env_2873980

## install required packages
conda install r-base=4.5.1
conda install r-ggplot2=3.4.4
conda install r-boot=1.3_28.1
conda install r-car=3.1_2
conda install r-dplyr=1.2.1
conda install r-tidyverse=2.0.0
conda install r-wordcloud=2.5
conda install r-tidytext=0.4.1

## commit the conda environment to git repository
git add "env_2873980.yml"
cd code
git add "01_creating_conda_environment.sh"
git commit -m "Created conda environment"
git push -u origin main