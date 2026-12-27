# uca_fidder_crab_genomes
# De Novo Reference Genome Assembly of the _Uca_ Fidder crabs 
**Author** Alex Lee, Undergraduate Research Scholar Thesis (Fall 2026)
**Advisor** Dr. Davis - Evolutionary & Medical Genomics Lab, Texas A&M 
**Environment:** TAMU HPRC Grace Cluster

## Project Overview: 
This repository documents the bioinformatic workflow and SLURM scripts needed to assemble a *de novo* reference genome for *Uca* 

##Sequencing Data: 
* PacBio Revio (HiFi Reads)
* Input files: two SMRT combined cells (m84280_260724_220157_s1.hifi_reads.bam and m84280_260804_013646_s1.hifi_reads.bam) containing 27 individuals
* Notes: .bam and .fastq files are stored on the HPRC TAMU Grace terminal, and are excluded from repository due to file sizes.

##Pipeline Progress: 
- [X] Environment setup: Config 'pbtools' Conda enviornment (pbtk, lima) 
- [X] BAM to FASTQ Conversion: Converted HiFi .bam files to .fastq.gz using PacBio bam2fastq 
- [] Quality Control: Run FASTQC on pooled .fastq.gz files to verify quality
- [] Demultiplexing: Split the pooled .bam files into individual crab species using PacBio 'lima' and barcodes.fasta
- [] De Novo assembly: assemble individual HiFI reads with hifiasm
- [] Assembly Evaluation: Asses Contiguity and completeness using BUSCO

