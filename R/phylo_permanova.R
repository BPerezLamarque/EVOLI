phyloProb <- function(tree, k = 1) {
  # Calculates probabilities for phylogenetic permutations; from Lapointe and Garland 2001
  
  pd <- ape::cophenetic.phylo(tree)
  
  if (k < 1) { stop("k must be >= 1") }
  
  if (max(pd) == 0) {stop("Phylogenetic distances must be non-zero")}
  
  # Scale distances between 0 and 1
  pdr <- pd / max(pd)
  
  # Convert distances into similarities and then into transition probabilities
  s <- k - pdr
  p <- s / rowSums(s)
  
  return(p)
}

phyloPermute <- function(tree, k = 1, order=NULL) {
  # Permutes species according to phylogenetic tree; returns tip names in permuted order ; from Harmon & Glor 2010
  
  # Initial transition probability matrix
  p <- phyloProb(tree, k)
  
  p <- p[order, order]
  
  tips <- rownames(p)
  nsp <- length(tips)
  
  # Random order in which species are processed
  sp_order <- sample(tips)
  
  # Initialize output and transition matrix
  ttnew <- character(nsp)
  cpm <- p
  
  # Sequentially assign species to new positions depending on the phylogenetic distances
  for (j in sp_order[-nsp]) {

    # Renormalize probabilities on the current species
    pp <- cpm[j, ] / sum(cpm[j, ])
    
    # Select a destination
    destination <- sample(names(pp), size = 1, prob = pp)
    
    # Assign species to its new position
    ttnew[match(destination, tips)] <- j
    
    # Remove assigned species and destination
    cpm <- cpm[setdiff(rownames(cpm), j), setdiff(colnames(cpm), destination), drop = FALSE]
  }
  
  # Assign the last remaining species
  ttnew[match(colnames(cpm), tips)] <- rownames(cpm)
  
  return(ttnew)
}

phyloPermute_index <- function(tree, k=1, nperm, order=NULL){
  
  perms <- replicate(nperm, phyloPermute(tree, k = k, order = order), simplify = "matrix")
  
  perms_index <- t(apply(perms, 2, function(x) match(x, tree$tip.label)))
  
  return(perms_index)
}


phylo_permanova <- function(formula, data, tree, 
                            k = 1, nperm = 1000){
  
  order_dist <- rownames(as.matrix(eval(formula[[2]])))
  
  data <- data[order_dist,,drop=FALSE]
  list_species <- data$species
  names(list_species) <- rownames(data)
  
  tree_sample <- tree
  for (sample in names(list_species)){
    tree_sample <- phytools::bind.tip(tree_sample, edge.length = 0, where = which(tree_sample$tip.label==list_species[sample]), tip.label = sample, position = 0)
  }
  tree_sample <- ape::keep.tip(tree_sample, tip = rownames(data))
  
  perms_index <- phyloPermute_index(tree_sample, k = k, nperm = nperm, order = order_dist)
  
  attr(perms_index, "control") <- permute::how(nperm = nrow(perms_index))
  
  return(vegan::adonis2(formula, data=data, permutations = as.matrix(perms_index), method = "bray",
          sqrt.dist = FALSE, add = FALSE, by = NULL,
          parallel = getOption("mc.cores"), na.action = na.fail,
          strata = NULL))
  
}