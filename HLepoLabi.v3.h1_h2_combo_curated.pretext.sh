#!/bin/bash
#SBATCH -p short # partition (queue)
#SBATCH -n 26 # number of cores
#SBATCH -N 1
#SBATCH --mem-per-cpu=12000 # memory per core
#SBATCH --job-name="pretext" # job name
#SBATCH --output /home/kfield/pbs/logs/epla.pretext.%j.log # STDOUT
#SBATCH --mail-user=kfield@bucknell.edu # address to email
#SBATCH --mail-type=ALL # mail events (NONE, BEGIN, END, FAIL, ALL)

module load python
source activate higlass_mamba

cd ~/genome_assembly/v3

#cat HLepoLabi.h1.renamed.fa HLepoLabi.h2.renamed.fa > combined_dual.fa

bwa index curated_dual_assembly.fa

bwa mem -5SP -t 24 curated_dual_assembly.fa  ~/genome_assembly/Hi-C/HiC_arima_R1.fastq.gz ~/genome_assembly/Hi-C/HiC_arima_R2.fastq.gz | \
samtools view -h | \
PretextMap -o combined_dual_curated.v2.pretext

PretextSnapshot -m combined_dual_curated.v2.pretext --prefix pretext_curated --gridSize 2 --gridColour white -c 0 -r 2000
