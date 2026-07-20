#!/bin/bash
#SBATCH --job-name=megahit
#SBATCH --cpus-per-task=64
#SBATCH --output=%j.log
#SBATCH --partition=

# load the environment
source ~/software/miniconda3/etc/profile.d/conda.sh
conda activate verkko 
fastp -w 8 -i $1\_1.fastq.gz -I $1\_2.fastq.gz -o $1.1.clean.fastq.gz -O $1.2.clean.fastq.gz
rm $1\_1.fastq.gz $1\_2.fastq.gz
megahit -t 64 -o $1\_megahit -1 $1.1.clean.fastq.gz -2 $1.2.clean.fastq.gz
