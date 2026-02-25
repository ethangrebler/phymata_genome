#!/bin/bash
#SBATCH --job-name=phfa_repeatmasker
#SBATCH --output=phfa_repeatmasker.out
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=28
#SBATCH --mem=50gb
#SBATCH --time=28:00:00
module load repeatmasker
RepeatMasker -pa 28 -s -xsmall \
-lib phfa.curated-families.fa \
phfa.curated.FINAL.fa \
-dir /blue/andrew.mongue/ethangrebler/annotation
