#!/bin/bash
#SBATCH --job-name=phfa_repeatmodeler 
#SBATCH --output=phfa_repeatmodeler.out
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --mail-type=FAIL,END
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=30
#SBATCH --mem=500gb
#SBATCH --time=124:00:00
module load repeatmodeler
BuildDatabase -name phfa.curated phfa.curated.FINAL.fa 
RepeatModeler -database phfa.curated -pa 30 -LTRStruct 
