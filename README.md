# Microplastics in anaerobic digestion: data and code for the figures

This repository holds the processed data and the R Markdown notebooks that draw
the main and supplementary figures of:

> *Citation to be added on publication.*

The study combines a biochemical methane potential (BMP) assay of sewage sludge
dosed with polyethylene (PE) or polyhydroxyalkanoate (PHA), 16S rRNA gene
amplicon sequencing of the reactors and of eight full-scale digesters, and
polymer measurements by pyrolysis gas chromatography–mass spectrometry
(Py-GC-MS), Fourier-transform infrared spectroscopy (FTIR) and scanning electron
microscopy (SEM).

The notebooks start from processed data: OTU counts, assay tables and fitted
model outputs. They do not repeat read processing, tree inference or the fitting
of the phylofactor, ANCOM-BC2 and power-simulation models; they reproduce the
figures and the statistical tests drawn on them. Raw sequence reads are
available from *[archive and accession to be added]*.

## Contents

| Notebook | Figures |
|---|---|
| `Figures1-3_6.Rmd` | Figure 1 (methane response and polymer recovered), Figure 2 (process and community response), Figure 3 (community structure of the BMP reactors), Figure 6 (full-scale digesters with and without recuperative thickening) |
| `Figures4-5.Rmd` | Figure 4 (PE: syntrophic lineages), Figure 5 (PHA below the overload dose) |
| `SupplementaryFigures.Rmd` | Supplementary Figs 1, 2 and 4–10. Supplementary Fig. 3 is a hand-drawn schematic of the analysis pipeline and is not produced by code. |

```
.
├── Figures1-3_6.Rmd
├── Figures4-5.Rmd
├── SupplementaryFigures.Rmd
├── custom-functions/
│   ├── load_data.R      # reads data/ and rebuilds the R objects (phyloseq, ampvis2, lists)
│   ├── palette.R        # colour scheme and ggplot2 theme
│   └── tree_helpers.R   # two helpers for the phylogenetic panels of Figures 4 and 5
├── data/                # processed data, all as CSV (see data/README.md)
└── Figures/             # created on knitting; PNG and PDF of each figure
```

## Running the notebooks

1. Clone or download the repository and set the repository folder as the
   working directory (in RStudio, open the folder as a project).
2. Install the packages listed below.
3. Knit each notebook, for example:

```r
rmarkdown::render("Figures1-3_6.Rmd")
rmarkdown::render("Figures4-5.Rmd")
rmarkdown::render("SupplementaryFigures.Rmd")
```

Each notebook writes its figures to `Figures/` and an HTML report with the code,
the printed test results and the figures next to the notebook. All paths are
relative to the repository folder. When running chunks one at a time, run the
`setup` chunk first: it sources `custom-functions/`, which defines the data
loaders (`load_bmp()`, `load_phyloseq()`, `load_ampvis()`, `load_fullscale()`)
used by the later chunks.

Random steps (permutation tests, label placement, point jitter) are seeded, and
the order of stacked legends is set explicitly, so repeated runs give the same
figures. In Figure 4B and Supplementary Figs 4C and 6, the label placement or
point jitter was not seeded when the published versions were drawn, so labels
and points can sit slightly differently from the published figures; the data
shown are the same.

### Software

The figures were drawn with R 4.6.1 and the package versions below; other
recent versions are expected to work but may shift label positions slightly.

| Source | Packages (version used) |
|---|---|
| CRAN | rmarkdown 2.32, knitr 1.52, tidyverse 2.0.0 (ggplot2 4.0.3, dplyr 1.2.1, readr 2.2.0), patchwork 1.3.2, emmeans 2.0.4, vegan 2.7.6, ape 5.8.1, ggnewscale 0.5.2, ggrepel 0.9.8, cowplot 1.2.0, magick 2.9.1, zCompositions 1.6.2, zoo 1.9.1, broom 1.0.13, png 0.1.9, scales 1.4.0 |
| Bioconductor | phyloseq 1.56.0, ggtree 4.2.0, ggtreeExtra 1.22.1 |
| GitHub | ampvis2 2.8.11 (KasperSkytte/ampvis2) |

```r
install.packages(c("rmarkdown", "knitr", "tidyverse", "patchwork", "emmeans",
                   "vegan", "ape", "ggnewscale", "ggrepel", "cowplot", "magick",
                   "zCompositions", "zoo", "broom", "png", "scales",
                   "BiocManager", "remotes"))
BiocManager::install(c("phyloseq", "ggtree", "ggtreeExtra"))
remotes::install_github("KasperSkytte/ampvis2")
```

PDF output uses the Cairo graphics device (`cairo_pdf`), which is included in
standard R builds for Windows, macOS and Linux.

## Data

All data are plain CSV files (plus two SEM images and the tree in Newick
format). `data/README.md` describes each file. `data/schema.csv` records the
type of every column, including the order of factor levels, so that
`custom-functions/load_data.R` rebuilds exactly the objects used for the
figures.

Numbers are stored with up to 17 significant digits. On some platforms R's
number parser can return the neighbouring floating-point value for a small
share of these, a difference in about the 16th significant digit; this has no
visible effect on the figures.

## Licence

Code is released under the MIT licence (`LICENSE`). Data in `data/` are released
under the Creative Commons Attribution 4.0 International licence (CC BY 4.0).
Please cite the article when using either.
