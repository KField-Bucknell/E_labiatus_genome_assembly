#!/bin/bash
#SBATCH -p short # partition (queue)
#SBATCH -n 18 # number of cores
#SBATCH --mem-per-cpu=12000 # memory per core
#SBATCH -N 1 # one node
#SBATCH --job-name="minimap2" # job name
#SBATCH --output /home/kfield/pbs/logs/epla.minimap2.%j.log # STDOUT
#SBATCH --mail-user=kfield@bucknell.edu # address to email
#SBATCH --mail-type=ALL # mail events (NONE, BEGIN, END, FAIL, ALL)

source activate genomics

cd ~/genome_assembly/v3


# Align genomes
minimap2 -t 16 -k 15 -w 5 -s 30 -N 100 -P -c --eqx HLepoLabi.h1.renamed.chrX.fasta HLepoLabi.h1.renamed.chrY.fasta > HLepoLabi.h1.renamed.xy_alignment.paf

