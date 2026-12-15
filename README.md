# Salmonella Typhi–Host Transcriptomic Response

**An independent RNA-seq reanalysis exploring host transcriptional responses associated with different intracellular replication states of *Salmonella enterica* serovar Typhi in THP-1-derived macrophage-like cells.**

## Overview

Intracellular bacterial survival and replication are important aspects of host–pathogen interactions. However, the transcriptional response of host cells may differ depending on the intracellular state of the pathogen.

This project presents an independent reanalysis of publicly available RNA-seq data to investigate differences in host gene expression associated with different intracellular replication states of *Salmonella Typhi* in THP-1-derived macrophage-like cells.

The analysis focuses on differential gene expression, immune and inflammatory responses, cellular metabolism, stress-associated processes, and pathway-level patterns.

The project also evaluates the consistency of differential expression results across two count matrices derived from the same study.

## Research Question

**How does the host transcriptional profile differ between THP-1-derived macrophage-like cells associated with replicating and non-replicating intracellular *Salmonella Typhi*?**

The central objective is to identify host genes and biological processes associated with these different intracellular bacterial states.

## Dataset

This project uses publicly available RNA-seq data from:

- **GEO accession:** [GSE267899](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE267899)
- **Host cell model:** PMA-differentiated THP-1 cells (macrophage-like cells).
- **Pathogen:** *Salmonella enterica* serovar Typhi.
- **Total samples:** 18.
- **Experimental groups:** Six groups, with three biological replicates per group.

The six groups are:

| Group | Description |
|---|---|
| Uninfected (Naive) | Uninfected control cells |
| Bystander | Bystander cell population |
| Replicating | Cells associated with replicating intracellular bacteria |
| NonReplicating | Cells associated with non-replicating intracellular bacteria |
| HostKilled | Host-killed bacterial condition |
| Mixed | Mixed bacterial replication-state condition |

The primary analysis uses the integer count matrix provided in the study's S1 supplementary data. The GEO-derived count matrix is used for sensitivity analysis.

The published differential expression results supplied in the study's S3 supplementary data are used as a comparison benchmark.

## Analysis Workflow

The analysis was performed using R and DESeq2, with PowerShell used to organise and execute the analysis workflow on Windows.

### 1. Data preparation

- Imported and inspected the S1 supplementary count matrix.
- Examined the GEO-derived count matrix independently.
- Checked gene identifiers, sample correspondence, count values, and library sizes.
- Prepared sample metadata and experimental group information.
- Applied a low-count filtering criterion, retaining genes with at least 10 counts in at least three samples.

### 2. Quality control

Quality assessment included:

- Principal component analysis (PCA).
- Sample-to-sample correlation analysis.
- Sample distance heatmaps.
- Library size distributions.
- Count distributions.
- Dispersion estimates.
- Cook's distance diagnostics.

### 3. Differential gene expression analysis

Differential expression analysis was performed using DESeq2.

The design formula was:

`~ replicate + group`

This model accounts for the replicate structure while estimating differences between experimental groups.

Nine pairwise contrasts were examined:

1. Replicating vs NonReplicating
2. Replicating vs Uninfected
3. NonReplicating vs Uninfected
4. Bystander vs Uninfected
5. HostKilled vs Uninfected
6. Mixed vs Uninfected
7. Replicating vs Bystander
8. Replicating vs HostKilled
9. Replicating vs Mixed

The primary significance threshold was adjusted p-value (Benjamini–Hochberg) < 0.05. A stricter threshold of adjusted p-value < 0.01 was also examined for comparison with the published results.

### 4. Sensitivity analysis

To assess the robustness of the findings, the differential expression workflow was repeated using the GEO-derived rounded count matrix.

The results from the S1 and GEO matrices were compared at the gene level, including:

- Differential expression significance.
- Direction of log2 fold change.
- Correlation of log2 fold-change estimates.
- Overlap of significant genes.

### 5. Functional enrichment analysis

Exploratory over-representation analysis was conducted to investigate biological processes and pathways associated with differentially expressed genes.

The analysis included:

- Gene Ontology Biological Process (GO BP).
- Gene Ontology Molecular Function (GO MF).
- Gene Ontology Cellular Component (GO CC).
- KEGG pathway enrichment.

Enrichment findings are interpreted as functional annotations associated with the selected gene lists, rather than direct evidence of pathway activation or causal mechanisms.

## Key Findings

### 1. Differential expression: Replicating vs NonReplicating

Using the primary S1 count matrix:

- **1,152 genes** were differentially expressed at adjusted p-value < 0.05.
- **652 genes** had higher expression in the Replicating group.
- **500 genes** had higher expression in the NonReplicating group.
- At the stricter adjusted p-value < 0.01 threshold, **487 genes** were significant.

These findings indicate differences in host gene expression associated with the two intracellular replication-state conditions.

### 2. Functional enrichment patterns

Genes with higher expression in the Replicating group were associated with annotations involving:

- Carbohydrate derivative catabolism and cellular metabolism.
- Lipid localization and transport.
- Hypoxia-associated responses.
- Inflammatory and cytokine-related signalling.
- Endoplasmic reticulum protein processing.

Enriched terms among genes with higher expression in the NonReplicating group included:

- Mitotic nuclear division.
- Chromosome segregation.
- Sister chromatid segregation.
- Cell-cycle-associated processes.

These patterns suggest differences in the biological processes represented by the two gene sets. They do not establish that the corresponding pathways were directly activated or that macrophage proliferation occurred.

### 3. Cross-matrix robustness

Comparison of the primary S1 analysis with the GEO-derived sensitivity analysis showed:

| Metric | Result |
|---|---:|
| Genes in primary S1 analysis | 16,813 |
| Genes in GEO analysis | 16,678 |
| Shared genes | 16,627 |
| S1 significant genes (padj < 0.05) | 1,152 |
| GEO significant genes (padj < 0.05) | 1,346 |
| Significant in both matrices | 935 |
| Same direction among jointly significant genes | 935/935 |
| Spearman correlation of log2FC across shared genes | 0.895 |
| Spearman correlation among jointly significant genes | 0.993 |

Although the number of significant genes differed between the two matrices, all 935 genes significant in both analyses showed the same direction of differential expression.

This provides evidence of directional consistency across the two count matrices, while also demonstrating that the choice of input matrix can influence differential expression significance.

## Repository Structure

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
│
├── 06_differential_expression/
│   ├── primary_s1/
│   └── sensitivity_geo/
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

### Folder descriptions

| Folder | Contents |
|---|---|
| `01_raw_data` | Original data source information and download details |
| `02_metadata` | Sample metadata and gene annotation tables |
| `03_processed_data` | Prepared count matrices and processed inputs |
| `04_scripts` | PowerShell and R analysis scripts |
| `05_quality_control` | Quality-control outputs and diagnostic results |
| `06_differential_expression` | Primary S1 and GEO sensitivity DESeq2 results |
| `07_integrated_analysis` | Cross-matrix comparisons and functional enrichment results |
| `08_figures` | PCA, heatmaps, volcano plots, MA plots and other visualisations |
| `09_reference_tables` | Published-result comparison and supporting reference tables |

## Reproducibility

The analysis was conducted using:

- R 4.6.1
- Bioconductor 3.23
- DESeq2 1.52.0
- clusterProfiler 4.20.3
- Windows PowerShell

The repository contains the analysis scripts, processed inputs, differential expression outputs, quality-control results, and visualisations.

The primary S1 analysis and GEO sensitivity analysis are stored separately to maintain a clear distinction between the main analysis and the robustness assessment.

Users attempting to reproduce the workflow should obtain the original data from GEO and consult the relevant supplementary files from the source publication.

## Limitations

Several limitations should be considered when interpreting these results:

1. **Cell model:** The experiment uses PMA-differentiated THP-1 cells, which are macrophage-like cells and not primary human macrophages.

2. **Sample size:** Each experimental group contains three biological replicates, limiting statistical power for some comparisons.

3. **Experimental scope:** The analysis is based on one study, one bacterial strain, and one experimental time point.

4. **Association rather than causation:** Differences in gene expression cannot establish whether bacterial replication state directly causes the observed host transcriptional changes.

5. **Functional enrichment:** Enrichment results are exploratory and depend on the gene lists, annotation databases, and statistical background used.

6. **Gene identifier mapping:** Some genes could not be mapped to Entrez identifiers during functional enrichment, which may affect pathway coverage.

7. **No experimental validation:** This project is a computational reanalysis and does not include new wet-laboratory validation.

## Scope and Contribution

This project is an independent computational reanalysis of an existing public RNA-seq dataset.

Its contribution lies in:

- Re-examining host differential gene expression across intracellular bacterial replication-state conditions.
- Comparing results from two independently sourced count matrices.
- Assessing the consistency of gene-level differential expression estimates.
- Exploring functional annotations associated with the observed expression patterns.
- Providing an organised and reproducible analysis workflow with accessible outputs.

The findings should be interpreted within the scope of the original experimental design and should not be considered evidence of a newly established molecular mechanism.

## Data Source and Acknowledgement

The original RNA-seq data were generated by the authors of the source study and are publicly available through the NCBI Gene Expression Omnibus:

**GEO: [GSE267899](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE267899)**

The original study should be cited when using the dataset or its supplementary materials. This repository provides an independent reanalysis and does not claim ownership of the original experimental data.

---

**Project type:** Independent RNA-seq reanalysis  
**Research area:** Transcriptomics, immunology and host–pathogen interactions  
**Organism:** *Salmonella enterica* serovar Typhi  
**Host cell model:** THP-1-derived macrophage-like cells  
**Primary analysis:** S1 supplementary count matrix  
**Sensitivity analysis:** GEO-derived count matrix  
