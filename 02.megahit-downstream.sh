#!/bin/bash
#SBATCH --job-name=megahit
#SBATCH --cpus-per-task=48
#SBATCH --output=%j.log
#SBATCH --partition=

# load the environment
source ~/software/miniconda3/etc/profile.d/conda.sh
conda activate verkko 
 
bwa index $1.megahit.fasta
bwa mem -t 48 $1.megahit.fasta $1\_1.clean.fastq.gz $1\_2.clean.fastq.gz | samtools sort -@8 -o $1.SR.sorted.bam -
rm $1.megahit.fasta.amb $1.megahit.fasta.ann $1.megahit.fasta.bwt $1.megahit.fasta.pac $1.megahit.fasta.sa

samtools view -@8 -h $1.SR.sorted.bam | python3 ~/scripts/keep.ID.bam.py $1.bacteria.ID | samtools view -b -@8 -o $1.bacteria.bam

#rm $1.SR.sorted.bam

seqtk subseq $1.megahit.fasta $1.bacteria.ID > $1.bacteria.fasta

samtools index -@8 $1.bacteria.bam

jgi_summarize_bam_contig_depths --outputDepth $1.bacteria.depth $1.bacteria.bam

metabat2 -i $1.bacteria.fasta -a $1.bacteria.depth -o $1.metabat2/bin -t 48

mkdir $1.bam

mv $1.bacteria.bam $1.bacteria.bam.bai $1.bam

vamb bin default --outdir $1.vamb --fasta $1.bacteria.fasta --bamdir $1.bam -p 48

conda activate dastool
Fasta_to_Contig2Bin.sh -e fa -i $1.metabat2 | awk 'NR>1{print $1 "\t" $4}' >  $1.metabat2.contigs2bin.txt

awk 'NR>1{print $2 "\tvamb_" $1}' $1.vamb/vae_clusters_unsplit.tsv > $1.vamb.contigs2bin.txt

DAS_Tool -i $1.metabat2.contigs2bin.txt,$1.vamb.contigs2bin.txt  -l metabat,vamb -c $1.bacteria.fasta -o $1.dastool --search_engine diamond --threads 48 --write_bins
