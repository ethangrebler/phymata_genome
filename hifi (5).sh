#!/bin/bash
#SBATCH --job-name=Phfa_hifiasm
#SBATCH -o Phfa_hifiasm.out
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --mail-type=FAIL,END
#SBATCH -c 25
#SBATCH --mem-per-cpu=14gb
#SBATCH -t 80:00:00
module load ufrc
module load hifiasm
hifiasm -o Phfa_hifi -l 3 -t 25 /blue/andrew.mongue/raw_data/AGI_AM_145/AM-145_4-insect_Pooled_HiFi_300pM-Cell8_\(all_samples\)/6822_import-dataset/hifi_reads/Phmy001a.fastq /blue/andrew.mongue/raw_data/AGI_AM_145/AM-145_4-insect_Pooled_HiFi_300pM_02-Cell1_\(all_samples\)/6843_import-dataset/hifi_reads/Phmy001b.fastq /blue/andrew.mongue/raw_data/AGI_redos/hifi_reads/Phmy001c.fastq --hom-cov 8
