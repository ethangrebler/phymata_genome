#!/bin/bash
#SBATCH --job-name=interproscan_test_Venom
#SBATCH -o kalli.log
#SBATCH --mail-type=FAIL,END
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH -t 96:00:00
#SBATCH -c 30
#SBATCH --mem=25gb
module purge
module load interproscan
module load java/11
interproscan.sh -i rhpr_sialome.fa -cpu 30 -b Venom.interproscan 
