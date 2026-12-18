\name{phylo_permanova}
\alias{phylo_permanova}

\title{
Phylogenetic permutational analysis of variance (Phylogenetic PermANOVA)
}

\description{
This function performs a permutational analysis of variance (PermANOVA) based on a dissimilarity matrix, while accounting for phylogenetic relatedness among species when generating the null distribution through phylogenetically constrained permutations.

The function is based on the \code{adonis2} function from the \code{vegan} R package (Oksanen et al., 2016), and implements phylogenetic permutations following Lapointe & Garland (2001) and Harmon & Glor (2010).
}

\usage{
phylo_permanova(formula, data, tree,
k = 1, nperm = 1000)
}

\arguments{

\item{formula}{
A model formula. The left-hand side (LHS) must be a dissimilarity matrix. The right-hand side (RHS) defines the explanatory variables. These can be continuous variables or factors, and can be transformed within the formula or combined through interactions, as in a standard model formula.
}

\item{data}{
A data frame containing the explanatory variables, with rows in the same order as the observations in the dissimilarity matrix specified on the LHS of the formula. This data frame must also contain a column named \code{species}, indicating the species associated with each observation. Species names must match the tip labels of the phylogenetic tree provided through \code{tree}.
}

\item{tree}{
The phylogenetic tree used to generate phylogenetically constrained permutations. Must be an object of class \code{phylo}.
}

\item{k}{
A numeric value greater than or equal to 1, controlling the strength of the phylogenetic constraint on permutations. A value of \code{k = 1} produces the strongest phylogenetic constraint. In particular, species separated by the maximum phylogenetic distance have zero probability of exchanging positions during permutations.

Increasing \code{k} progressively weakens the phylogenetic constraint. As \code{k} approaches infinity, the procedure converges to ordinary random permutations.
}

\item{nperm}{
The number of permutations used to generate the null distribution and assess the statistical significance of the model. Default is 1,000.
}

}

\value{

A list containing the elements returned by the underlying \code{adonis2} analysis, including the pseudo-F statistic, R-squared, and associated phylogenetic permutation-based p-value.
}

}

\details{

For more details on the implementation of PermANOVA, see the documentation of the \code{adonis2} function in the \code{vegan} R package.

The phylogenetically constrained permutation procedure follows the approaches described in Lapointe & Garland (2001) and Harmon & Glor (2010).
}

\references{

Harmon, L.J. & Glor, R.E. (2010). Poor statistical performance of the Mantel test in phylogenetic comparative analyses. Evolution, 64, 2173–2178.

Lapointe, F.J. & Garland, T. (2001). A generalized permutation model for the analysis of cross-species data. Journal of Classification, 18, 109–127.

Oksanen, J., Kindt, R., Pierre, L., O’Hara, B., Simpson, G.L., Solymos, P., et al. (2016). vegan: Community Ecology Package. R package version 2.7-8.

Ibos, Y., Sagnard, A. & Perez-Lamarque, B. (2026). Assessing the effect of biogeography on the evolutionary conservatism of species interactions. bioRxiv. https://doi.org/10.64898/2026.11.30.770173

}

\author{Benoît Perez-Lamarque}

\examples{

# Simulate the data

set.seed(123)

nb_samples=60
nb_species=20

# Simulate a tree 
tree <- phytools::pbtree(n=nb_species)
list_samples <- paste0("s",1:nb_samples)
list_species <- c(tree$tip.label,tree$tip.label,tree$tip.label)
names(list_species) <- list_samples


# Simulate a dissimilarity matrix
D <- matrix(runif(nb_samples * nb_samples), nb_samples, nb_samples)
rownames(D) <- colnames(D) <- list_samples
D <- (D + t(D)) / 2
diag(D) <- 0

# Simulate trait values
trait <- sample(c("A","B"),size = nb_samples, replace = TRUE)


data=data.frame(species=list_species, trait=trait)
rownames(data) <- list_samples



# Run the phylogenetic PermANOVA

phylo_permanova(formula = D ~ trait, data=data, 
                tree = tree,
                k = 1, nperm = 1000)

}
