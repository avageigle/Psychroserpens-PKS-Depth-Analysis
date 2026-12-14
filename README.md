# Psychroserpens-PKS-Depth-Analysis
Comparative analysis of polyketide biosynthetic potential in Psychroserpens across varying oceanic enviornments
Author: Ava Geigle 
Institution: Marist University
Date: December 2026

Research Question
How does polyketide biosynthetic potential vary among Psychroserpens in varying oceanic environments?

Hypothesis:
Increased ocean depth contributes to greater polyketide biosynthetic diversity. This could be supported by the different environmental conditions, such as pressure in deeper water. 

Methods:
Genome quality assessment using CheckM2
Taxonomic classification using GTDB-Tk
Genome phylogenetic analysis using GToTree
Biosynthetic gene cluster identification using antiSMASH
Protein identification using NCBI BLASTp
Multiple sequence alignment using MUSCLE v5.1
Protein phylogenetic reconstruction using FastTree v2.1.11
Phylogenetic visualization using iTOL

MAG Data: 
BAT -- original metagenomic sample (2,000 m)
Philippine Sea -- 25 m 
Luzon Strait -- 150 m
North Pacific Gyre -- 4,000 m 

Results:
antiSMASH predicted several biosynthetic gene cluster regions for PKSs -- all showed statistical evidence of type III polyketide 
gyre sample had hits of two different PKS gene regions, with two called biosynthetic gene clusters: type III polyketide synthase and arylpolyene 
The BAT sample and Luzon PKSs clustered together in the protein phylogeny 

Conclusion/Future Direction:
Further analysis of the gyre PKSs clusters would be necessary to establish possible correlation between polyketide specific biosynthetic potential and deep ocean enviornments
Obtain and analyze additional genomes of varying ocean depth and assess polyketide potential 
Analyze different environmental conditions (ex: salinity) on varying polyketide potential 

References: 
NCBI Psychroserpens Genomes
Yan et al. (2021) — Western Pacific Ocean genome data
Poff et al. (2021) — North Pacific Gyre genome data

## Data Availability and Accession Numbers

### Original Metagenomic Sequencing Data (BAT)

The original MAG (clean_3.fa) was reconstructed from metagenomic sequencing data obtained from the bathypelagic layer of the northeastern Indian Ocean (Wang et al. 2024).

- Sample ID: E87-31-2000
- Sampling Depth: 2,000 m
- Estimated Absolute Hydrostatic Pressure: 20.37 MPa
- SRA Run Accession: [SRR26502662](https://www.ncbi.nlm.nih.gov/sra/?term=SRR26502662)
- SRA Experiment: [SRX22206493](https://www.ncbi.nlm.nih.gov/sra/?term=SRX22206493)
- SRA Project: [SRP468222](https://www.ncbi.nlm.nih.gov/sra/?term=SRP468222)
- BioProject: [PRJNA1031568](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA1031568)
- Original Publication: [Wang et al. 2024](https://doi.org/10.1038/s41597-024-02939-4)

### Publicly Available Reference MAGs

The following Psychroserpens MAGs were obtained from NCBI for comparative analysis.

| Environment | MAG ID | Depth (m) | Genome Accession | BioSample |
|---|---|---:|---|---|
| Philippine Sea | HXMU1425-1 | 25 | [GCA_017641185.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_017641185.1/) | [SAMN16237298](https://www.ncbi.nlm.nih.gov/biosample/SAMN16237298) |
| Luzon Strait | HCUG1430-5 | 150 | [GCA_017644225.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_017644225.1/) | [SAMN16237215](https://www.ncbi.nlm.nih.gov/biosample/SAMN16237215) |
| North Pacific Gyre | DT_96 | 4,000 | [JABSRW000000000.1](https://www.ncbi.nlm.nih.gov/nuccore/JABSRW000000000) | [SAMN14675784](https://www.ncbi.nlm.nih.gov/biosample/SAMN14675784) |

### Code Availability

Notice: Analysis scripts, MAG sequences, genome quality reports, protein sequences, multiple sequence alignments, and phylogenetic files are available within this repository to support the reproducibility of this study.
