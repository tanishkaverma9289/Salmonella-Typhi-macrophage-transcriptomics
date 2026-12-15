# Salmonella Typhi–Host Transcriptomic Response

### An independent RNA-seq reanalysis exploring host transcriptional responses associated with different intracellular replication states of *Salmonella enterica* serovar Typhi in THP-1-derived macrophage-like cells.

**Research areas:** Transcriptomics | Host–Pathogen Interactions | Differential Gene Expression | Immunology | Functional Enrichment

---

## 1. Project Overview

Intracellular bacterial pathogens interact with host cells through complex processes involving immune signalling, cellular metabolism, intracellular trafficking and stress responses. The ability of a pathogen to survive and replicate within host cells is an important aspect of host–pathogen interactions.

This project presents an independent computational reanalysis of publicly available RNA-sequencing data to investigate differences in host gene expression associated with different intracellular replication states of *Salmonella enterica* serovar Typhi (*S. Typhi*).

Using RNA-seq data from THP-1-derived macrophage-like cells, the analysis examines transcriptional differences across six experimental conditions, with particular emphasis on the comparison between **Replicating and NonReplicating** intracellular bacterial conditions.

The analysis includes quality control, principal component analysis, differential gene expression, functional enrichment and a sensitivity assessment using two count matrices derived from the same study.

The objective is to identify host transcriptional patterns associated with the experimental conditions, examine their biological annotations and assess the consistency of gene-level results across different data inputs.

This is an independent reanalysis of an existing public dataset. The original researchers generated the experimental data; this project independently examines and interprets the available transcriptomic information.

## 2. Research Question and Objectives

### Central research question

**How does the host transcriptional profile differ between THP-1-derived macrophage-like cells associated with replicating and non-replicating intracellular *S. Typhi*?**

### Objectives

1. Examine sample-level variation and quality across the experimental conditions.
2. Identify differentially expressed host genes associated with intracellular bacterial replication-state conditions.
3. Investigate the main transcriptional differences between Replicating and NonReplicating conditions.
4. Explore biological processes and pathways represented among differentially expressed genes.
5. Compare differential expression results from two count matrices derived from the same study.
6. Assess the consistency of gene-level expression estimates across the two analyses.
7. Compare selected findings with the published supplementary differential expression results.

## 3. Dataset and Experimental Design

### Data source

The project uses publicly available RNA-seq data from the NCBI Gene Expression Omnibus:

**GEO accession:** [GSE267899](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE267899)

The dataset was generated in the original study by Schade et al. (2024).

### Experimental model

| Feature | Description |
|---|---|
| Host cell model | PMA-differentiated THP-1 cells |
| Cell model type | Human macrophage-like cells |
| Pathogen | *Salmonella enterica* serovar Typhi |
| Data type | RNA sequencing |
| Total samples | 18 |
| Experimental conditions | 6 |
| Biological replicates | 3 per condition |

THP-1 is a human monocytic cell line that can be differentiated into macrophage-like cells. These cells are not equivalent to primary human macrophages, and findings should be interpreted within the scope of this in-vitro model.

### Experimental groups

| Group | Description |
|---|---|
| Uninfected (Naive) | Uninfected control cells |
| Bystander | Bystander cell population |
| Replicating | Replicating intracellular bacterial condition |
| NonReplicating | Non-replicating intracellular bacterial condition |
| HostKilled | Host-killed bacterial condition |
| Mixed | Mixed bacterial replication-state condition |

Each condition contains three biological replicates.

### Count matrices and reference data

Three sources of count or differential expression information were considered:

- **S1 supplementary count matrix:** Selected as the primary input for the independent DESeq2 analysis.
- **GEO-derived count matrix:** Used as an alternative input for sensitivity analysis.
- **S3 supplementary differential expression results:** Used as a benchmark for comparison with the published results.

The S1 and GEO matrices originate from the same underlying study and therefore do not represent independent biological datasets.

## 4. Computational Workflow

The analysis was performed using R, DESeq2 and PowerShell in a Windows environment.

### 4.1 Data preparation and validation

The initial processing involved:

- Importing the S1 supplementary count matrix and GEO-derived count matrix.
- Checking gene identifiers and gene annotations.
- Examining sample correspondence between the count matrices and sample metadata.
- Checking for missing identifiers, invalid values and count inconsistencies.
- Comparing library sizes across the two matrices.
- Preparing sample metadata for differential expression analysis.

The primary S1 matrix contained 57,773 gene rows before filtering. A low-count filtering criterion was applied, retaining genes with at least 10 counts in at least three samples.

The primary analysis retained 16,813 genes after filtering, of which 15,183 were tested in the main differential expression comparison.

### 4.2 Quality control and exploratory analysis

Quality control was performed to examine sample-level variation and the characteristics of the RNA-seq data.

Analyses included:

- Principal component analysis (PCA) of all experimental samples.
- PCA of infected experimental conditions.
- Sample-to-sample correlation heatmaps.
- Sample distance heatmaps.
- Library size distributions.
- Count distributions.
- Dispersion estimates.
- Cook's distance diagnostics.

These analyses provided an overview of sample relationships, expression variability, sequencing depth and aspects of the statistical model.

### 4.3 Differential gene expression analysis

Differential expression analysis was performed using DESeq2.

The design formula was:

```r
~ replicate + group
```

The model included replicate and experimental group as explanatory variables.

The primary comparison was:

**Replicating vs NonReplicating**

Eight additional contrasts were examined to investigate differences across the other experimental conditions.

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

#### Statistical criteria

Adjusted p-values were calculated using the Benjamini–Hochberg procedure.

Two thresholds were examined:

- **Adjusted p-value < 0.05:** Primary threshold for identifying differentially expressed genes.
- **Adjusted p-value < 0.01:** More stringent threshold, also examined for comparison with the published results.

Full result tables were retained for all tested genes, including base mean, log2 fold change, standard error, test statistic, p-value and adjusted p-value.

Separate significant gene tables were generated for both thresholds.

### 4.4 Sensitivity analysis

The differential expression workflow was repeated using the GEO-derived rounded count matrix.

The purpose was to investigate whether the main gene-expression patterns were consistent across the two count matrices.

The comparison examined:

- Shared genes.
- Overlap of significant genes.
- Directional agreement of log2 fold changes.
- Correlation of gene-level log2 fold-change estimates.
- Differences in the number of statistically significant genes.

### 4.5 Comparison with published results

The original study's S3 supplementary differential expression results were harmonised and compared with the independent reanalysis.

This comparison was used to examine selected published gene-level findings and overall agreement between the published results and the current analysis.

The published results were treated as a reference benchmark, not as ground truth. Differences in statistical significance can arise from differences in count inputs, filtering, model specifications and annotation procedures.

### 4.6 Functional enrichment analysis

Exploratory over-representation analysis was performed to investigate the biological annotations represented among differentially expressed genes.

The analysis included:

- Gene Ontology Biological Process (GO BP).
- Gene Ontology Molecular Function (GO MF).
- Gene Ontology Cellular Component (GO CC).
- Kyoto Encyclopedia of Genes and Genomes (KEGG).

Gene identifier conversion was performed for enrichment analysis. Some genes could not be mapped to Entrez identifiers, which may influence pathway coverage.

Enrichment findings were interpreted as functional annotations associated with selected gene lists, not as direct measurements of pathway activity.

## 5. Results and Key Findings

### 5.1 Main differential expression result: Replicating vs NonReplicating

The primary S1 analysis identified substantial differences in host gene expression between the Replicating and NonReplicating experimental conditions.

The main comparison produced the following results:

| Metric | Result |
|---|---:|
| Genes retained after filtering | 16,813 |
| Genes tested in the main contrast | 15,183 |
| Significant genes (padj < 0.05) | 1,152 |
| Higher in Replicating | 652 |
| Higher in NonReplicating | 500 |
| Significant genes (padj < 0.01) | 487 |
| Higher in Replicating (padj < 0.01) | 275 |
| Higher in NonReplicating (padj < 0.01) | 212 |

These results indicate that the two experimental conditions were associated with different host transcriptional profiles.

The 1,152 significant genes represent genes with statistically significant differences in expression between the two conditions at the selected adjusted p-value threshold. They should not be interpreted as genes uniquely expressed in either condition.

#### Main differential expression visualisation

![Volcano plot comparing Replicating and NonReplicating conditions](08_figures/primary_s1/volcano_plots/Volcano_Replicating_vs_NonReplicating.pdf)

<img src=".08_figures/primary_s1/volcano_plots/Volcano_Replicating_vs_NonReplicating.pdf" width="100%">

*Figure 1. Volcano plot showing differential gene expression between Replicating and NonReplicating conditions using the primary S1 count matrix.*

#### MA plot

![MA plot of the primary differential expression analysis](08_figures/primary_s1/Primary_MA_plot.png)

*Figure 2. MA plot illustrating the relationship between average expression and estimated log2 fold change in the primary analysis.*

### 5.2 Sample-level variation and expression patterns

PCA was used to examine overall sample-level variation across experimental conditions and to investigate the distribution of infected samples separately.

Sample correlation and distance heatmaps were also generated to examine similarities among biological replicates and experimental groups.

![PCA of all experimental samples](08_figures/primary_s1/PCA_all_PC1_PC2.png)

*Figure 3. PCA of all experimental samples using the primary S1 analysis.*

![PCA of infected experimental samples](08_figures/primary_s1/PCA_infected_PC1_PC2.png)

*Figure 4. PCA of infected experimental conditions, excluding the uninfected control group.*

The PCA plots are exploratory visualisations of overall expression variation. They do not independently establish the biological cause of sample separation.

### 5.3 Top differentially expressed gene patterns

A heatmap of the top 50 genes was generated to visualise expression patterns across samples.

This provides a complementary view of gene-level expression differences and helps examine whether selected expression patterns are associated with the experimental conditions.

**Figure 5. Top 50 differentially expressed genes**

*Insert the PNG of `Primary_top50_heatmap_replicate_effect_removed...` here using its exact uploaded filename.*

The heatmap should be interpreted alongside the underlying differential expression statistics. It is a visual representation of selected genes rather than an independent statistical test.

### 5.4 Functional enrichment: Biological patterns associated with the two conditions

Functional enrichment analysis identified different groups of biological annotations among genes with higher expression in the Replicating and NonReplicating conditions.

#### Genes with higher expression in Replicating

Enriched annotations included:

- Carbohydrate derivative catabolism.
- Lipid localization and transport.
- Hypoxia-associated responses.
- Inflammatory and cytokine-related signalling.
- Endoplasmic reticulum protein processing.

These findings indicate that genes annotated to metabolic processes, lipid-related functions, inflammatory responses and cellular stress were represented among the genes with higher expression in the Replicating condition.

#### Genes with higher expression in NonReplicating

Enriched annotations included:

- Mitotic nuclear division.
- Chromosome segregation.
- Sister chromatid segregation.
- Cell-cycle-associated processes.

These findings indicate a greater representation of cell-cycle and chromosome-organisation annotations among genes with higher expression in the NonReplicating condition.

These enrichment patterns do not demonstrate actual macrophage proliferation or direct pathway activation.

Disease-associated KEGG labels and vascular-development annotations should also be interpreted cautiously: they reflect overlapping gene annotations and do not establish that those diseases or biological events occurred in this experimental model.

**Figure 6. Functional enrichment results**

*Insert the most informative GO Biological Process or KEGG enrichment PNG from `08_figures/integrated/` here, using its exact filename.*

### 5.5 Sensitivity analysis: S1 vs GEO-derived count matrix

The differential expression workflow was repeated using the GEO-derived rounded count matrix to assess the consistency of the primary results.

The main comparison showed:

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
| Same direction among jointly significant genes | 935/935 |
| Spearman correlation across shared genes | 0.8949 |
| Spearman correlation among jointly significant genes | 0.9933 |

Although the number of statistically significant genes differed between the two count matrices, all 935 genes significant in both analyses showed the same direction of log2 fold change.

The high correlation among jointly significant genes indicates strong agreement in their estimated expression differences.

This suggests that several gene-level expression patterns were robust to the choice of count matrix, although the number of statistically significant genes was not identical.

Importantly, this comparison represents sensitivity analysis across two count matrices derived from the same study, not independent experimental validation.

### 5.6 Selected genes of interest

A targeted panel of 26 genes was examined based on the biological processes and pathways identified during enrichment analysis.

All 26 genes were significant at adjusted p-value < 0.05 and showed the same direction of expression difference in both the primary S1 and GEO sensitivity analyses.

**Higher expression in Replicating (20 genes):**

`ANGPTL4, APOE, CXCL8, ENO1, ENO2, HK2, IL10, IL1A, LDHA, LRP1, MSR1, NPC1, NPC2, PFKFB4, PGAM1, PGK1, PLIN2, PTGS2, TREM2, VEGFC`

**Higher expression in NonReplicating (6 genes):**

`AURKA, CCNB1, CDC20, CDC25C, MKI67, PLK1`

This selected panel provides examples of genes representing the identified biological themes.

It was selected based on the enrichment results and should not be interpreted as an independently validated or unbiased genome-wide gene signature.

## 6. Overall Interpretation

The independent reanalysis identified distinct host transcriptional profiles between THP-1-derived macrophage-like cells associated with replicating and non-replicating intracellular *S. Typhi*.

The primary comparison identified 1,152 differentially expressed genes at adjusted p-value < 0.05.

The functional enrichment results highlighted differences in the representation of inflammatory, metabolic, lipid-related and cellular stress-associated annotations in the Replicating condition, while cell-cycle and chromosome-segregation annotations were more represented among genes higher in the NonReplicating condition.

The comparison between the S1 and GEO-derived count matrices showed strong directional consistency among jointly significant genes, despite differences in the total number of significant genes.

**Overall, the findings suggest that different intracellular bacterial replication-state conditions are associated with distinct host transcriptional responses in this experimental model.**

The results identify expression patterns and biological annotations for further investigation, but do not establish whether bacterial replication directly causes these host responses or determine the underlying molecular mechanisms.

## 7. Repository Structure

```text
Salmonella-Typhi-Host-Transcriptomic-Response/
│
├── 01_raw_data/
│
├── 02_metadata/
│
├── 03_processed_data/
│
├── 04_scripts/
│
├── 05_quality_control/
│   ├── primary_s1/
│   └── sensitivity_geo/
│
├── 06_differential_expression/
│   ├── primary_s1/
│   │   └── all_contrasts/
│   └── sensitivity_geo/
│       └── all_contrasts/
│
├── 07_integrated_analysis/
│
├── 08_figures/
│   ├── primary_s1/
│   ├── sensitivity_geo/
│   └── integrated/
│
├── 09_reference_tables/
│
├── README.md
├── .gitignore
└── LICENSE
```

### Directory descriptions

| Directory | Contents |
|---|---|
| `01_raw_data` | Original data source information and download details |
| `02_metadata` | Sample metadata and gene annotation files |
| `03_processed_data` | Prepared count matrices and processed inputs |
| `04_scripts` | R and PowerShell analysis scripts |
| `05_quality_control` | QC tables and diagnostic results |
| `06_differential_expression` | Full and significant DESeq2 result tables |
| `07_integrated_analysis` | Cross-matrix comparisons and enrichment results |
| `08_figures` | PCA, volcano plots, heatmaps, MA plots and integrated figures |
| `09_reference_tables` | Published-result comparisons and supporting tables |

## 8. Software and Reproducibility

The analysis was conducted using:

| Software | Version |
|---|---|
| R | 4.6.1 |
| Bioconductor | 3.23 |
| DESeq2 | 1.52.0 |
| clusterProfiler | 4.20.3 |
| Operating system | Windows |

PowerShell was used to organise and execute the analysis workflow, while R was used for statistical analysis, differential expression and functional enrichment.

The repository contains the analysis scripts, processed inputs, quality-control outputs, differential expression tables and visualisations.

Users wishing to reproduce the workflow should obtain the original data from GEO accession GSE267899 and consult the relevant supplementary files from the source publication.

## 9. Limitations

The findings should be interpreted within the scope of the original experimental design.

1. **Cell model:** The experiment uses PMA-differentiated THP-1 cells, which are macrophage-like cells and not primary human macrophages.

2. **Sample size:** Each experimental group contains three biological replicates, limiting statistical power and the assessment of biological variability.

3. **Experimental scope:** The analysis is based on one study, one bacterial strain and one experimental time point.

4. **Association rather than causation:** Differences in gene expression cannot establish whether bacterial replication directly caused the observed host transcriptional changes. Host-cell state may also influence bacterial replication.

5. **Functional enrichment:** Enrichment analysis identifies over-represented functional annotations. It does not directly measure pathway activity or establish causal mechanisms.

6. **Gene identifier mapping:** Some genes could not be mapped to Entrez identifiers, potentially affecting pathway coverage.

7. **Cross-matrix comparison:** The S1 and GEO matrices originate from the same underlying study, so their agreement is not independent biological replication.

8. **No experimental validation:** This project is an in-silico reanalysis and does not include new wet-laboratory experiments or experimental validation.

## 10. Scope and Contribution

This project is an independent computational reanalysis of an existing public RNA-seq dataset.

Its contributions include:

- Independent examination and preparation of two count matrices from the same study.
- Sample-level quality control and exploratory PCA.
- Nine DESeq2 differential expression comparisons.
- A focused investigation of the Replicating vs NonReplicating contrast.
- Sensitivity analysis and gene-level comparison across two count matrices.
- Comparison with published supplementary differential expression results.
- Exploratory GO and KEGG functional enrichment.
- Identification of a selected panel of 26 directionally consistent genes.
- Organisation of scripts, result tables and figures into a reproducible research repository.

The contribution lies in the systematic reanalysis, cross-matrix comparison and biological interpretation of publicly available transcriptomic data, rather than the generation of new experimental data.

## 11. Data Availability and Acknowledgements

The original RNA-seq dataset is publicly available through the NCBI Gene Expression Omnibus:

**GSE267899:** https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE267899

The original study and its authors should be acknowledged when using the dataset and supplementary materials.

This repository presents an independent reanalysis and does not claim ownership of the original experimental data.

## 12. Citation

The original study should be cited as the source of the RNA-seq dataset.

**Schade et al. (2024).** Full bibliographic details, article title and DOI to be added after verification against the original publication.

---

**Project type:** Independent computational reanalysis  
**Primary method:** RNA-seq differential expression analysis  
**Statistical framework:** DESeq2  
**Primary comparison:** Replicating vs NonReplicating  
**Sensitivity analysis:** S1 vs GEO-derived count matrices  
**Research focus:** Host transcriptional responses and intracellular host–pathogen interactions
