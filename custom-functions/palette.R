## palette.R
## Colour scheme and ggplot2 theme shared by all figures.
##
## Design
##   hue       = polymer     (PE = blue, PHA = amber/rust)
##   lightness = dose        (light 0.1 % -> dark 10 %)
##   neutral   = references  (substrate control, cellulose, inoculum)
##
## Dose is encoded as lightness rather than as separate hues, so the order of the
## doses stays readable under colour-vision deficiency and in greyscale. Blue
## against amber is a standard dichromat-safe pairing. The palettes were checked
## with colorspace::deutan, protan, tritan and desaturate; the checks are noted
## next to each set below.
##
## Reference series also carry a linetype in line figures and an outline in bar
## figures, so they do not depend on colour alone.

pal_dose <- c(
  # PE, sequential blue
  "PE_0.1"  = "#9ECAE1", "PE_1.0"  = "#3182BD", "PE_10"  = "#08306B",
  # PHA, sequential amber to rust
  "PHA_0.1" = "#FDCC8A", "PHA_1.0" = "#E0701A", "PHA_10" = "#8C2D04"
)

pal_ref <- c(
  "PS/TWAS"   = "#111111",   # unamended substrate control
  "Cellulose" = "#969696",   # positive control
  "Inoculum"  = "#D9D9D9"    # inoculum blank
)

pal_project <- c(pal_dose, pal_ref)

## Keyed by the treatment codes of the BMP tables
pal_treatment <- c(
  "PS/TWAS_PE0.1"  = unname(pal_dose["PE_0.1"]),
  "PS/TWAS_PE1.0"  = unname(pal_dose["PE_1.0"]),
  "PS/TWAS_PE10"   = unname(pal_dose["PE_10"]),
  "PS/TWAS_PHA0.1" = unname(pal_dose["PHA_0.1"]),
  "PS/TWAS_PHA1.0" = unname(pal_dose["PHA_1.0"]),
  "PS/TWAS_PHA10"  = unname(pal_dose["PHA_10"]),
  "PS/TWAS"        = unname(pal_ref["PS/TWAS"]),
  "Cellulose"      = unname(pal_ref["Cellulose"]),
  "Inoculum"       = unname(pal_ref["Inoculum"])
)

## Dose colours for one polymer, for panels already split by polymer
pal_for_run <- function(run) {
  setNames(unname(pal_dose[paste0(run, "_", c("0.1", "1.0", "10"))]),
           c("0.1", "1.0", "10"))
}

## Display labels for the treatment codes
lab_treatment <- c(
  "PS/TWAS_PE0.1"  = "PE 0.1 %",  "PS/TWAS_PE1.0"  = "PE 1.0 %",  "PS/TWAS_PE10"  = "PE 10 %",
  "PS/TWAS_PHA0.1" = "PHA 0.1 %", "PS/TWAS_PHA1.0" = "PHA 1.0 %", "PS/TWAS_PHA10" = "PHA 10 %",
  "PS/TWAS"        = "PS/TWAS (control)",
  "Cellulose"      = "Cellulose",
  "Inoculum"       = "Inoculum (blank)"
)

## ---- sequencing, full-scale and polymer-analysis figures ----------------------
## Hue carries identity, lightness carries order, and neutrals carry references
## and technical covariates. The full-scale digesters have their own hue (plum).

pal_polymer    <- c("PE" = "#08306B", "PHA" = "#E0701A")
## Sample types in the Py-GC-MS data: BMP black, full-scale plum (digestate dark,
## dewatered cake light), feed grey
pal_matrix     <- c("Full-scale digestate" = "#7B4173", "Dewatered cake" = "#C39BBC",
                    "Feed (PS, TWAS, PS/TWAS)" = "#8C8C8C", "BMP digestate" = "#111111")
## The seven fossil polymers measured by Py-GC-MS. PE, the polymer dosed in the
## BMP assay, keeps its polymer colour; the other six are a stepped grey ramp.
pal_fossil     <- c("PE" = "#08306B", "PP" = "#525252", "PS" = "#737373",
                    "PVC" = "#969696", "PET" = "#B3B3B3", "PMMA" = "#CCCCCC",
                    "PC" = "#E3E3E3")
pal_experiment <- c("PE" = "#08306B", "PHA" = "#E0701A", "Full-scale" = "#7B4173")
pal_type       <- c("BMP" = "#111111", "Digester" = "#7B4173", "Feed" = "#B3B3B3")
pal_RT         <- c("On" = "#7B4173", "Off" = "#C39BBC")

## Digesters are nominal units; this set (Okabe-Ito) is chosen for dichromacy
## only and assumes colour output.
pal_digester <- c("D1" = "#0072B2", "D2" = "#56B4E9", "D3" = "#E69F00", "D4" = "#D55E00",
                  "D5" = "#009E73", "D6" = "#CC79A7", "D7" = "#56341E", "D8" = "#1A1A1A")

## Sequencing plate is a technical covariate and stays neutral
pal_plate <- c("P1_2026" = "#767676", "P2_2026" = "#C6C6C6")

pal_treatment_group <- c(
  "Inoculum"             = "#D9D9D9",
  "Inoculum+Cellulose"   = "#969696",
  "Inoculum+PS/TWAS"     = "#111111",
  "Inoculum+PS/TWAS+PE"  = "#3182BD",
  "Inoculum+PS/TWAS+PHA" = "#E0701A",
  "Full-scale"           = "#7B4173"
)

## Accents for single-series plots and annotation
col_accent <- "#3182BD"
col_alert  <- "#8C2D04"   # annotation only; never used for a data class

## Sequential fill for abundance heatmaps: one hue, monotonic in lightness
scale_fill_abundance <- function(...) {
  ggplot2::scale_fill_gradientn(
    colours = c("#F7F7F7", "#D9E5EF", "#9ECAE1", "#3182BD", "#08306B"), ...)
}

## Checks. Minimum pairwise CIE Lab distance under deuteranopia, protanopia and
## tritanopia: polymer 92-112, experiment 18-45, sample type 16-27, RT 32-34,
## treatment group 24, digester 17-23 (15 is a common legibility threshold). The
## dose ramps, polymer, RT and plate sets also remain distinct in greyscale; the
## treatment-group and digester sets do not.

## Solids fractions are measurements, not treatments, and stay neutral
pal_fraction <- c("TS" = "#595959", "VS" = "#B8B8B8")

## Linetypes for reference series in line figures
lty_ref <- c("PS/TWAS" = "solid", "Cellulose" = "22", "Inoculum" = "42")

## Neutrals for annotation and non-data ink
col_grid   <- "#E6E6E6"
col_axis   <- "#4D4D4D"
col_muted  <- "#767676"
col_flag   <- "#767676"   # censored or not-resolvable annotation

## Shared theme -----------------------------------------------------------------
theme_project <- function(base_size = 10) {
  ggplot2::theme_bw(base_size = base_size) +
    ggplot2::theme(
      panel.border       = ggplot2::element_rect(colour = "#B3B3B3", linewidth = 0.4),
      panel.grid.major   = ggplot2::element_line(colour = col_grid, linewidth = 0.3),
      panel.grid.minor   = ggplot2::element_blank(),
      axis.text          = ggplot2::element_text(colour = col_axis),
      axis.title         = ggplot2::element_text(colour = "#1A1A1A"),
      strip.background   = ggplot2::element_rect(fill = "#F2F2F2", colour = "#B3B3B3"),
      strip.text         = ggplot2::element_text(face = "bold", colour = "#1A1A1A"),
      plot.title         = ggplot2::element_text(face = "bold", size = base_size + 1),
      plot.subtitle      = ggplot2::element_text(size = base_size - 1, colour = col_muted),
      plot.caption       = ggplot2::element_text(hjust = 0, size = base_size - 2.5,
                                                 colour = col_muted),
      legend.key         = ggplot2::element_blank()
    )
}

## ---- phyla, for the phylogenetic figures --------------------------------------
## 38 phyla are present. The most tip-rich carry a hue (Okabe-Ito extended with
## dark tones and Paul Tol hues for the archaeal phyla); all others share one
## grey, labelled "other phyla". This set assumes colour output.

pal_phylum <- c(
  "Firmicutes"        = "#009E73",
  "Proteobacteria"    = "#332288",
  "Bacteroidota"      = "#E69F00",
  "Actinobacteriota"  = "#56B4E9",
  "Chloroflexi"       = "#0072B2",
  "Planctomycetota"   = "#CC79A7",
  "Desulfobacterota"  = "#88CCEE",
  "Patescibacteria"   = "#882255",
  "Spirochaetota"     = "#D55E00",
  "Verrucomicrobiota" = "#44AA99",
  "Synergistota"      = "#661100",
  "Halobacterota"     = "#999933",
  Euryarchaeota      = "#DDCC77",
  Thermoplasmatota   = "#AA4499",
  Caldatribacteriota = "#CC6677",
  "other phyla"       = "#BFBFBF"
)

## Two fixed states for factor figures, kept out of the hue space
pal_support <- c("strong" = "#111111", "weak" = "#BFBFBF",
                 "terminal branch" = "#767676", "not in bootstrap tree" = "#767676")

## Direction of a balance: enriched vs depleted in group 1
pal_direction <- c("enriched" = "#08306B", "depleted" = "#8C2D04")
