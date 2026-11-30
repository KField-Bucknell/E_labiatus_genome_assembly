#!/bin/bash
#SBATCH -p short # partition (queue)
#SBATCH -n 18 # number of cores
#SBATCH -N 1 # one node
#SBATCH --mem-per-cpu=12000 # memory per core
#SBATCH --job-name="rep_mask" # job name
#SBATCH --output /home/kfield/pbs/logs/epla.repeat_masker.%j.log # STDOUT
#SBATCH --mail-user=kfield@bucknell.edu # address to email
#SBATCH --mail-type=ALL # mail events (NONE, BEGIN, END, FAIL, ALL)

module load python
source activate repeat_m

cd ~/genome_assembly/v3

# https://github.com/Dfam-consortium/RepeatMasker


RepeatMasker -lib ~/genome_assembly/hifiasm2/curationpretext/epla_hr_2/repeats/epla-families.fa \
	-pa 16 \
	-a -gff -dir masker_h2 \
	~/genome_assembly/v3/HLepoLabi.h2.renamed.fa

