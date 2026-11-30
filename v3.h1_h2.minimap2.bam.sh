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
minimap2 -ax asm5 -t 16 --eqx HLepoLabi.h2.renamed.fa HLepoLabi.h1.renamed.fa \
 | samtools sort -@ 16 -O BAM - > h2_h1.bam
samtools index h2_h1.bam
minimap2 -ax asm5 -t 16 --eqx HLepoLabi.h1.renamed.fa ~/bat1k/mRouAeg1.4.pri.fa.gz \
 | samtools sort -@ 16 -O BAM - > h1_RouAeg.bam
samtools index h1_RouAeg.bam


# Running syri for finding structural rearrangements between A and B
syri -c h2_h1.bam -r HLepoLabi.h2.renamed.fa -q HLepoLabi.h1.renamed.fa -F B --prefix h2_h1 &
# Running syri for finding structural rearrangements between B and C
syri -c h1_RouAeg.bam -r HLepoLabi.h1.renamed.fa -q ~/bat1k/mRouAeg1.4.pri.fa -F B --prefix h1_RouAeg 
wait

plotsr \
    --sr h2_h1syri.out \
    --sr h1_RouAegsyri.out \
    --genomes genomes.txt \
    -o plotsr.h2_h1_RouAeg.png

