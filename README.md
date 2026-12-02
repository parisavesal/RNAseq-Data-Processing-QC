# RNA-seq Data Processing & Quality Control

A transcriptomics coursework workflow for mouse mammary-cell RNA-seq count data (GSE60450), focused on sample metadata integrity, expression filtering and exploratory quality control.

## Workflow

1. Load gene-level counts and original/corrected sample metadata.
2. Harmonize sample identifiers and validate metadata alignment.
3. Construct an edgeR DGEList and inspect library sizes.
4. Filter genes with CPM greater than 0.5 in at least three samples.
5. Examine log-CPM distributions and MDS plots under original and corrected annotations.
6. Export filtered counts and aligned metadata for follow-up analysis.

## Run locally

Requires R, BiocManager, edgeR, limma and ggplot2. Place the authorized input files in `data/`:

- `GSE60450_Lactation-GenewiseCounts.txt`
- `SampleInfo.txt`
- `SampleInfo_Corrected.txt`

```bash
Rscript analysis.R
```

The script installs missing dependencies and writes outputs to `Week4_R_outputs/`.

## Synthetic smoke test

Without the course inputs, run `Rscript tests/generate_fixture.R` from a disposable checkout with no existing data files, then `Rscript analysis.R`. The fixture contains 600 simulated genes, 12 samples, 50 zero-count genes and two deliberately swapped cell-type labels. It is not GEO data and its outputs do not establish biological conclusions. CI is configured to exercise this fixture and verify filtering, metadata alignment and library sizes. Full execution on the original course data remains unverified.

## Expected outputs

Metadata comparison tables, library-size diagnostics, filtering summaries, log-CPM plots, MDS plots, and serialized R objects (`y_filtered.rds` and `sampleinfo_corrected.rds`).

## Data source and limitations

GEO accession: [GSE60450](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE60450). Course-specific metadata must be obtained through an authorized source. This workflow performs QC, not differential expression testing. MDS patterns alone do not prove sample mislabeling. The original course data have not been independently rerun; verify outputs before reporting biological findings. Package versions are recorded in `session_info.txt`.

## Skills demonstrated

R · Bioconductor · edgeR · limma · RNA-seq preprocessing · metadata validation · expression filtering · exploratory visualization

Coursework: Computational Biomedicine, University of Göttingen. Verify course and data-sharing permissions.
