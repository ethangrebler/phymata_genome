#!/bin/bash
#SBATCH --job-name=sialome
#SBATCH --output=sialome.out
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --mail-type=FAIL,END
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=35
#SBATCH --mem=90gb
#SBATCH --time=124:00:00
module purge
module load proteinortho/5.11
proteinortho5 -cpus=35 -clean ectr_sialome.aa.fa  ontr_sialome.aa.fa  phmy.longest.trx.fa  rhpr_sialome.aa.fa  trdi_sialome.aa.fa -project=sialome
