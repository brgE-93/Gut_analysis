# Unadjusted model: 3785samples.
# Adjusted model: 3640 expected complete observations with AGE_YEARS, SEX
# and BMI and Diet

library(MicrobiomeStat)

#loading data 
project_dir <- "C:/Users/User/Desktop/Gut_Project"

df <- read.csv(
  file.path(project_dir, "df_final_cleaned1.csv"),
  check.names = FALSE,
  colClasses = c("#SampleID" = "character"),
  na.strings = c("", "NA")
)
# preparation for linda model
# metadata
meta_cols <- c(
  "#SampleID", "TYPES_OF_PLANTS", "AGE_YEARS", "SEX",
  "DIET_TYPE", "BMI", "COUNTRY"
)
taxa_cols <- setdiff(names(df), meta_cols)
metadata <- df[, c("TYPES_OF_PLANTS", "AGE_YEARS", "SEX", "DIET_TYPE", "BMI")]

# Categorical variables
metadata$TYPES_OF_PLANTS <- factor(
  metadata$TYPES_OF_PLANTS,
  levels = c("No", "Yes")
)
metadata$SEX <- factor(metadata$SEX)
metadata$DIET_TYPE <- relevel(factor(metadata$DIET_TYPE), ref = "Omnivore")

# expects taxa as rows and samples as columns here
taxa <- t(as.matrix(df[, taxa_cols, drop = FALSE]))

rownames(metadata) <- df[["#SampleID"]]
colnames(taxa) <- df[["#SampleID"]]

#---------LINDA Function-----------------#
run_linda <- function(taxa, metadata, formula) {

  result <- linda(
    feature.dat = taxa,
    meta.dat = metadata,
    formula = formula,
    feature.dat.type = "proportion", # relative abundance here
    prev.filter = 0, #alrady done the prevalance filering
    p.adj.method = "BH", # benjamini hochberg
    alpha = 0.05 # threshold for fdr 5%
  )

  return(result)
}

# Model 1: Unadjusted
res_unadjusted <- run_linda(
  taxa, metadata,
  formula = "~ TYPES_OF_PLANTS"
)

# Model 2: Adjusted with cofounders
res_adjusted <- run_linda(
  taxa, metadata,
  formula = "~ TYPES_OF_PLANTS + AGE_YEARS + SEX + DIET_TYPE + BMI"
)

cat("Expected complete cases:", sum(complete.cases(metadata)), "\n")

cat("LinDA unadjusted samples:",
    ncol(res_unadjusted$feature.dat.use), "\n")

cat("LinDA adjusted samples:",
    ncol(res_adjusted$feature.dat.use), "\n")
#-----------Export result-----#
export_linda <- function(result, filename) {

  #  Yes (>10 plant types) versus No (≤10 plant types)
  tab <- result$output[["TYPES_OF_PLANTSYes"]]

  # original taxon names
  output <- data.frame(
    taxon = rownames(tab),
    tab,
    check.names = FALSE
  )

  write.csv(output, filename, row.names = FALSE)
}

export_linda(
  res_unadjusted,
  file.path(project_dir, "linda_unadjusted.csv")
)

export_linda(
  res_adjusted,
  file.path(project_dir, "linda_adjusted.csv")
)