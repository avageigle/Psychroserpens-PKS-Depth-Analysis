#!/bin/bash
#SBATCH --job-name=phylogentics
#SBATCH --nodelist=bioinfo12
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=username@marist.edu
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --time=1:00:00
#SBATCH -e phylo.err
#SBATCH -o phylo.out

#I had to look up the following source and conda thing... I hope its right...
source ~/miniconda3/bin/activate gtotree12

# Configure the paths -- all of the pwds

MAGs=/home/bioinfo12/scratch/08_PHYLOGENY/GENOMES/fasta.txt
ACCESSION_FILE=/home/bioinfo12/scratch/08_PHYLOGENY/GENOMES/GTDB-Bacteroidota-phylum-GTDB-rep-accs.txt
OUTPUT_DIR=/home/bioinfo12/scratch/08_PHYLOGENY/GENOMES
SAMPLE=BAT

# the MAGS path shows the pwd for accessing the MAGS uploaded from the NCBI database
# the OUTPUT will show where we want the output of this script to be -- in this case it would be my 08_PHYLOGENY folder
# I do not beleive another path is needed ...

# Pipeline -- goal is to determine the relationship between my MAG (bin 3) and the 8 reference geneomes I chose

# identify the genes across the genomes of interest, align the sequences together, compare the sequences across all of our microorganisms -- phylogenetic tree

cd $OUTPUT_DIR

GToTree -a $ACCESSION_FILE \
	-f $MAGs \
	-H Bacteroidetes \
	-D -L Family,Genus,Species \
	-j $SLURM_CPUS_PER_TASK \
	-o $OUTPUT_DIR/${SAMPLE}_gtotree_output

# Change enviornments is not  necessary to add tree-builder: already within gtotree
