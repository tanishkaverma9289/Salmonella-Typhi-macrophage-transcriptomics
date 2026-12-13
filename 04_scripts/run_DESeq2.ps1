# run_DESeq2.ps1  -  runs the DESeq2 analysis on Windows
#
# FIRST TIME (installs R packages, ~10-20 min):
#     .\run_DESeq2.ps1 -InstallPackages
# THEN (primary analysis, S1 input, design ~ replicate + group):
#     .\run_DESeq2.ps1
# LATER (GEO-matrix sensitivity analysis with the same script):
#     .\run_DESeq2.ps1 -CountsFile "03_Processed_Data/counts_GEO_rounded.csv" -RunTag "sens_GEO_rounded"
#
# If PowerShell blocks the script, run once in this window:
#     Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

param(
    [switch]$InstallPackages,
    [string]$ProjectRoot = "C:\Users\tanis\OneDrive\Documents\Macrophage_Transcriptomics",
    [string]$CountsFile  = "03_Processed_Data/counts_S1_integer.csv",
    [string]$RunTag      = "primary_S1"
)

# 1. Locate Rscript.exe (PATH first, then the standard install folders)
$rscript = $null
$cmd = Get-Command Rscript.exe -ErrorAction SilentlyContinue
if ($cmd) { $rscript = $cmd.Source }
if (-not $rscript) {
    foreach ($base in @("C:\Program Files\R", "C:\Program Files (x86)\R", "$env:LOCALAPPDATA\Programs\R")) {
        if (Test-Path $base) {
            $dirs = Get-ChildItem $base -Directory | Sort-Object Name -Descending
            foreach ($d in $dirs) {
                $p = Join-Path $d.FullName "bin\Rscript.exe"
                if (Test-Path $p) { $rscript = $p; break }
            }
        }
        if ($rscript) { break }
    }
}
if (-not $rscript) {
    Write-Host "Rscript.exe not found. Install R (>= 4.3) from https://cran.r-project.org/bin/windows/base/ and run this script again." -ForegroundColor Red
    exit 1
}
Write-Host "Using R: $rscript" -ForegroundColor Cyan

# 2. Check project folder and required input files
if (-not (Test-Path $ProjectRoot)) { Write-Host "Project folder not found: $ProjectRoot" -ForegroundColor Red; exit 1 }
Set-Location $ProjectRoot
$required = @(
    "02_Metadata\coldata_DESeq2.csv",
    "02_Metadata\paper_named_genes_ensembl.csv",
    "03_Processed_Data\counts_S1_integer.csv",
    "03_Processed_Data\counts_GEO_rounded.csv",
    "03_Processed_Data\gene_annotation_GEO_legacy.csv",
    "10_Tables\S3_published_results_harmonised.csv.gz",
    "04_Scripts\install_R_packages.R",
    "04_Scripts\01_DESeq2_primary_analysis.R"
)
$missing = $required | Where-Object { -not (Test-Path $_) }
if ($missing) {
    Write-Host "Missing files (copy the whole project folder I gave you into $ProjectRoot):" -ForegroundColor Red
    $missing | ForEach-Object { Write-Host "  $_" -ForegroundColor Red }
    exit 1
}

# 3. Hand settings to R
$env:PROJECT_ROOT = ($ProjectRoot -replace '\\', '/')
$env:COUNTS_FILE  = $CountsFile
$env:RUN_TAG      = $RunTag

New-Item -ItemType Directory -Force -Path "05_QC_Results\logs" | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"

# Rscript writes progress messages to stderr; do not let PowerShell treat that as a failure
$ErrorActionPreference = "Continue"

if ($InstallPackages) {
    $log = "05_QC_Results\logs\install_packages_$stamp.log"
    Write-Host "Installing R packages (log: $log) ..." -ForegroundColor Cyan
    & $rscript "04_Scripts\install_R_packages.R" 2>&1 | Tee-Object -FilePath $log
    if ($LASTEXITCODE -ne 0) { Write-Host "Package installation FAILED. Send me the log: $log" -ForegroundColor Red; exit 1 }
    Write-Host "Packages installed. Now run:  .\run_DESeq2.ps1" -ForegroundColor Green
    exit 0
}

$log = "05_QC_Results\logs\DESeq2_${RunTag}_$stamp.log"
Write-Host "Running DESeq2 analysis '$RunTag' on $CountsFile (log: $log) ..." -ForegroundColor Cyan
& $rscript "04_Scripts\01_DESeq2_primary_analysis.R" 2>&1 | Tee-Object -FilePath $log
if ($LASTEXITCODE -ne 0) {
    Write-Host "Analysis FAILED. Send me the log file: $log" -ForegroundColor Red
    exit 1
}
Write-Host ""
Write-Host "Finished. Key outputs:" -ForegroundColor Green
Write-Host "  06_Differential_Expression\$RunTag\analysis_report_$RunTag.md"
Write-Host "  06_Differential_Expression\$RunTag\DE_summary_all_contrasts.csv"
Write-Host "  09_Figures\$RunTag\   (PCA, correlation, volcano, heatmaps)"
Write-Host "Next: zip the folders 05_QC_Results, 06_Differential_Expression and 09_Figures and upload them (or at minimum the log file and analysis_report_$RunTag.md)." -ForegroundColor Yellow
