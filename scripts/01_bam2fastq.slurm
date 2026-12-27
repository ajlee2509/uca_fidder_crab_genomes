#!/bin/bash
#SBATCH --export=NONE
#SBATCH --job-name=crab_pbtk_bam2fastq
#SBATCH --time=24:00:00
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=50GB
#SBATCH --output=crab_pbtk_bam2fastq.%j.out
#SBATCH --error=crab_pbtk_bam2fastq.%j.err
#SBATCH --mail-user=YOUR_EMAIL@tamu.com
#SBATCH --mail-type=ALL

set -eo pipefail

module load Anaconda3
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate pbtools

RAW_DIR="00_raw_data"
OUT_DIR="01_fastq."
mkdir -p "$OUT_DIR" logs

for BAM in m84280_*.bam; do
    OUT="${BAM%.bam}"
    echo "Converting $BAM -> ${OUT}.fastq.gz"
    bam2fastq -o "$OUT" "$BAM"
done
