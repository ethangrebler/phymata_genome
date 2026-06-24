#!/bin/bash
#SBATCH --job-name=rhne_trinity
#SBATCH -o trinity.out
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --mail-type=FAIL,END
#SBATCH -c 30
#SBATCH -t 30:00:00
#SBATCH --mem=80gb
module load trinity
Trinity --seqType fq --max_memory 80G --CPU 30 --left Rhodnius_neglectus_1.fastq.gz --right Rhodnius_neglectus_2.fastq.gz

