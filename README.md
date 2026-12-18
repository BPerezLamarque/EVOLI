# EVOLI
## EVOLution of species Interactions

<br>

The R-package EVOLI (EVOLution of species Interactions) contains various functions for measuring (co)phylogenetic signal in species interactions and testing the effect of different evolutionary processes structuring species interactions. 

<br>


More information on the EVOLI package and worked examples can be found in the following tutorials: 

- **Tutorial 1: <a href="https://github.com/BPerezLamarque/Phylosignal_network">Measuring phylogenetic signal in species interactions using Mantel tests</a>** (citation: <a href="https://peercommunityjournal.org/articles/10.24072/pcjournal.179/">Perez-Lamarque et al., 2022, Peer Community Journal</a>) 

- **Tutorial 2: <a href="https://github.com/BPerezLamarque/Scripts/tree/master/Cophylogenetic_signal">Measuring cophylogenetic signal in species interactions using ParaFit or PACo</a>** (citation: <a href="https://doi.org/10.1093/sysbio/syae013">Perez-Lamarque & Morlon, 2024; Systematic Biology</a>) 

- **Tutorial 3: <a href="https://github.com/BPerezLamarque/Scripts/tree/master/Biogeography_interactions">Assessing the influence of biogeography on (co)phylogenetic signals in species interactions</a>** (citation: <a href="https://doi.org/10.64898/2026.11.30.770173">Ibos et al., 2026, bioRxiv</a>) 

<br>

EVOLI also includes a function to perform phylogenetically constrained PERMANOVA (`phylo_permanova`), accounting for phylogenetic relatedness among samples originating from different species through phylogenetically informed permutations.

<br>


The current stable version of the EVOLI package (1.0) is available on the CRAN repository.

<br>


### **Package Installation**

**From gitHub**
You can install EVOLI directly from gitHub:

```

library(pak)

pak::pak("BPerezLamarque/EVOLI", dependencies = TRUE)


```


### **Contact**

Benoît Perez-Lamarque (benoit.perez-lamarque@utoulouse.fr)

<br>

### **Citation**

Ibos Y, Sagnard A, Perez-Lamarque B (2026), Assessing the influence of biogeography on (co)phylogenetic signals in species interactions, bioRxiv, https://doi.org/10.64898/2026.11.30.770173.

Perez-Lamarque B, Morlon H (2024), Distinguishing cophylogenetic signal from phylogenetic congruence clarifies the interplay between evolutionary history and species interactions, Systematic Biology, 73: 3.

<br>

### **Report an issue**
Any bugs encountered when using the package can be reported [here](https://github.com/BPerezLamarque/EVOLI/issues)
