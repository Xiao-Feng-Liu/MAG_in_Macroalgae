#!/bin/bash
#SBATCH --job-name=checkm2
#SBATCH --cpus-per-task=64
#SBATCH --output=%j.log
#SBATCH --partition=

# load the environment
source ~/software/miniconda3/etc/profile.d/conda.sh
conda activate checkm2

checkm2 predict -x fa  --threads 64 --input ~/00.macro-micro/Macro/re-binning_bac_only/zall_checkm2/00.all.MAGs --output-directory ~/00.macro-micro/Macro/re-binning_bac_only/zall_checkm2/01.filter.MAGs
