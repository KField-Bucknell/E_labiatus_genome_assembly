#!/bin/bash
#SBATCH -p short # partition (queue)
#SBATCH -n 30 # number of cores
#SBATCH -N 1
#SBATCH --mem-per-cpu=12000 # memory per core
#SBATCH --job-name="assQC" # job name
#SBATCH --output /home/kfield/pbs/logs/epla.assemblyQC.%j.log # STDOUT
#SBATCH --mail-user=kfield@bucknell.edu # address to email
#SBATCH --mail-type=ALL # mail events (NONE, BEGIN, END, FAIL, ALL)

module load python

export MERQURY="/home/kfield/.conda/envs/merqury_mamba/share/merqury"
export PATH="$MERQURY:$PATH"
export PATH="~/.conda/envs/merqury_mamba//bin:$PATH"

cd ~/genome_assembly/v3/egapx/output/

~/software/assemblyQC/assemblyQC.sh \
	-i ~/genome_assembly/v3/egapx/output/ \
	-c /software/apps/anaconda/2024.02-1-genome/etc/profile.d/conda.sh \
	-q quast \
	-b busco_mamba \
	-m merqury_mamba \
	-p /home/kfield/.conda/envs/merqury_mamba/share/merqury/ \
	-l liftoff_mamba \
	-d /home/kfield/busco/busco_downloads/lineages/laurasiatheria_odb12 \
	-k 18 \
	-r ~/genome_assembly/PacBio/reads/ \
	-t 28 

