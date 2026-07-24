# Gut_analysis
problematique: Impact of Cat Ownership on Human Gut Microbiome
Collectind data from American Gut Project (AGP) 
Having to merge two dataset : metadata after a careful selection and taxa/OTU data avec a pre selection using prevalence / abondance.
# Cat Ownership and Gut Microbiome Composition

## Research Question

This project investigates whether cat ownership is associated with measurable differences in the gut microbiome composition of human owners.

The objective is not to infer a direct causal effect of cat ownership, but to assess whether microbial diversity, overall community composition, and the relative abundance of specific taxa differ between individuals who own a cat and those who do not.

The analysis follows a microbiome-oriented data science workflow, combining exploratory analysis, diversity-based approaches, statistical testing, differential abundance analysis, and, in a later stage, machine learning-based predictive modeling.

## Data

The data used in this project originate from the **American Gut Project (AGP)**, a large-scale citizen-science initiative dedicated to the study of the human microbiome.

The project collected microbiome samples from thousands of participants together with extensive metadata describing demographic, lifestyle, dietary and health-related characteristics. This combination provides a rich resource for investigating associations between human microbiome composition and host or environmental factors. In the 2018 reference publication, the American Gut Project reported data from more than a thousand human participants, primarily from the United States, the United Kingdom and Australia.

For this study, two main data sources were used:

- **Participant metadata (`ag-cleaned.txt`)**  
  Contains sample- and participant-level information, including variables such as age, sex, country, BMI, diet, sample type and cat ownership status.

- **Microbiome taxonomic data (`otu_table_L6.biom`)**  
  Contains microbial abundance profiles summarized at taxonomic level L6. The downstream dataset represents microbial features as relative abundances and therefore has a compositional structure.

The original American Gut Project data used for this analysis were obtained from the publicly available American Gut data repository.


