# Data

All files are comma-separated text with a header row, except where noted. Missing
values are written `NA`, except in `polymer_pyGCMS.csv` and
`ancombc2_genus_dose_regression.csv`, where they are empty fields.
`custom-functions/load_data.R` reads the files listed in `schema.csv` and
restores each column's type and factor-level order from it.

## Identifiers

- **Sequencing libraries** (`SampleID`) keep the identifiers under which the
  reads were sequenced. Full-scale libraries are named
  `<week>-<sludge source>_<number>`, for example `9-E1_028` (calendar week 9,
  digester D1). BMP reactor libraries are named `BMP_PP01_154` (PE campaign) and
  `BMP_PHA01_169` (PHA campaign).
- **Digesters** are `D1`–`D8`. In the sample tables, `sludge_source` gives the
  sludge source of each library as `S<n>` (sludge from digester D*n*) or `Feed`.
  The `E<n>` inside the full-scale library names is the code for the same
  sludge source used at sequencing (`E1` = `S1` = digester D1); it is kept so
  that the names match the deposited reads.
- **BMP reactors** are identified by `run` (`PE` or `PHA` campaign) and
  `channel` (1–15).
- **Treatments** in the BMP tables: `Inoculum` (inoculum blank), `PS/TWAS`
  (inoculum plus primary sludge / thickened waste activated sludge, the
  unamended control), `Cellulose` (positive control), and `PS/TWAS_PE0.1` …
  `PS/TWAS_PHA10` (control substrate plus PE or PHA at 0.1, 1.0 or 10 % of the
  wet substrate mass).

## Sequencing data

| File | Content |
|---|---|
| `otu_counts.csv` | Read counts of 1,370 reference-based OTUs (rows) in 45 libraries (columns): 30 BMP reactors, 14 full-scale digester samples and 1 feed sample. |
| `otu_taxonomy.csv` | Taxonomy of each OTU, Kingdom to Species (MiDAS reference names; `midas_*` are placeholder names of unnamed taxa). |
| `sample_metadata.csv` | One row per library: plate, sampling date and week, experiment, sample type, treatment, polymer and dose, digester, recuperative thickening (RT) state, sludge source, solids, gas yield and DNA yield. |
| `otu_tree_edges.csv` | Maximum-likelihood tree of the 1,370 OTUs as an edge table (`parent`, `child`, `edge_length`; `tip_label` for tips). Used by `load_tree()` to rebuild the tree with its original node numbering. |
| `otu_tree.nwk` | The same tree in Newick format, for use in other software. |
| `alpha_diversity.csv` | The sample table of the 44 digester and reactor libraries (feed excluded) with rarefied alpha-diversity indices (`Observed`, `Shannon`, `InvSimpson`, `Pielou`), the depth each set was rarefied to and the number of rarefaction iterations. |
| `fullscale_clr.csv` | Centred log-ratio (CLR) values of 12,153 OTUs (rows) in 136 weekly libraries (columns) from the eight full-scale digesters over 17 weeks. |
| `fullscale_samples.csv` | One row per weekly library: digester, week, date, recorded RT volume (`RT_vol`) and filtrate volume, total solids (`TS`, %), the mean RT volume over the sampling week and the three weeks before (`RT_smooth`), whether RT was running (`RT_on`) and `lRT` = log(1 + `RT_smooth`). |
| `fullscale_RT_permanova.csv` | Results of the tests of RT, digester and week on the full-scale community (test, model, permutation scheme, R², F, p). |

## Model outputs

| File | Content |
|---|---|
| `phylofactor_ilr_factors.csv` | Factors of the compositional (isometric log-ratio, ILR) phylofactor models of the PE and PHA dose series: clade size, reads, taxonomy summary, F statistic, permutation null and adjusted p value. |
| `phylofactor_ilr_factor_tips.csv` | The OTUs in each ILR factor's clade, with their reads and taxonomy. |
| `phylofactor_count_factors.csv` | Factors of the count-model (negative binomial) phylofactorisation; the contrast `PHA_no10` (control, 0.1 and 1.0 % PHA) is the one drawn in Figure 5. Includes the likelihood-ratio statistic (`LRT`) and its permutation null. |
| `phylofactor_count_factor_tips.csv` | The OTUs in each count-model factor's clade. |
| `ancombc2_genus_dose_regression.csv` | ANCOM-BC2 regression of genus abundance on log polymer dose, per campaign: slope, standard error, test statistic, p and q values, sensitivity check and group means. |
| `ancombc2_vs_phylofactor.csv` | ANCOM-BC2 test of each ILR factor's clade at 10 % against the control, next to the phylofactor F statistic. |
| `ancombc2_fullscale_naive_vs_mixed.csv` | ANCOM-BC2 RT contrast for the full-scale genera, with samples treated as independent (`_naive`) and with a digester random intercept (`_mixed`). |
| `power_simulation_grid.csv` | Simulated power of the pairwise PERMANOVA by design (controls, reactors per dose), true displacement δ, effective dimensionality D and significance level. |
| `power_scatter_model.csv` | The replicate-scatter model of each campaign used to set the simulation, with the estimated displacement of each dose. |

## BMP assay

| File | Content |
|---|---|
| `bmp_reactors.csv` | Set-up of the 30 reactors: treatment, polymer mass, inoculum and substrate mass and volatile solids (VS), substrate-to-inoculum ratio, and the polymer dose also expressed as % of substrate VS (`pct_of_sludge_VS`). |
| `bmp_gas_log.csv` | Gas log of every reactor: time, volume per logging interval, cumulative and blank-corrected net biogas, and net biogas and methane yields per g VS. |
| `bmp_endpoint.csv` | End-of-run values per reactor: final biogas and methane yields, methane as chemical oxygen demand (COD) and VS destroyed. |
| `bmp_kinetic_fits.csv` | Fitted kinetic models per reactor: observed yield (`B_obs`), first-order (`FO_B0`, `FO_k`), modified Gompertz (`G_*`) and first-order with delay (`FOD_B0`, `FOD_k`, `FOD_lag`) parameters, with R², and times to 50, 80 and 90 % of the yield. `B0` is the fitted ultimate net biogas yield. |
| `bmp_bag_readings.csv` | Methane and oxygen fractions (% of bag gas) of every gas-bag reading, with the operator flag for readings excluded because of air ingress. |

## Polymer measurements

| File | Content |
|---|---|
| `polymer_pyGCMS.csv` | Py-GC-MS results in long format: one row per sample and polymer (seven fossil polymers, their sum, PLA and PHA). `value_mg_g` is mg per g dry solids; `flag` marks values below the method detection limit (`<MDL`, value empty) and polymers not analysed. For the BMP samples, the expected and recovered polymer and the methane balance are included. |
| `polymer_pyGCMS_detection_limits.csv` | Method detection limit of each polymer (mg per g), as reported by the laboratory. |
| `ftir_PE_pristine.csv`, `ftir_PE_digested.csv` | FTIR spectra of pristine PE and of PE recovered after 30 days of digestion; two columns without header: wavenumber (cm⁻¹) and transmittance (%). |
| `sem_PE_pristine.png`, `sem_PE_digested.png` | SEM images of the same two materials (FEI Quanta 200 FEG-SEM, 15 kV, 2,000×, secondary electrons). |

## Column types

| File | Content |
|---|---|
| `schema.csv` | For each file read by `load_data.R`: column name, type (`character`, `numeric`, `integer`, `logical`, `Date`, `POSIXct`, `factor`), factor levels in order (separated by `|`) and time zone. |
