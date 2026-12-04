
# Dietary Plant Diversity and the Human Gut Microbiome

*An exploratory microbiome analysis using American Gut Project data, Python, and R.*

---

## 1. Project Overview

Dietary habits are among the factors associated with variation in the human gut microbiome.

This project investigates whether the **diversity of plant foods consumed** is associated with differences in gut microbial diversity, overall community composition, and the relative abundance of specific microbial taxa.

The analysis combines data preprocessing, ecological diversity metrics, statistical testing, and differential abundance analysis.

A subsequent stage will explore whether gut microbiome taxonomic profiles can predict reported dietary plant diversity using machine learning.

## 2. Research Questions

The project addresses two complementary questions.

### Statistical Analysis

**Is reported dietary plant diversity associated with differences in gut microbial alpha diversity, beta diversity, and the relative abundance of specific microbial taxa?**

Participants are divided into two groups according to the number of different plant types they report consuming:

| Group | Definition |
|-------|------------|
| `No` | 10 or fewer plant types |
| `Yes` | More than 10 plant types |

The objective is to investigate statistical associations, not to establish a causal relationship between plant consumption and microbiome composition.

### Predictive Modeling — Planned

**To what extent can gut microbiome taxonomic profiles distinguish individuals reporting more than 10 plant types from those reporting 10 or fewer?**

This question will be addressed in the machine learning stage of the project.

---

## 3. Data

The data used in this project originate from the **American Gut Project (AGP)**, a large-scale citizen-science initiative dedicated to the study of the human microbiome.

The project collected microbiome samples from thousands of participants, together with extensive metadata describing demographic, lifestyle, dietary, and health-related characteristics.

This combination provides a resource for investigating associations between human microbiome composition and host or environmental factors.

For this study, two main data sources were used:

- **Participant metadata (`ag-cleaned.txt`)**

  Contains sample- and participant-level information, including age, sex, country, BMI, dietary habits, sample type, and reported dietary plant diversity.

- **Microbiome taxonomic data (`otu_table_L6.biom`)**

  Contains microbial abundance profiles summarized at taxonomic level L6. The downstream dataset represents microbial features as relative abundances and therefore has a compositional structure.

The original datasets were obtained from the publicly available [American Gut Project data repository](https://ftp.microbio.me/AmericanGut/latest/).

---

## 4. Analysis Workflow

### 4.1. Data Preprocessing — Python

The preprocessing stage includes:

- Selection of fecal samples and application of participant eligibility criteria.
- Cleaning and standardization of demographic and dietary metadata.
- Exclusion of selected health conditions and recent antibiotic exposure.
- Retention of one sample per participant.
- Merging of metadata and taxonomic profiles using `#SampleID`.
- Filtering of microbial taxa using a **10% prevalence threshold**.
- Renormalization of retained relative abundances.
- Centered log-ratio (**CLR**) transformation for compositional analyses.

Two processed datasets are generated:

- `df_final_cleaned1.csv` — relative abundances.
- `df_final_CLR_cleaned1.csv` — CLR-transformed abundances.

### 4.2. Microbial Diversity Analysis — Python

#### Alpha Diversity

Within-sample microbial diversity is assessed using:

- **Shannon index**
- **Gini-Simpson index**
- **Mann-Whitney U test**

Exploratory comparisons are also performed across sex and dietary patterns.

#### Beta Diversity

Between-sample microbial community differences are assessed using:

- **Bray-Curtis dissimilarity**
- **Principal Coordinates Analysis (PCoA)**
- **PERMANOVA**
- **PERMDISP**

### 4.3. Differential Abundance Analysis — R

Differential abundance analysis is performed using **LinDA**, through the R package `MicrobiomeStat`.

Two models are considered:

**Unadjusted model:**
- Dietary plant diversity group (`TYPES_OF_PLANTS`).

**Adjusted model:**
- Dietary plant diversity group.
- Age.
- Sex.
- Diet type.
- BMI.

Multiple comparisons are addressed using the **Benjamini-Hochberg false discovery rate (FDR)** procedure, with a threshold of 0.05.

The results are explored using forest plots and volcano plots.

### 4.4. Machine Learning — Planned

The next stage will evaluate supervised classification models to determine whether gut microbiome taxonomic profiles can distinguish the two dietary plant diversity groups.

Model development, validation, and evaluation will be documented after implementation.

---

## 5. Repository Structure

```text
Gut_Project/
│
├── data/
│   ├── raw/
│   │   ├── ag-cleaned.txt
│   │   └── otu_table_L6.biom
│   │
│   └── processed/
│       ├── df_final_cleaned1.csv
│       └── df_final_CLR_cleaned1.csv
│
├── notebooks/
│   ├── 01_preprocessing.ipynb
│   └── 02_alphabetadiversity.ipynb
│
├── scripts/
│   └── linda_model.R
│
├── results/
│   ├── linda_unadjusted.csv
│   └── linda_adjusted.csv
│
├── requirements.txt
├── .gitignore
└── README.md
```


**Note:** The raw American Gut Project input datasets are included in `data/raw/`. Processed datasets and LinDA result tables are also provided to facilitate reproducibility.


---

## 6. Environment and Dependencies

### Python

- **Python:** 3.11.9
- Python dependencies are listed in `requirements.txt`.

Main libraries include:

`pandas`, `numpy`, `scipy`, `scikit-learn`, `scikit-bio`, `biom-format`, `matplotlib`, `seaborn`, and `adjustText`.

### R

- **R:** 4.6.1
- **MicrobiomeStat:** 1.4

Python is used for preprocessing, diversity analysis, statistical testing, and visualization.

R is used for LinDA differential abundance analysis.

---

## 7. Reproducing the Analysis

### Step 1 — Clone the Repository

```bash
git clone https://github.com/brgE-93/Gut_analysis.git
cd Gut_analysis
```

### Step 2 — Set Up the Python Environment

Create a virtual environment:

```bash
python -m venv venv
```

Activate it on Windows PowerShell:

```powershell
.\venv\Scripts\Activate.ps1
```

Install the dependencies:

```bash
python -m pip install -r requirements.txt
```

### Step 3 — Prepare the Raw Data

(we can can also: Download the original datasets from the [American Gut Project repository](https://ftp.microbio.me/AmericanGut/latest/)).

The raw American Gut Project datasets are included in this repository:

- `data/raw/ag-cleaned.txt`
- `data/raw/otu_table_L6.biom`

No additional download is required to reproduce the preprocessing workflow.

```

### Step 4 — Run Preprocessing

Open:

```text
notebooks/01_preprocessing.ipynb
```

Execute the notebook from start to finish.

The processed datasets will be generated in:

```text
data/processed/
```

### Step 5 — Run LinDA

Install R and the `MicrobiomeStat` package.

From an R session whose working directory is the repository root, execute:

```r
source("scripts/linda_model.R")
```

The resulting CSV files will be saved in:

```text
results/
```

### Step 6 — Run the Microbiome Analysis

Open:

```text
notebooks/02_alphabetadiversity.ipynb
```

Execute the notebook from start to finish.

This notebook loads the processed datasets and LinDA results to reproduce the diversity analyses and statistical visualizations.

---


## 8. Data Source

**American Gut Project**

- [Public data repository](https://ftp.microbio.me/AmericanGut/latest/)
- [American Gut Project publication](https://doi.org/10.1128/mSystems.00031-18)

This project uses publicly available American Gut Project data for an independent exploratory analysis.
