#!/bin/bash 
#SBATCH --job-name=Phmy_jellyfish 
#SBATCH -o Phmy_count.out 
#SBATCH --mail-user=ethangrebler@ufl.edu 
#SBATCH --mail-type=FAIL,END 
#SBATCH -c 22 
#SBATCH -t 30:00:00
module load jellyfish
jellyfish count -m 21 -s 100M -t 22 -C <(cat /blue/andrew.mongue/raw_data/AGI_AM_145/AM-145_4-insect_Pooled_HiFi_300pM-Cell8_\(all_samples\)/6822_import-dataset/hifi_reads/Phmy001a.fastq) <(cat /blue/andrew.mongue/raw_data/AGI_AM_145/AM-145_4-insect_Pooled_HiFi_300pM_02-Cell1_\(all_samples\)/6843_import-dataset/hifi_reads/Phmy001b.fastq)<(cat /blue/andrew.mongue/raw_data/AGI_redos/hifi_reads/Phmy001c.fastq)
