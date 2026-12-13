#!/bin/bash
#SBATCH --job-name=phylogeny
#SBATCH --nodelist=bioinfo12
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=username@marist.edu
#SBATCH --nodes=1                   # One node per task
#SBATCH --ntasks=1                  # One task per job
#SBATCH --cpus-per-task=2          # Threads
#SBATCH --time=1:00:00
#SBATCH -e gtotree.err
#SBATCH -o gtotree.out

# 1 - Load any necessary conda environments

source ~/miniconda3/bin/activate gtotree12

# 2 - Configure Paths [CHANGE THESE!!!]

FASTA_FILE=/home/bioinfo12/scratch/08_PHYLOGENY/GENOMES/fasta.txt
ACCESSION_FILE=/home/bioinfo12/scratch/08_PHYLOGENY/GENOMES/GTDB-Psychroserpens-genus-GTDB-rep-accs.txt
OUTPUT_DIR=/home/bioinfo12/scratch/08_PHYLOGENY/GENOMES
SAMPLE=BAT

# 3 - Pipeline

cd $OUTPUT_DIR

GToTree -a $ACCESSION_FILE \
        -f $FASTA_FILE \
        -H Bacteroidetes \
        -D -L Family,Genus,Species \
        -j $SLURM_CPUS_PER_TASK \
        -o $OUTPUT_DIR/${SAMPLE}_Psychroserpens_gtotree_output
