## load_data.R
## Reads the CSV files in data/ and rebuilds the R objects that the figure
## notebooks work with. Column types and factor levels are restored from
## data/schema.csv, so each object is the same as the one used to draw the
## figures in the manuscript.

DATA_DIR <- "data"

## Read one CSV file and restore the type of every column from data/schema.csv
read_typed <- function(file, dir = DATA_DIR) {
  schema <- utils::read.csv(file.path(dir, "schema.csv"), stringsAsFactors = FALSE,
                            na.strings = character(0))
  schema <- schema[schema$file == file, ]
  x <- readr::read_csv(file.path(dir, file), na = "NA", progress = FALSE,
                       col_types = readr::cols(.default = readr::col_character()))
  x <- as.data.frame(x, stringsAsFactors = FALSE)
  attr(x, "spec") <- NULL; attr(x, "problems") <- NULL
  stopifnot(identical(names(x), schema$column))
  for (i in seq_len(nrow(schema))) {
    v <- x[[i]]
    x[[i]] <- switch(schema$type[i],
      character = v,
      numeric   = as.numeric(v),
      integer   = as.integer(v),
      logical   = as.logical(v),
      Date      = as.Date(v),
      POSIXct   = as.POSIXct(sub("Z$", "", v), format = "%Y-%m-%dT%H:%M:%OS", tz = "UTC"),
      factor    = factor(v, levels = strsplit(schema$levels[i], "|", fixed = TRUE)[[1]]),
      stop("unknown column type in schema.csv: ", schema$type[i]))
    if (schema$type[i] == "POSIXct") attr(x[[i]], "tzone") <- schema$tz[i]
  }
  x
}

## OTU counts, taxonomy and sample metadata of the 45 sequenced samples
## (30 BMP reactors, 14 full-scale digester samples, 1 feed sample) as a
## phyloseq object. With tree = TRUE the maximum-likelihood tree is attached,
## and the OTUs then follow the order of its tips.
load_phyloseq <- function(tree = FALSE, dir = DATA_DIR) {
  cnt  <- read_typed("otu_counts.csv", dir)
  otu  <- as.matrix(cnt[, -1]); rownames(otu) <- cnt$OTU
  tax  <- read_typed("otu_taxonomy.csv", dir)
  taxm <- as.matrix(tax[, -1]); rownames(taxm) <- tax$OTU
  sam  <- read_typed("sample_metadata.csv", dir); rownames(sam) <- sam$SampleID
  parts <- list(phyloseq::otu_table(otu, taxa_are_rows = TRUE),
                phyloseq::tax_table(taxm), phyloseq::sample_data(sam))
  if (tree) parts <- c(parts, list(load_tree(dir)))
  do.call(phyloseq::phyloseq, parts)
}

## The maximum-likelihood tree of the 1,370 OTUs, rebuilt from its edge table so
## that tips and nodes keep their original numbering. The same tree is in
## data/otu_tree.nwk (Newick) for use in other software.
load_tree <- function(dir = DATA_DIR) {
  e    <- read_typed("otu_tree_edges.csv", dir)
  tips <- e[!is.na(e$tip_label), ]
  lab  <- character(nrow(tips)); lab[tips$child] <- tips$tip_label
  structure(list(edge = cbind(e$parent, e$child), edge.length = e$edge_length,
                 Nnode = max(e$parent) - nrow(tips), tip.label = lab),
            class = "phylo", order = "cladewise")
}

## The same 45 samples as an ampvis2 object, used for the rarefaction curves
load_ampvis <- function(dir = DATA_DIR) {
  cnt <- read_typed("otu_counts.csv", dir)
  abund <- cnt[, -1]; rownames(abund) <- cnt$OTU
  tax <- read_typed("otu_taxonomy.csv", dir)
  tax <- data.frame(tax[, -1], OTU = tax$OTU, row.names = tax$OTU,
                    stringsAsFactors = FALSE, check.names = FALSE)
  meta <- read_typed("sample_metadata.csv", dir); rownames(meta) <- meta$SampleID
  structure(list(abund = abund, tax = tax, metadata = meta), class = "ampvis2")
}

## Biochemical methane potential (BMP) assay: gas log, end-point yields, kinetic
## fits, reactor set-up and gas-bag readings, one tibble each
load_bmp <- function(dir = DATA_DIR) {
  files <- c(gas      = "bmp_gas_log.csv",
             endpoint = "bmp_endpoint.csv",
             kinetics = "bmp_kinetic_fits.csv",
             bottles  = "bmp_reactors.csv",
             ch4_all  = "bmp_bag_readings.csv")
  lapply(files, function(f) tibble::as_tibble(read_typed(f, dir)))
}

## Centred log-ratios (CLR) of the 136 weekly full-scale digester libraries
## (8 digesters x 17 weeks), with the sample table
load_fullscale <- function(dir = DATA_DIR) {
  x   <- read_typed("fullscale_clr.csv", dir)
  clr <- as.matrix(x[, -1]); rownames(clr) <- x$OTU
  list(clr  = clr,
       meta = tibble::as_tibble(read_typed("fullscale_samples.csv", dir)),
       n_otu = nrow(clr), min_prev = 0.1)
}
