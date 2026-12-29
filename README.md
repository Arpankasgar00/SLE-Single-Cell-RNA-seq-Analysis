# Exploratory Single-Cell RNA-seq Analysis of Systemic Lupus Erythematosus (SLE)

## Overview

This project explores immune-cell populations in peripheral blood samples from healthy controls and individuals with systemic lupus erythematosus (SLE) using single-cell RNA sequencing and Seurat.

## Dataset

- Source: GEO accession GSE163121
- Samples analysed: 5 donors
- Healthy controls: 2
- SLE: 3
- Cells analysed: 4,989
- Approximately 1,000 cells retained per donor for the combined analysis.

## Analysis

- Single-cell data loading and sample-wise processing
- Quality control and cell selection
- Normalisation and dimensionality reduction
- PCA and UMAP
- Graph-based clustering at resolution 0.4
- Cluster marker identification
- Preliminary cell-type annotation
- Comparison of cluster composition across donors

## Preliminary Cluster Annotations

| Cluster | Annotation |
|---|---|
| 0 | Naive B cells |
| 1 | Activated / IFN-responsive B cells |
| 2 | Memory B cells |
| 3 | IFN-responsive B cells |
| 4 | Activated B cells |
| 5 | T cells |
| 6 | ITGAX-positive B-cell population |
| 7 | Myeloid / monocyte-like cells |
| 8 | NK / cytotoxic lymphocytes |
| 9 | Antibody-secreting / plasma cells |

These identities are preliminary and based on marker-gene expression.

## Important Observation

Several clusters show strong donor-specific representation. Some clusters are dominated by individual SLE donors, while others are mainly represented by healthy controls. This indicates potential donor effects and confounding between donor identity and disease status.

## Limitations

- Only five donors were included.
- Donor-level replication is limited.
- Cell subsampling may affect the representation of rare populations.
- Cluster annotations are preliminary.
- Cell-level differences should not be interpreted as independent donor-level disease effects.
- Findings are exploratory and require validation in larger cohorts.

## Repository Structure

- `data/raw/`: Original sample data and extracted matrices.
- `data/processed/`: Processed Seurat objects and marker results.
- `results/`: Cluster annotations, software information and figures.
- `scripts/`: Script for regenerating final outputs from the saved annotated Seurat object.

## Reproducibility

The script `scripts/finalize_outputs.R` regenerates the final annotation table, donor-composition figure and software-session record from the saved annotated Seurat object. It does not reproduce the complete raw-data processing workflow.

## Software

- R 4.6.2
- Seurat 6.0.1
- dplyr
- ggplot2

## Data Source

GEO: https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE163121
![Cluster composition by donor](results/figures/cluster_composition_by_donor.png)
