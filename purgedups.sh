#!/bin/bash
#SBATCH --job-name=phfa_dupe
#SBATCH --output=dupelog.out
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=ethangrebler@ufl.edu
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=25
#SBATCH --mem=60gb
#SBATCH --time=08:00:00
module load minimap2
module load purge_dups

minimap2 -xasm20 -t 25 Phfa_hifi.bp.p_ctg.fa /blue/andrew.mongue/raw_data/AGI_AM_145/AM-145_4-insect_Pooled_HiFi_300pM-Cell8_\(all_samples\)/6822_import-dataset/hifi_reads/Phmy001a.fastq /blue/andrew.mongue/raw_data/AGI_AM_145/AM-145_4-insect_Pooled_HiFi_300pM_02-Cell1_\(all_samples\)/6843_import-dataset/hifi_reads/Phmy001b.fastq /blue/andrew.mongue/raw_data/AGI_redos/hifi_reads/Phmy001c.fastq  | gzip -c - > raw_reads.paf.gz

pbcstat raw_reads.paf.gz
calcuts PB.stat > cutoffs 2>calcults.log
split_fa Phfa_hifi.bp.p_ctg.fa >Phmy001.bp.p_ctg.split
minimap2 -xasm5 -DP Phmy001.bp.p_ctg.split Phmy001.bp.p_ctg.split | gzip -c - > Phmy001.bp.p_ctg.split.self.paf.gz
purge_dups -2 -T cutoffs -c PB.base.cov Phmy001.bp.p_ctg.split.self.paf.gz > dups.bed 2> purge_dups.log
get_seqs -e dups.bed Phfa_hifi.bp.p_ctg.fa

