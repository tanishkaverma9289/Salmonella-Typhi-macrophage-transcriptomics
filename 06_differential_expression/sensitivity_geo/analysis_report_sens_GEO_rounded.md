# Primary DESeq2 analysis report: sens_GEO_rounded

Generated automatically on 2026-11-29 21:17 by `01_DESeq2_primary_analysis.R`. All numbers below are taken directly from this run.
Independent reanalysis of public data (GSE267899; Schade et al. 2024) in PMA-differentiated THP-1 macrophage-like cells. No new experimental data were generated.

## 1. Inputs and design
- Count matrix: `03_Processed_Data/counts_GEO_rounded.csv` (57773 genes x 18 samples).
- Gene filter: >= 10 counts in >= 3 samples; 16678 genes retained (independent Python expectation: 16678).
- Design: `~ replicate + group`; reference level of group = Uninfected; replicate = rep1/rep2/rep3 (sorting replicate used as batch by the original authors).
- Batch handling: replicate is a model covariate. No ComBat-seq or other count adjustment was applied.
- Wald test, Benjamini-Hochberg adjusted p-values with DESeq2 independent filtering (alpha = 0.05). Significance is defined by adjusted p-value only; no fold-change threshold.
- Coefficients: Intercept, replicate_rep2_vs_rep1, replicate_rep3_vs_rep1, group_Bystander_vs_Uninfected, group_HostKilled_vs_Uninfected, group_Mixed_vs_Uninfected, group_NonReplicating_vs_Uninfected, group_Replicating_vs_Uninfected.
- Genes with non-converged coefficients: 0.

## 2. Quality control
- Library size range: 17.086 to 61.131 million counts (3.578-fold). Size factors range 0.488 to 2.070.
- Outlier screen (mean Pearson correlation to other samples, vst): lowest = Uninfected_2 (0.872); samples flagged below mean - 3 SD: none. No sample was removed.

PCA variance and association with group / replicate (first 3 PCs):

| analysis | PC | pct_variance | R2_group | R2_replicate |
|---|---|---|---|---|
| all_18_samples | PC1 | 84.347 | 0.962 | 0.030 |
| all_18_samples | PC2 | 7.644 | 0.238 | 0.643 |
| all_18_samples | PC3 | 2.957 | 0.192 | 0.666 |
| infected_only | PC1 | 57.747 | 0.223 | 0.748 |
| infected_only | PC2 | 12.913 | 0.131 | 0.847 |
| infected_only | PC3 | 4.554 | 0.637 | 0.153 |
| replicate_removed_visual_only | PC1 | 91.387 | 0.995 | 1.62e-31 |
| replicate_removed_visual_only | PC2 | 2.970 | 0.765 | 2.10e-31 |
| replicate_removed_visual_only | PC3 | 0.983 | 0.072 | 2.15e-31 |

Figures: `09_Figures/sens_GEO_rounded/` (PCA_*, Sample_correlation_heatmap, Sample_distance_heatmap, QC_*, Volcano_*). Figures labelled VISUALISATION_ONLY use a replicate-adjusted display matrix that is never used for statistics.

## 3. Differential expression: all contrasts
Positive log2FC always means higher in the first-named group.

| contrast | tier | genes_tested | sig_0.05_total | sig_0.05_up_in_numerator | sig_0.05_up_in_reference | sig_0.01_total | sig_0.01_up_in_numerator | sig_0.01_up_in_reference |
|---|---|---|---|---|---|---|---|---|
| Replicating vs NonReplicating | PRIMARY | 16678 | 1346 | 783 | 563 | 623 | 362 | 261 |
| Replicating vs Uninfected | secondary | 16678 | 10578 | 5341 | 5237 | 9154 | 4726 | 4428 |
| NonReplicating vs Uninfected | secondary | 16678 | 10022 | 5024 | 4998 | 8531 | 4397 | 4134 |
| Bystander vs Uninfected | secondary | 16678 | 9807 | 4889 | 4918 | 8282 | 4259 | 4023 |
| HostKilled vs Uninfected | secondary | 16678 | 10284 | 5104 | 5180 | 8810 | 4478 | 4332 |
| Mixed vs Uninfected | secondary | 16678 | 10424 | 5210 | 5214 | 8964 | 4567 | 4397 |
| Replicating vs Bystander | benchmark (comparison also in published S3) | 16678 | 2962 | 1722 | 1240 | 1773 | 1088 | 685 |
| Replicating vs HostKilled | benchmark (comparison also in published S3) | 16678 | 769 | 426 | 343 | 350 | 184 | 166 |
| Replicating vs Mixed | benchmark (comparison also in published S3) | 16678 | 17 | 14 | 3 | 2 | 2 | 0 |

## 4. Primary comparison: Replicating vs NonReplicating
- Genes tested (non-NA adjusted p): 15384 of 16678 analysed.
- padj < 0.05: 1346 genes (783 higher in Replicating, 563 higher in NonReplicating).
- padj < 0.01 (original publication threshold): 623 genes (362 higher in Replicating, 261 higher in NonReplicating). The published S3 result for this comparison is 677 (408 / 269) from a different design and input processing.

Top 15 genes higher in Replicating (by adjusted p-value):

| symbol | gene_id | baseMean | log2FoldChange | lfcSE | padj |
|---|---|---|---|---|---|
| LIPA | ENSG00000107798 | 3584.676 | 1.190 | 0.161 | 4.56e-10 |
| DENND5A | ENSG00000184014 | 2005.037 | 1.048 | 0.153 | 1.51e-08 |
| REEP5 | ENSG00000129625 | 1835.521 | 0.756 | 0.112 | 2.14e-08 |
| CCL3L1 | ENSG00000205021 | 2883.253 | 1.758 | 0.267 | 6.10e-08 |
| VIM | ENSG00000026025 | 11220.653 | 1.179 | 0.179 | 6.10e-08 |
| CELSR1 | ENSG00000075275 | 773.048 | 1.170 | 0.184 | 2.30e-07 |
| SLAMF9 | ENSG00000162723 | 152.593 | 1.790 | 0.286 | 4.11e-07 |
| TNS1 | ENSG00000079308 | 668.471 | 1.897 | 0.306 | 5.35e-07 |
| IPO4 | ENSG00000196497 | 862.818 | 0.771 | 0.127 | 9.48e-07 |
| TXNDC5 | ENSG00000239264 | 1105.251 | 0.721 | 0.120 | 1.31e-06 |
| IL10 | ENSG00000136634 | 289.135 | 2.431 | 0.411 | 2.02e-06 |
| TNFRSF12A | ENSG00000006327 | 244.739 | 0.924 | 0.158 | 2.75e-06 |
| MAPK10 | ENSG00000109339 | 233.486 | 2.445 | 0.421 | 3.15e-06 |
| LRP1 | ENSG00000123384 | 7848.078 | 1.101 | 0.190 | 3.15e-06 |
| PFKFB4 | ENSG00000114268 | 868.625 | 0.687 | 0.119 | 3.69e-06 |

Top 15 genes higher in NonReplicating (by adjusted p-value):

| symbol | gene_id | baseMean | log2FoldChange | lfcSE | padj |
|---|---|---|---|---|---|
| VSIR | ENSG00000107738 | 1907.566 | -0.976 | 0.106 | 3.57e-16 |
| ADGRG5 | ENSG00000159618 | 439.621 | -1.902 | 0.240 | 1.74e-11 |
| FES | ENSG00000182511 | 1533.658 | -1.201 | 0.153 | 2.43e-11 |
| PPA1 | ENSG00000180817 | 1425.011 | -1.229 | 0.164 | 2.84e-10 |
| DOK2 | ENSG00000147443 | 3908.209 | -1.583 | 0.222 | 2.19e-09 |
| EPHB3 | ENSG00000182580 | 775.501 | -1.831 | 0.257 | 2.19e-09 |
| C15orf39 | ENSG00000167173 | 3235.675 | -1.214 | 0.183 | 5.42e-08 |
| PKIB | ENSG00000135549 | 1469.464 | -1.166 | 0.183 | 2.07e-07 |
| BTG2 | ENSG00000159388 | 21840.408 | -0.818 | 0.134 | 9.36e-07 |
| RIPOR2 | ENSG00000111913 | 388.813 | -2.117 | 0.349 | 1.04e-06 |
| BMF | ENSG00000104081 | 4700.396 | -0.834 | 0.138 | 1.21e-06 |
| SCAMP5 | ENSG00000198794 | 487.400 | -1.498 | 0.249 | 1.21e-06 |
| GSN | ENSG00000148180 | 7703.253 | -1.370 | 0.229 | 1.37e-06 |
| SMAP2 | ENSG00000084070 | 58938.541 | -0.556 | 0.093 | 1.53e-06 |
| CLEC7A | ENSG00000172243 | 710.426 | -1.169 | 0.199 | 2.29e-06 |

Full tables: `06_Differential_Expression/sens_GEO_rounded/DE_Replicating_vs_NonReplicating_full.csv` (columns: gene_id, symbol, baseMean, log2FoldChange, lfcSE, stat, pvalue, padj, shrunken LFC).

## 5. Descriptive benchmark against published Supplementary Table S3
Benchmarks are descriptive (reference points of 95% direction agreement and Spearman 0.85 were pre-specified but are not pass/fail criteria). The published analysis used pairwise models on ComBat-seq-adjusted counts, so exact agreement is not expected.

| contrast | genes_tested_in_both | spearman_log2FC_jointly_tested | published_sig_padj0.01 | ours_sig_padj0.05 | ours_sig_padj0.01 | overlap_ours0.05_pub0.01 | pct_published_recovered_at_ours0.05 | jaccard_ours0.05_pub0.01 | direction_agreement_pct_among_sig_in_both |
|---|---|---|---|---|---|---|---|---|---|
| Replicating_vs_NonReplicating | 14195 | 0.877 | 677 | 1346 | 623 | 510 | 75.332 | 0.337 | 100 |
| Replicating_vs_Uninfected | 16631 | 0.975 | 8032 | 10578 | 9154 | 7799 | 97.099 | 0.721 | 99.987 |
| NonReplicating_vs_Uninfected | 16551 | 0.969 | 6814 | 10022 | 8531 | 6672 | 97.916 | 0.656 | 99.955 |
| Bystander_vs_Uninfected | 16652 | 0.918 | 7598 | 9807 | 8282 | 7078 | 93.156 | 0.685 | 99.972 |
| HostKilled_vs_Uninfected | 16606 | 0.979 | 7653 | 10284 | 8810 | 7465 | 97.543 | 0.713 | 99.987 |
| Mixed_vs_Uninfected | 16585 | 0.976 | 7805 | 10424 | 8964 | 7625 | 97.694 | 0.719 | 99.974 |
| Replicating_vs_Bystander | 15606 | 0.915 | 1150 | 2962 | 1773 | 1053 | 91.565 | 0.344 | 100 |
| Replicating_vs_HostKilled | 14516 | 0.865 | 639 | 769 | 350 | 352 | 55.086 | 0.333 | 100 |
| Replicating_vs_Mixed | 11150 | 0.803 | 116 | 17 | 2 | 6 | 5.172 | 0.047 | 100 |

## 6. Genes named in the original paper (primary contrast)

24 of 24 genes have the direction stated by the original authors in our analysis; 19 are significant at padj < 0.05 and 15 at padj < 0.01.

| gene | claim | log2FC_Rep_over_NonRep | padj | direction_consistent_with_paper |
|---|---|---|---|---|
| IL1B | up_in_Replicating | 0.942 | 0.577 | TRUE |
| TNF | up_in_Replicating | 0.787 | 0.112 | TRUE |
| CD40 | up_in_Replicating | 0.678 | 0.008 | TRUE |
| IL10 | up_in_Replicating | 2.431 | 2.02e-06 | TRUE |
| IL23A | up_in_Replicating | 1.750 | 0.010 | TRUE |
| CSF2 | up_in_Replicating | 2.421 | 2.18e-05 | TRUE |
| CSF3 | up_in_Replicating | 2.733 | 0.015 | TRUE |
| CXCL8 | up_in_Replicating | 1.033 | 2.22e-04 | TRUE |
| CXCL2 | up_in_Replicating | 0.956 | 4.03e-05 | TRUE |
| MMP1 | up_in_Replicating | 2.030 | 0.011 | TRUE |
| MMP3 | up_in_Replicating | 4.011 | 0.073 | TRUE |
| CCL20 | up_in_Replicating | 1.452 | 0.108 | TRUE |
| SLC2A1 | up_in_Replicating | 0.591 | 0.050 | TRUE |
| HK2 | up_in_Replicating | 1.107 | 0.006 | TRUE |
| ENO2 | up_in_Replicating | 1.976 | 2.44e-05 | TRUE |
| PGAM1 | up_in_Replicating | 0.468 | 6.11e-04 | TRUE |
| LDHA | up_in_Replicating | 0.500 | 0.003 | TRUE |
| NPC2 | up_in_Replicating | 0.531 | 7.91e-04 | TRUE |
| GBA | up_in_Replicating | 0.638 | 3.89e-06 | TRUE |
| PTGS2 | up_in_Replicating | 1.059 | 0.011 | TRUE |
| IL4R | up_in_Replicating | 0.494 | 0.066 | TRUE |
| S100A8 | up_in_NonReplicating | -1.386 | 8.67e-04 | TRUE |
| S100A9 | up_in_NonReplicating | -1.017 | 7.35e-05 | TRUE |
| S100A12 | up_in_NonReplicating | -1.469 | 1.30e-04 | TRUE |

## 7. Limitations and notes
- n = 3 biological replicates per group; replicate is assumed to represent sort/batch (dates and lanes are not available in the public metadata).
- Genes with very low counts have NA adjusted p-values through DESeq2 independent filtering; genes flagged by Cook's distance have NA p-values.
- Symbols: current HGNC symbols from org.Hs.eg.db where available, otherwise legacy GRCh37 symbols from the GEO file (column `symbol_source`). Ensembl ID is the only join key.
- Shrunken log2FC (ashr) is provided for plotting/ranking only; all tests use unshrunken estimates.
- This report is descriptive. Biological interpretation, enrichment analysis and sensitivity analyses (GEO matrix, pairwise models, limma-voom) are separate stages.

Software: see `10_Tables/software_versions_sens_GEO_rounded.csv` and `06_Differential_Expression/sens_GEO_rounded/sessionInfo.txt`.
