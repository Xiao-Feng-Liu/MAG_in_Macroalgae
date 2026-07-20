#!/bin/bash
#SBATCH --job-name=magmax
#SBATCH --cpus-per-task=16
#SBATCH --output=%j.log
#SBATCH --partition=

# load the environment
source ~/software/miniconda3/etc/profile.d/conda.sh
conda activate magmax
magmax -b 00.all.MAGs -i 95 -c 50 -p 90 --no-reassembly -q 01.checkm2/quality_report.tsv -f fa -o 02.magmax
