# Combined robustness comparison and functional enrichment
# Run from the Macrophage_Transcriptomics project root.
# Primary analysis: S1 integer counts. Sensitivity analysis: GEO rounded counts.
# This script does NOT rerun DESeq2 or modify existing results.

options(stringsAsFactors = FALSE, scipen = 999)

root <- getwd()
s1_file <- file.path(root, "06_Differential_Expression", "primary_S1",
                     "DE_Replicating_vs_NonReplicating_full.csv")
geo_file <- file.path(root, "06_Differential_Expression", "sens_GEO_rounded",
                      "DE_Replicating_vs_NonReplicating_full.csv")

out_dir <- file.path(root, "07_Integrated_Analysis")
fig_dir <- file.path(root, "09_Figures", "integrated")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(fig_dir, recursive = TRUE, showWarnings = FALSE)

if (!file.exists(s1_file)) stop("Cannot find S1 full results: ", s1_file)
if (!file.exists(geo_file)) stop("Cannot find GEO full results: ", geo_file)

# Install/load the packages used by this workflow.
cran_pkgs <- c("ggplot2", "dplyr", "readr", "tibble")
for (p in cran_pkgs) {
  if (!requireNamespace(p, quietly = TRUE)) {
    install.packages(p, repos = "https://cloud.r-project.org")
  }
}
if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager", repos = "https://cloud.r-project.org")
}
bioc_pkgs <- c("clusterProfiler", "org.Hs.eg.db", "AnnotationDbi")
missing_bioc <- bioc_pkgs[!vapply(bioc_pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_bioc)) {
  BiocManager::install(missing_bioc, ask = FALSE, update = FALSE)
}

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(readr)
  library(clusterProfiler)
  library(org.Hs.eg.db)
  library(AnnotationDbi)
})

message("Reading S1 and GEO full differential-expression results...")
s1 <- read_csv(s1_file, show_col_types = FALSE)
geo <- read_csv(geo_file, show_col_types = FALSE)

required <- c("gene_id", "baseMean", "log2FoldChange", "pvalue", "padj")
for (nm in required) {
  if (!nm %in% names(s1)) stop("S1 file is missing required column: ", nm)
  if (!nm %in% names(geo)) stop("GEO file is missing required column: ", nm)
}

# Standardise IDs and retain one row per gene for the join.
clean_de <- function(x, label) {
  x %>%
    mutate(
      gene_id = sub("\\.[0-9]+$", "", as.character(gene_id)),
      log2FoldChange = as.numeric(log2FoldChange),
      pvalue = as.numeric(pvalue),
      padj = as.numeric(padj),
      dataset = label
    ) %>%
    filter(!is.na(gene_id), gene_id != "") %>%
    arrange(gene_id, pvalue) %>%
    distinct(gene_id, .keep_all = TRUE)
}
s1 <- clean_de(s1, "S1")
geo <- clean_de(geo, "GEO")

# Join by Ensembl gene ID. Report correlation on all shared estimable genes.
joined <- inner_join(
  s1 %>% dplyr::select(gene_id, symbol_HGNC, baseMean, log2FoldChange, pvalue, padj),
  geo %>% dplyr::select(gene_id, baseMean, log2FoldChange, pvalue, padj),
  by = "gene_id", suffix = c("_S1", "_GEO")
) %>%
  mutate(
    sig_S1 = !is.na(padj_S1) & padj_S1 < 0.05,
    sig_GEO = !is.na(padj_GEO) & padj_GEO < 0.05,
    direction_S1 = ifelse(log2FoldChange_S1 > 0, "Higher in Replicating",
                          ifelse(log2FoldChange_S1 < 0, "Higher in NonReplicating", "Zero")),
    direction_GEO = ifelse(log2FoldChange_GEO > 0, "Higher in Replicating",
                           ifelse(log2FoldChange_GEO < 0, "Higher in NonReplicating", "Zero")),
    same_direction = direction_S1 == direction_GEO
  )

write_csv(joined, file.path(out_dir, "S1_vs_GEO_gene_level_comparison.csv"))

sig_s1 <- joined %>% filter(sig_S1)
sig_geo <- joined %>% filter(sig_GEO)
both_sig <- joined %>% filter(sig_S1, sig_GEO)

safe_cor <- function(x, y, method = "spearman") {
  ok <- is.finite(x) & is.finite(y)
  if (sum(ok) < 3) return(NA_real_)
  suppressWarnings(cor(x[ok], y[ok], method = method))
}

summary_tbl <- tibble(
  metric = c(
    "Genes in S1 file", "Genes in GEO file", "Genes shared",
    "S1 significant padj < 0.05", "GEO significant padj < 0.05",
    "Significant in both", "Significant in S1 only", "Significant in GEO only",
    "Same direction among genes significant in both",
    "Spearman log2FC correlation, all shared genes",
    "Spearman log2FC correlation, significant in both",
    "S1 significant padj < 0.01", "GEO significant padj < 0.01"
  ),
  value = c(
    nrow(s1), nrow(geo), nrow(joined),
    sum(!is.na(s1$padj) & s1$padj < 0.05),
    sum(!is.na(geo$padj) & geo$padj < 0.05),
    nrow(both_sig),
    sum(joined$sig_S1 & !joined$sig_GEO),
    sum(!joined$sig_S1 & joined$sig_GEO),
    if (nrow(both_sig)) sum(both_sig$same_direction) else 0,
    safe_cor(joined$log2FoldChange_S1, joined$log2FoldChange_GEO),
    safe_cor(both_sig$log2FoldChange_S1, both_sig$log2FoldChange_GEO),
    sum(!is.na(s1$padj) & s1$padj < 0.01),
    sum(!is.na(geo$padj) & geo$padj < 0.01)
  )
)
write_csv(summary_tbl, file.path(out_dir, "S1_vs_GEO_robustness_summary.csv"))

# Plot fold-change agreement.
p_scatter <- ggplot(joined, aes(x = log2FoldChange_S1, y = log2FoldChange_GEO)) +
  geom_point(alpha = 0.25, size = 0.7) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed") +
  labs(
    title = "Replicating vs NonReplicating: S1 and GEO fold-change agreement",
    subtitle = paste0("Shared genes: ", nrow(joined),
                      "; Spearman rho = ",
                      round(safe_cor(joined$log2FoldChange_S1,
                                     joined$log2FoldChange_GEO), 3)),
    x = "S1 log2 fold change", y = "GEO log2 fold change"
  ) +
  theme_classic()
ggsave(file.path(fig_dir, "S1_GEO_log2FC_agreement.png"),
       p_scatter, width = 7, height = 6, dpi = 300)

# Plot significant-gene counts.
count_plot_data <- tibble(
  dataset = c("S1", "GEO"),
  significant = c(
    sum(!is.na(s1$padj) & s1$padj < 0.05),
    sum(!is.na(geo$padj) & geo$padj < 0.05)
  )
)
p_counts <- ggplot(count_plot_data, aes(x = dataset, y = significant)) +
  geom_col() +
  labs(title = "Significant genes in the primary contrast",
       subtitle = "Adjusted p-value < 0.05",
       x = NULL, y = "Number of significant genes") +
  theme_classic()
ggsave(file.path(fig_dir, "S1_GEO_significant_gene_counts.png"),
       p_counts, width = 6, height = 5, dpi = 300)

# Enrichment uses S1 as the prespecified primary analysis.
# Use genes with a finite raw p-value as the tested-gene universe.
message("Preparing Ensembl-to-Entrez mapping for S1 enrichment...")
strip_ens_version <- function(x) sub("\\.[0-9]+$", "", as.character(x))
s1$gene_id_clean <- strip_ens_version(s1$gene_id)
universe_ens <- unique(s1$gene_id_clean[!is.na(s1$pvalue) & is.finite(s1$pvalue)])
sig_ens <- unique(s1$gene_id_clean[!is.na(s1$padj) & s1$padj < 0.05])
up_ens <- unique(s1$gene_id_clean[!is.na(s1$padj) & s1$padj < 0.05 &
                                  s1$log2FoldChange > 0])
down_ens <- unique(s1$gene_id_clean[!is.na(s1$padj) & s1$padj < 0.05 &
                                    s1$log2FoldChange < 0])

map_ids <- function(ids) {
  ids <- ids[!is.na(ids) & grepl("^ENSG", ids)]
  if (!length(ids)) return(tibble(ENSEMBL = character(), ENTREZID = character()))
  suppressMessages(bitr(unique(ids), fromType = "ENSEMBL",
                        toType = "ENTREZID", OrgDb = org.Hs.eg.db)) %>%
                     as_tibble() %>% distinct(ENSEMBL, .keep_all = TRUE)
}
univ_map <- map_ids(universe_ens)
sig_map <- map_ids(sig_ens)
up_map <- map_ids(up_ens)
down_map <- map_ids(down_ens)

write_csv(univ_map, file.path(out_dir, "S1_enrichment_universe_Ensembl_Entrez_mapping.csv"))
write_csv(sig_map, file.path(out_dir, "S1_significant_gene_Ensembl_Entrez_mapping.csv"))

run_enrichment <- function(gene_map, label) {
  ids <- unique(gene_map$ENTREZID)
  universe_ids <- unique(univ_map$ENTREZID)
  if (length(ids) < 5 || length(universe_ids) < 20) {
    message("Skipping ", label, ": too few mapped genes.")
    return(invisible(NULL))
  }

  for (ont in c("BP", "MF", "CC")) {
    message("GO ", ont, ": ", label)
    obj <- tryCatch(
      enrichGO(gene = ids, universe = universe_ids, OrgDb = org.Hs.eg.db,
               keyType = "ENTREZID", ont = ont, pAdjustMethod = "BH",
               pvalueCutoff = 0.05, qvalueCutoff = 0.20,
               readable = TRUE),
      error = function(e) {
        message("GO ", ont, " failed for ", label, ": ", conditionMessage(e))
        NULL
      }
    )
    if (!is.null(obj)) {
      write_csv(as.data.frame(obj),
                file.path(out_dir, paste0("GO_", ont, "_", label, ".csv")))
    }
  }

  message("KEGG: ", label)
  kegg <- tryCatch(
    enrichKEGG(gene = ids, universe = universe_ids, organism = "hsa",
               pAdjustMethod = "BH", pvalueCutoff = 0.05,
               qvalueCutoff = 0.20),
    error = function(e) {
      message("KEGG failed for ", label, ": ", conditionMessage(e))
      NULL
    }
  )
  if (!is.null(kegg)) {
    write_csv(as.data.frame(kegg),
              file.path(out_dir, paste0("KEGG_", label, ".csv")))
  }
}

run_enrichment(sig_map, "all_significant")
run_enrichment(up_map, "higher_in_replicating")
run_enrichment(down_map, "higher_in_nonreplicating")

# Save a concise run record.
writeLines(c(
  "Integrated analysis completed.",
  paste("S1 input:", s1_file),
  paste("GEO input:", geo_file),
  paste("Shared genes:", nrow(joined)),
  paste("S1 significant (padj < 0.05):",
        sum(!is.na(s1$padj) & s1$padj < 0.05)),
  paste("GEO significant (padj < 0.05):",
        sum(!is.na(geo$padj) & geo$padj < 0.05)),
  "Enrichment primary input: S1; universe: genes with finite raw p-values.",
  "Interpret enrichment as exploratory statistical over-representation, not causal evidence."
), file.path(out_dir, "integrated_analysis_run_notes.txt"))

message("DONE. Outputs saved in: ", out_dir)
message("Figures saved in: ", fig_dir)


