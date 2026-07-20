#!/bin/bash
#SBATCH --job-name=gtdbtk
#SBATCH --cpus-per-task=64
#SBATCH --output=%j.log
#SBATCH --partition=

# load the environment
source ~/software/miniconda3/etc/profile.d/conda.sh
conda activate ICT
export GTDBTK_DATA_PATH=~/GTDB/release232

gtdbtk classify_wf \
  --genome_dir 02.magmax \
  --out_dir 03.gtdbtk_magmax \
  --cpus 64 \
  --extension fa \
  --place_species
