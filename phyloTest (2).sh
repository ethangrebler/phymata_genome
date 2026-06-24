#!/bin/bash
#SBATCH --job-name=phyloTest
#SBATCH -o phyloTest.log
#SBATCH --mail-type=FAIL,END
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH -t 96:00:00
#SBATCH -c 35
module purge
module load conda
conda activate /blue/andrew.mongue/ethangrebler/conda_envs/BUSCO_phylogenomics
python BUSCO_phylogenomics.py -i /blue/andrew.mongue/ethangrebler/ambushPhylogeny -o /blue/andrew.mongue/ethangrebler/Reduvioidea_Tree_Final_Revision -t 35 --busco_version_3 --gene_tree_program fasttree -psc 75 --busco_version_3

