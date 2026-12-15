# Salmonella Typhi–Host Transcriptomic Response

### An independent RNA-seq reanalysis of host transcriptional responses associated with different intracellular replication states of *Salmonella enterica* serovar Typhi in THP-1-derived macrophage-like cells.

**Research areas:** Host–pathogen interactions | Transcriptomics | Differential gene expression | Immunology | Functional enrichment

---

## Project Overview

The interaction between intracellular bacterial pathogens and host immune cells involves complex changes in gene expression, cellular metabolism, immune signalling and stress-response pathways.

*Salmonella enterica* serovar Typhi (*S. Typhi*), the causative agent of typhoid fever, is capable of interacting with host cells and occupying intracellular environments. The ability of bacteria to survive and replicate within host cells is an important aspect of host–pathogen biology.

However, host cells associated with different intracellular bacterial replication states may exhibit different transcriptional profiles.

This project investigates these differences through an independent computational reanalysis of publicly available RNA-sequencing data from THP-1-derived macrophage-like cells challenged with *S. Typhi*.

The primary focus is the comparison between the **Replicating** and **NonReplicating** experimental conditions.

The analysis combines differential gene expression, exploratory functional enrichment, sample-level quality assessment and cross-matrix sensitivity analysis to examine transcriptional patterns associated with these conditions.

Rather than attempting to establish a new molecular mechanism, this project aims to systematically re-examine the available data, assess the consistency of gene expression estimates and identify biological processes represented among the differentially expressed genes.

## Research Background and Rationale

Macrophages are important components of the innate immune system. They recognise, engulf and respond to microorganisms through processes involving phagocytosis, inflammatory signalling, intracellular antimicrobial responses and metabolic regulation.

Intracellular pathogens can interact with these cellular processes in different ways.

The transcriptional response of a host cell may reflect several interconnected biological processes, including:

- Recognition of microbial components and activation of immune signalling.
- Production and regulation of inflammatory mediators.
- Changes in carbohydrate and lipid metabolism.
- Cellular stress responses and protein processing.
- Regulation of intracellular trafficking and vesicular processes.
- Changes in cell-cycle-associated gene expression.

RNA sequencing provides an opportunity to examine these responses at the transcriptome level by measuring gene expression across experimental conditions.

### Central research question

**How does the host transcriptional profile differ between THP-1-derived macrophage-like cells associated with replicating and non-replicating intracellular *S. Typhi*?**

### Objectives

1. Examine the overall transcriptional variation across the six experimental conditions.
2. Identify differentially expressed genes associated with intracellular bacterial replication-state conditions.
3. Characterise the differences between replicating and non-replicating conditions.
4. Explore biological processes and pathways represented among differentially expressed genes.
5. Compare results obtained from two count matrices derived from the same study.
6. Evaluate the consistency of gene-level differential expression estimates and their biological interpretation.

## Dataset and Experimental Design

### Data source

The analysis uses publicly available RNA-seq data from the following GEO accession:

**GSE267899 — NCBI Gene Expression Omnibus**

https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE267899

The original dataset was generated in the source study by Schade et al. (2024).

### Experimental model

| Feature | Description |
|---|---|
| Host cell model | PMA-differentiated THP-1 cells |
| Cell type | Human macrophage-like cells |
| Pathogen | *Salmonella enterica* serovar Typhi |
| Data type | RNA sequencing |
| Total samples | 18 |
| Experimental groups | 6 |
| Replicates | 3 per group |

THP-1 is a human monocytic cell line that can be differentiated into macrophage-like cells. Therefore, the findings should be interpreted in the context of this in-vitro cell model rather than treated as direct evidence of responses in primary human macrophages.

### Experimental conditions

The dataset includes six experimental groups:

| Group | Experimental condition |
|---|---|
| Uninfected (Naive) | Uninfected control cells |
| Bystander | Bystander cell population |
| Replicating | Replicating intracellular bacterial condition |
| NonReplicating | Non-replicating intracellular bacterial condition |
| HostKilled | Host-killed bacterial condition |
| Mixed | Mixed bacterial replication-state condition |

Each condition contains three biological replicates.

### Count matrices

Two count matrices were used for separate analytical purposes:

**Primary analysis — S1 supplementary count matrix**

The integer count matrix provided in the original study's S1 supplementary material was selected as the primary input for differential expression analysis.

**Sensitivity analysis — GEO-derived count matrix**

The count matrix obtained from GEO was processed separately and used to assess whether the main expression patterns were consistent across the two data sources.

**Published benchmark — S3 supplementary results**

The published differential expression results provided in the study's S3 supplementary material were used as a reference for comparison. They were treated as a benchmark rather than as ground truth.

## Computational Workflow

The workflow was conducted using R, DESeq2 and PowerShell on a Windows environment.

### Data preparation and validation

The initial data-processing stage involved:

- Importing the S1 supplementary count matrix and GEO-derived count matrix.
- Inspecting gene identifiers and gene annotations.
- Checking sample correspondence between the count matrices and sample metadata.
- Examining missing values and invalid count entries.
- Comparing library sizes across the two matrices.
- Preparing the experimental metadata for downstream modelling.

A low-count filtering criterion was applied, retaining genes with at least 10 counts in at least three samples.

The primary S1 analysis retained 16,813 genes for downstream testing.

### Quality control and exploratory analysis

Quality assessment was conducted before interpreting differential expression results.

The following analyses were performed:

**Principal component analysis (PCA)**

PCA was used to examine overall sample-level variation and visualise similarities and differences between experimental conditions.

Both the complete dataset and infected experimental conditions were examined.

#### Figure 1. Overall sample distribution

![Overall PCA](08_figures/primary_s1/PCA/PCA_all_PC1_PC2.png)

*Figure 1. Principal component analysis of all six experimental groups, showing overall sample-level variation.*

**Sample correlation analysis**

Sample-to-sample correlation was assessed to examine similarities in expression profiles across biological replicates and experimental groups.

**Sample distance analysis**

Sample distance heatmaps were generated to visualise relationships between samples based on their expression profiles.

**Library size and count distribution**

Library sizes and count distributions were examined to assess differences in sequencing depth and overall count characteristics.

**Dispersion estimation and Cook's distance**

DESeq2 dispersion estimates and Cook's distance diagnostics were examined to assess aspects of statistical modelling and potential influential observations.

### Differential gene expression analysis

Differential expression analysis was performed using DESeq2.

The primary design formula was:

`~ replicate + group`

The model included replicate and experimental group as explanatory variables.

The primary comparison was:

**Replicating vs NonReplicating**

Additional contrasts were included to examine other experimental conditions relative to one another.

#### Nine differential expression contrasts

| No. | Comparison |
|---|---|
| 1 | Replicating vs NonReplicating |
| 2 | Replicating vs Uninfected |
| 3 | NonReplicating vs Uninfected |
| 4 | Bystander vs Uninfected |
| 5 | HostKilled vs Uninfected |
| 6 | Mixed vs Uninfected |
| 7 | Replicating vs Bystander |
| 8 | Replicating vs HostKilled |
| 9 | Replicating vs Mixed |

#### Statistical thresholds

Adjusted p-values were calculated using the Benjamini–Hochberg procedure.

Two significance thresholds were examined:

- **padj < 0.05:** Primary threshold for identifying statistically significant differentially expressed genes.
- **padj < 0.01:** More stringent threshold, also used for comparison with the published study.

Full DESeq2 result tables were retained to preserve the statistics for all tested genes, including base mean, log2 fold change, standard error, test statistic, p-value and adjusted p-value.

Significant gene tables were also generated separately for the two thresholds.

### Sensitivity analysis using the GEO count matrix

The differential expression workflow was repeated using the GEO-derived rounded count matrix.

This analysis was performed separately from the primary S1 analysis.

The objective was to investigate whether the observed expression patterns were sensitive to the choice of count matrix.

The comparison included:

- Shared genes between the two analyses.
- Overlap of statistically significant genes.
- Directional agreement of log2 fold changes.
- Spearman correlation of gene-level log2 fold-change estimates.
- Differences in the number of significant genes.

### Comparison with published results

The published differential expression results from the original study's S3 supplementary material were harmonised for comparison with the independent reanalysis.

This comparison was used to examine whether selected published gene-level findings and overall differential expression patterns were consistent with the present workflow.

Differences in statistical significance were not automatically interpreted as errors, since results can depend on the count input, filtering, model specification, gene annotation and statistical workflow.

### Functional enrichment analysis

Exploratory functional enrichment was performed to investigate the biological annotations represented among differentially expressed genes.

The analysis included:

- Gene Ontology Biological Process (GO BP).
- Gene Ontology Molecular Function (GO MF).
- Gene Ontology Cellular Component (GO CC).
- Kyoto Encyclopedia of Genes and Genomes (KEGG) pathways.

Enrichment analysis was used to identify over-represented functional annotations among selected gene lists.

Gene identifier mapping was performed for pathway analysis, with some genes remaining unmapped during Ensembl-to-Entrez conversion.

The results are therefore interpreted with consideration of annotation coverage and mapping limitations.

## Results and Main Observations

### Differential expression: Replicating vs NonReplicating

The primary S1 analysis identified the following results:

| Metric | Result |
|---|---:|
| Genes retained after filtering | 16,813 |
| Genes tested by DESeq2 | 15,183 |
| Significant genes (padj < 0.05) | 1,152 |
| Higher in Replicating | 652 |
| Higher in NonReplicating | 500 |
| Significant genes (padj < 0.01) | 487 |
| Higher in Replicating at padj < 0.01 | 275 |
| Higher in NonReplicating at padj < 0.01 | 212 |

The results demonstrate differences in host gene expression between the two experimental conditions.

The full results, including fold changes and adjusted p-values, are available in the differential expression folder.

### Main differential expression visualisation

The volcano plot presents the relationship between estimated log2 fold changes and statistical significance for the Replicating vs NonReplicating comparison.

It provides a visual overview of genes showing higher or lower expression in the two conditions.

#### Figure 2. Differential expression: Replicating vs NonReplicating

![Volcano plot showing differential gene expression](08_figures/primary_s1/volcano_plots/Volcano_Replicating_vs_NonReplicating.png)

*Figure 2. Volcano plot showing differential gene expression between Replicating and NonReplicating conditions. The x-axis represents log2 fold change, while the y-axis represents statistical significance (-log10 adjusted p-value).*

### Expression patterns across samples

The top-50 gene heatmap provides an overview of expression patterns across the samples.

It helps visualise whether selected differentially expressed genes show condition-associated patterns across the experimental groups.

#### Figure 3. Top 50 differentially expressed genes

![Top 50 gene expression heatmap](08_figures/primary_s1/heatmaps/Primary_top50_heatmap_replicate_effect_removed_VISUALISATION_ONLY.png)

*Figure 3. Heatmap showing the expression patterns of the top 50 differentially expressed genes across experimental samples. The visualisation accounts for replicate effects, allowing comparison of expression patterns across experimental conditions.*

The heatmap is descriptive and should be interpreted alongside the underlying differential expression statistics.

### Functional enrichment patterns

The exploratory enrichment analysis identified different functional annotation patterns between genes with higher expression in the Replicating and NonReplicating conditions.

#### Genes with higher expression in Replicating

Enriched annotations included:

- Carbohydrate derivative catabolism.
- Lipid localization and transport.
- Hypoxia-associated responses.
- Inflammatory and cytokine-related signalling.
- Endoplasmic reticulum protein processing.

These annotations suggest that genes associated with metabolism, inflammatory responses and cellular stress are represented among the genes with higher expression in the Replicating condition.

#### Genes with higher expression in NonReplicating

Enriched annotations included:

- Mitotic nuclear division.
- Chromosome segregation.
- Sister chromatid segregation.
- Cell-cycle-associated processes.

These results indicate that cell-cycle-related genes are represented among the genes with higher expression in the NonReplicating condition.

The enrichment of cell-cycle-associated annotations does not establish that macrophage proliferation occurred.

Likewise, pathway labels involving vascular development or disease-associated KEGG pathways should be interpreted as annotations to overlapping genes, not evidence that those biological events or diseases occurred in the experimental system.

### Cross-matrix robustness analysis

A comparison was performed between the primary S1 analysis and the GEO-derived sensitivity analysis.

| Metric | Result |
|---|---:|
| Genes in S1 analysis | 16,813 |
| Genes in GEO analysis | 16,678 |
| Shared genes | 16,627 |
| S1 significant genes (padj < 0.05) | 1,152 |
| GEO significant genes (padj < 0.05) | 1,346 |
| Significant in both analyses | 935 |
| S1-only significant genes | 217 |
| GEO-only significant genes | 411 |
| Directionally consistent jointly significant genes | 935/935 |
| Spearman correlation across shared genes | 0.8949 |
| Spearman correlation among jointly significant genes | 0.9933 |

Although the number of significant genes differed between the two count matrices, the 935 genes significant in both analyses showed complete directional agreement in their estimated log2 fold changes.

The high correlation among jointly significant genes indicates strong agreement in effect-size direction and relative estimates for this subset.

However, the differences in significance demonstrate that statistical results can be influenced by the choice of count matrix.

These comparisons provide a sensitivity assessment, not independent experimental validation, because both matrices originate from the same underlying study.

#### Figure 4. Agreement Between Log2 Fold-Change Estimates

![Agreement between S1 and GEO log2 fold changes](08_figures/integrated/S1_GEO_log2FC_agreement.png)

*Figure 4. Agreement between log2 fold-change estimates obtained using the primary S1 count matrix and the GEO-derived rounded count matrix.*

#### Figure 5. Comparison of Significant Differentially Expressed Genes

![Comparison of significant gene counts](08_figures/integrated/S1_GEO_significant_gene_counts.png)

*Figure 5. Comparison of significant gene counts identified using the two count matrices.*

## Selected Genes of Interest

A targeted set of 26 genes was examined because they represented biological processes and pathways identified in the enrichment analysis.

All 26 genes were significant at padj < 0.05 and showed the same direction of expression difference in both the S1 and GEO analyses.

### Higher expression in Replicating

| Gene | Gene | Gene | Gene |
|---|---|---|---|
| ANGPTL4 | APOE | CXCL8 | ENO1 |
| ENO2 | HK2 | IL10 | IL1A |
| LDHA | LRP1 | MSR1 | NPC1 |
| NPC2 | PFKFB4 | PGAM1 | PGK1 |
| PLIN2 | PTGS2 | TREM2 | VEGFC |

### Higher expression in NonReplicating

| Gene | Gene | Gene |
|---|---|---|
| AURKA | CCNB1 | CDC20 |
| CDC25C | MKI67 | PLK1 |

This gene panel is intended to highlight selected examples for biological interpretation.

It was selected based on the enrichment results and is not an independent validation dataset or an unbiased genome-wide gene signature.

### Directory descriptions

| Directory | Description |
|---|---|
| `01_raw_data` | Source information and original dataset references |
| `02_metadata` | Sample metadata and gene annotation files |
| `03_processed_data` | Prepared count matrices and processed inputs |
| `04_scripts` | R and PowerShell scripts used in the analysis |
| `05_quality_control` | QC tables and diagnostic figures |
| `06_differential_expression` | Full and significant DESeq2 result tables |
| `07_integrated_analysis` | Cross-matrix comparisons and enrichment results |
| `08_figures` | PCA, volcano plots, heatmaps, MA plots and integrated figures |
| `09_reference_tables` | Published-result comparisons and supporting tables |

## Software and Reproducibility

The analysis environment included:

| Software | Version |
|---|---|
| R | 4.6.1 |
| Bioconductor | 3.23 |
| DESeq2 | 1.52.0 |
| clusterProfiler | 4.20.3 |
| Operating system | Windows |

PowerShell was used to organise and execute the analysis workflow, while R was used for statistical analysis and functional enrichment.

The repository includes scripts, processed inputs, quality-control outputs, differential expression tables and figures to support transparency and reproducibility.

The original dataset can be obtained from GEO using accession GSE267899. Users reproducing the workflow should also consult the original supplementary files and ensure that the required R packages and dependencies are installed.

## Limitations and Interpretation

The findings should be interpreted in the context of the original experimental design.

**Cell model:** THP-1-derived macrophage-like cells are not equivalent to primary human macrophages and may not fully reproduce responses in primary cells or in vivo.

**Sample size:** Each experimental group contains three biological replicates, which limits statistical power and the ability to assess biological variability.

**Experimental scope:** The analysis is based on one public study, one bacterial strain and one experimental time point.

**Association rather than causation:** Differences in host gene expression are associated with the experimental conditions but cannot establish whether bacterial replication directly caused the transcriptional changes. Host-cell state may also influence bacterial replication.

**Functional enrichment:** Over-representation analysis identifies functional annotations represented among selected genes. It does not directly measure pathway activity or prove a molecular mechanism.

**Gene identifier mapping:** Some genes could not be mapped to Entrez identifiers, potentially reducing pathway coverage.

**Cross-matrix comparison:** The S1 and GEO count matrices originate from the same underlying study. Their agreement represents robustness across input matrices, not independent biological replication.

**No experimental validation:** This project is an in-silico reanalysis and does not include new wet-laboratory experiments or experimental validation.

## Scope and Contribution of This Project

This repository documents an independent computational reanalysis of an existing public RNA-seq dataset.

The work focuses on:

- Re-examining host differential gene expression associated with intracellular bacterial replication-state conditions.
- Performing quality control and exploratory sample-level analysis.
- Comparing nine differential expression contrasts.
- Assessing the consistency of results across two count matrices.
- Comparing selected findings with the published supplementary results.
- Exploring biological annotations associated with differentially expressed genes.
- Organising the workflow and results for transparency and reproducibility.

The contribution of this work is the systematic reanalysis, cross-matrix comparison and cautious interpretation of the publicly available transcriptomic data.

## Data Availability and Acknowledgements

The original RNA-seq dataset is publicly available through the NCBI Gene Expression Omnibus:

**GSE267899:** https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE267899

The original study and its authors should be acknowledged when using the dataset or supplementary materials.

This repository presents an independent reanalysis and does not claim ownership of the original experimental data.

## Citation

The original study should be cited as the source of the dataset.

**Schade et al. (2024).** Full bibliographic details and DOI to be added after verification against the original publication.

---

**Project category:** Independent computational reanalysis  
**Primary method:** RNA-seq differential expression analysis  
**Statistical framework:** DESeq2  
**Primary comparison:** Replicating vs NonReplicating  
**Sensitivity analysis:** S1 vs GEO-derived count matrices  
**Research focus:** Host transcriptional responses and intracellular host–pathogen interactions
