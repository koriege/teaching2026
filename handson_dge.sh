#!/usr/bin/env bash

# useful shell options
trap 'echo "exited with code $?"' EXIT
set -o errexit -o pipefail

# default variables
fun=:
workdir=/mnt/local/project_x

function usage(){
	echo "requirement: installed and activated conda environment. source $workdir/conda/bin/activate tools"
	echo "usage: $(basename $0) -f <function> -w <workdir>"
	echo "-f <function> : name of a function defined in $(basename $0) to be executed"
	echo "-w <workdir>  : working directory. default: $workdir"
}

# option parser
while getopts 'f:w:h' arg; do
	case $arg in
	f) fun="$OPTARG"
	   echo "running $fun"
	   ;;
	w) workdir="$OPTARG"
	   echo "using working directory $fun"
	   ;;
	h) usage
	   exit 0
	   ;;
	*) exit 1;;
	esac
done
[[ $# -eq  0 ]] && usage && exit 1

mkdir -p $workdir
cd $workdir

############################################

# function definition
function recap(){
	# DO NOT RUN !
	return

	# positional arguments
	echo $1 $2
	echo $@
	echo $#

	# relative paths
	mkdir -p newdir/new_subdir1 newdir/new_subdir2
	# absolute paths
	mkdir -p /home/<user>/newdir/new_subdir1

	cd newdir/new_subdir1
	cd ../new_subdir2
	cd

	# list, rename and remove
	ls newdir
	mv newdir newdir_toremove
	rm -rf newdir_toremove

	# variables
	variable=42
	echo $variable
	declare -a array=(4 2 5 3)
	echo ${array[0]}
	echo ${array[@]}
	echo ${#array[@]}

	# quotes and escaping
	echo "variable: $variable"
	echo 'variable: $variable'
	echo "variable: \$variable"

	# pipes
	echo $variable | rev

	# file operations
	echo hello > file.txt
	echo world >> file.txt
	cat file.txt
	head -n 1 file.txt
	tail -n 1 file.txt

	# command substitution
	echo $(head -1 file.txt)
	variable=$(head -1 file.txt)

	# process substitution
	cat <(echo $variable | rev)

	# command groups
	{ echo hello; echo world; } | tail -n 1

	# post execution
	echo "echo foo" | xargs -I {} bash -c {}
	echo "file.txt" | xargs -I {} bash -c 'cat {}'
	cat "file.sh" | xargs -I {} bash

	# loops and conditions
	for i in 1 2 3 4; do
		echo $i
	done

	while read -r col1 col2 rest; do
		echo $col1
		echo $col2
		echo $rest
	done < file.txt

	# == != -eq -gt -lt
	if [[ ! 1 -gt 2 ]]; then
		echo true
	else
		echo false
	fi

	if [[ "$i" == "foo" ]]; then
		echo true
	else
		echo false
	fi

	# parallelize task execution
	threads=4
	for i in {1..10}; do
		s=$((RANDOM%10))
		echo "sleep $s; echo 'taks $i slept $s seconds'"
	done | xargs -P $threads -I {} bash -c {}
}

############################################
# Task 0
# download and setup conda with a tools environment by executing the setup function
######################

function setup(){
	# conda setup
	ulimit -n $(ulimit -Hn)
	mkdir -p conda
	wget -O miniconda.sh https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh
	bash miniconda.sh -b -u -f -p conda

	# setup conda env + tools
	source conda/bin/activate
	conda env config vars set MAMBA_NO_BANNER=1
	mamba update -y mamba
	mamba create -y -n tools
	mamba install -n tools -y --override-channels -c conda-forge -c bioconda -c r fastqc samtools trimmomatic segemehl subread rseqc bioconductor-deseq2
	mamba clean -y -a

	# load conda env with tools
	conda activate tools
	conda deactivate

	# download genome data
	mkdir -p raw
	wget -O raw/genome.gtf https://github.com/destairdenbi/trainings/raw/master/raw_data/rna/hg38.goi.gtf
	wget -O raw/genome.fa https://github.com/destairdenbi/trainings/raw/master/raw_data/rna/hg38.goi.fa
	exit
}

############################################
# Task 1
# from https://github.com/destairdenbi/trainings/raw/master/raw_data/rna/SE/
# wget (see above) the following files and store them in your raw directory
# hint: for x in a b c; do echo "hallo $x"; done
#
# rna_ctr.N1.fastq.gz
# rna_ctr.N2.fastq.gz
# rna_ctr.N3.fastq.gz
# rna_ctr.N4.fastq.gz
# rna_treat.N1.fastq.gz
# rna_treat.N2.fastq.gz
# rna_treat.N3.fastq.gz
# rna_treat.N4.fastq.gz
######################
# Solution 1

function solution1(){
	return
}

############################################
# Task 2
# declare reasonable, hardware specific variables
# declare two variables which yield the path to our reference
# hint: see or set programmatically from /proc/cpuinfo
######################
# Solution 2
# declare some hardware specific variables
# hint: see or set programmatically from /proc/cpuinfo

threads=$(grep -c processor /proc/cpuinfo)
genome=raw/genome.fa
annotation=raw/genome.gtf

############################################
# Task 3 - quality inspection
# iterate over all fastq files and apply the tool fastqc. save results in a new directory "quality"
# hint 1: for file in *
# hint 2: fastqc -h
######################
# Solution 3

function solution3(){
	return
}

############################################
# Task 4 - quality trimming
# iterate over all fastq files and apply the tool trimmomatic. save results in a new directory "trimmed"
# hint 1: for file in *
# hint 2: trimmomatic SE -threads $threads $file trimmed/$(basename $file) SLIDINGWINDOW:5:20 MINLEN:20
######################
# Solution 4

function solution4(){
	return
}

############################################
# Task 5 - genome index and mapping
# iterate over all trimmed fastq files and apply the tool segemehl. save results in a new directory "mapped"
# hint 1: for file in *
# hint 2: segemehl.x -h
######################
# Solution 5

function solution5(){
	return
}

############################################
# Task 6 - mapping filter
# iterate over mapped bam files and filter alignments for primary reads and filter out unmapped ones.
# subsequently sort alignments by position and save results in a new directory "filtered"
# hint 1: for file in *
# hint 2: samtools flags -h
# hint 3: samtools view -h
# hint 4: samtools sort -h
# hint 5: samtools ... | samtools ...
######################
# Solution 6

function solution6(){
	return
}

############################################
# Task 7 - index mappings
# iterate over mapped bam files and index them for fast alignment retrieval
# hint 1: for file in *
# hint 2: samtools index -h
######################
# Solution 7

function solution7(){
	return
}

############################################
# Task 8 - infer library strandness
######################
# Solution 8

function solution8(){
	perl -lane 'next unless $F[2] eq "exon"; print $F[6] eq "+" ? join"\t",($F[0],$F[3],$F[4],$F[1],0,$F[6]) : join"\t",($F[0],$F[3],$F[4],$F[1],0,$F[6])' $annotation > $annotation.bed
	infer_experiment.py -q 0 -i $(ls filtered/*.bam | head -n 1) -r $annotation.bed
	return
}

############################################
# Task 9 - read quantification
# iterate over indexed bam files and extract the raw read count per annotated gene on exon level and save results in a new directory "counted".
# supply the correct strandness information parameter for option "-s"
# subsequently extract from the tabular output files the gene-name and raw-read-count columns
# hint 1: for file in *
# hint 2: featureCounts -T $cpus -Q 0 -s ... -t exon -g gene_name -a $annotation -o $out $file
# hint 3: tail -n +3 $out | cut ...
######################
# Solution 9

function solution9(){
	return
}

############################################
# Task 10 - differntial gene expression analysis
# collect and annotate count file-paths in a comma serated file with header line "sample,countfile,condition"
# write an R script to wrap up the very basic functions towards an analysis of a single condition comparison.
# hint 1: learn R
# hint 2: see deseq2 vignette from bioconductor
######################
# Solution 10

function solution10(){
	mkdir -p deseq
	echo "sample,countfile,condition" > deseq/input.csv
	for file in $(ls counted/*.tsv); do
		condition=$(basename $file | cut -d '.' -f 1)
		sample=$(basename $file .tsv)
		echo "$sample,$file,$condition" >> deseq/input.csv
	done

	cat <<- 'EOF' > deseq.R
		library("DESeq2")
		samples <- read.table("deseq/input.csv", header=T, sep=",")
		ddsHTSeq <- DESeqDataSetFromHTSeqCount(sampleTable=samples, directory=".", design= ~ condition)
		dds <- DESeq(ddsHTSeq)
		ddsr <- results(dds, contrast=c("condition","rna_treat","rna_ctr"))
		write.table(data.frame(id=rownames(ddsr),ddsr), row.names = F, file="deseq/output.tsv", quote=F, sep="\t")
	EOF

	Rscript deseq.R
	return
}

############################################
# Task 11 - differntial gene expression analysis and visualization
# perform count data normalization with variance correction
# plot pca and heatmap from z-scores
######################
# Solution 11

function solution11(){
	cat <<- 'EOF' > deseq+.R
		library("DESeq2")
		library("ggplot2")
		library("pheatmap")

		samples <- read.table("deseq/input.csv", header=T, sep=",")
		ddsHTSeq <- DESeqDataSetFromHTSeqCount(sampleTable=samples, directory=".", design= ~ condition)
		dds <- DESeq(ddsHTSeq)
		ddsr <- results(dds, contrast=c("condition","rna_treat","rna_ctr"))
		write.table(data.frame(id=rownames(ddsr),ddsr), row.names = F, file="deseq/output.tsv", quote=F, sep="\t")

		vsd = varianceStabilizingTransformation(dds, blind=FALSE)
		pca = prcomp(t(assay(vsd)), scale = F)
		percentVar = round(100*pca$sdev^2/sum(pca$sdev^2),1)
		pcad = data.frame(PC1 = pca$x[,1], PC2 = pca$x[,2], condition = samples$condition)
		ggplot(pcad, aes(PC1, PC2, color=condition, group=condition)) +
		  geom_point(size=3) +
		  xlab(paste0("PC1: ",percentVar[1], "% variance")) +
		  ylab(paste0("PC2: ",percentVar[2], "% variance"))
		ggsave("deseq/pca.pdf")

		zscores <- as.data.frame(assay(vsd))
		zscores <- zscores-rowMeans(zscores)
		zscores <- zscores/apply(zscores,1,sd)
		pheatmap(zscores, color=colorRampPalette(c("blue","white","red"))(100), cluster_cols=F, filename="deseq/heatmap.pdf")
	EOF

	Rscript deseq+.R
}

$fun; exit
