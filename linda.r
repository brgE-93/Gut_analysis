print("R fonctionne dans VS Code")

# Installer MicrobiomeStat si nécessaire
if (!requireNamespace("MicrobiomeStat", quietly = TRUE)) {
  install.packages("MicrobiomeStat")
}

# Installer dplyr/readr si nécessaire
if (!requireNamespace("dplyr", quietly = TRUE)) {
  install.packages("dplyr")
}

if (!requireNamespace("readr", quietly = TRUE)) {
  install.packages("readr")
}

library(MicrobiomeStat)
library(dplyr)
library(readr)

data_path <- "df_final_cleaned.csv"

df <- read_csv(data_path, show_col_types = FALSE)

cat("Dimensions du dataset chargé :\n")
print(dim(df)) #11,687 × 187

# Elles ne doivent pas être incluses dans feature.dat.

meta_cols <- c(
  "#SampleID",
  "AGE_YEARS",
  "COUNTRY",
  "SEX",
  "DIET_TYPE",
  "CAT",
  "BMI"
)
# Garder uniquement les colonnes metadata réellement présentes
meta_cols <- intersect(meta_cols, colnames(df))

cat("\nColonnes metadata détectées :\n")
print(meta_cols)

# ============================================================
# 4. Nettoyer la variable CAT
# ============================================================
# On garde uniquement No / Yes.
# No sera le groupe de référence.
#pas besoin deja fait das ncat_project
# ============================================================
# 5. Séparer metadata et table des taxons
# ============================================================

# Colonnes taxonomiques = toutes les colonnes sauf metadata
taxa_cols <- setdiff(colnames(df), meta_cols)

cat("\nNombre de colonnes taxonomiques détectées :\n")
print(length(taxa_cols))

# ============================================================
# 5. Séparer metadata et table des taxons
# ============================================================

# Colonnes taxonomiques = toutes les colonnes sauf metadata
taxa_cols <- setdiff(colnames(df), meta_cols)

cat("\nNombre de colonnes taxonomiques détectées :\n")
print(length(taxa_cols))

# Metadata pour LinDA
meta_dat <- df |>
  select(all_of(c("#SampleID", "CAT")))

# On utilise #SampleID comme nom des lignes si disponible
if ("#SampleID" %in% colnames(meta_dat)) {
  meta_dat <- as.data.frame(meta_dat)
  rownames(meta_dat) <- meta_dat[["#SampleID"]]
  meta_dat[["#SampleID"]] <- NULL
}