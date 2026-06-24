#!/bin/bash
#SBATCH --job-name=Phfa_busco
#SBATCH -o Phfa_busco.out
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --mail-type=FAIL,END
#SBATCH -c 25
#SBATCH -t 20:00:00

module load busco
busco -c 25 -m genome -i purged.fa -o phfa_busco_purged -l hemiptera_odb10
