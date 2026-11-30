#!/bin/bash
#SBATCH -p short # partition (queue)
#SBATCH -n 2 # number of cores
#SBATCH -N 1 # one node
#SBATCH --mem-per-cpu=12000 # memory per core
#SBATCH --job-name="tidk" # job name
#SBATCH --output /home/kfield/pbs/logs/epla.tidk.%j.log # STDOUT
#SBATCH --mail-user=kfield@bucknell.edu # address to email
#SBATCH --mail-type=ALL # mail events (NONE, BEGIN, END, FAIL, ALL)

source activate genomics

cd ~/genome_assembly/v3

tidk find --clade Chiroptera --dir tidk-find --output epla.h1_renamed HLepoLabi.h1.renamed.fa

tidk plot --tsv tidk-find/epla.h1_renamed_telomeric_repeat_windows.tsv

awk -F'\t' 'NR>1 {print $1"\t"$2"\t"$3"\t"($4+$5)}' tidk-find/epla.h1_renamed_telomeric_repeat_windows.tsv > tidk-find/epla.h1_renamed.telomeres.bedgraph

tidk find --clade Chiroptera --dir tidk-find --output epla.h2_renamed HLepoLabi.h2.renamed.fa

tidk plot --tsv tidk-find/epla.h2_renamed_telomeric_repeat_windows.tsv

awk -F'\t' 'NR>1 {print $1"\t"$2"\t"$3"\t"($4+$5)}' tidk-find/epla.h2_renamed_telomeric_repeat_windows.tsv > tidk-find/epla.h2_renamed.telomeres.bedgraph
