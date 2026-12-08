## tree_helpers.R
## Two helpers for the phylogenetic panels of Figures 4 and 5.

suppressMessages({
  library(ggplot2); library(ggtree); library(ape); library(dplyr); library(tidyr)
})

## The phylum of each node of a tree: the shared phylum where all descendant
## tips agree, NA otherwise. Used to colour internal branches by phylum.
node_state <- function(tr, tip_state) {
  n <- Ntip(tr)
  st <- rep(NA_character_, n + tr$Nnode)
  st[seq_len(n)] <- unname(tip_state[tr$tip.label])
  pp <- ape::prop.part(tr)                     # clades in node order n+1 .. n+Nnode
  lb <- attr(pp, "labels")
  st[n + seq_along(pp)] <- vapply(pp, function(ix) {
    u <- unique(unname(tip_state[lb[ix]]))
    if (length(u) == 1) u else NA_character_
  }, character(1))
  st
}

## Keeps the named phyla and folds every other phylum into "other phyla"
lump_phylum <- function(x, keep) {
  x <- sub("^p__", "", x)
  ifelse(x %in% keep, x, "other phyla")
}
