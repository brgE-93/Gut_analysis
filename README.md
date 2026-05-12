# Gut_analysis
problematique: Impact of Cat Ownership on Human Gut Microbiome
Collectind data from American Gut Project (AGP) 
Having to merge two dataset : metadata after a careful selection and taxa/OTU data avec a pre selection using prevalence / abondance

Gut_/
│
├── data/
│   ├── raw/                  # fichiers téléchargés bruts
│   └── processed/            # fichiers nettoyés/intermédiaires
│
├── notebooks/
│   ├── 01_data_loading_cleaning.ipynb
│   ├── 02_exploratory_analysis.ipynb
│   ├── 03_feature_engineering.ipynb
│   └── 04_modeling.ipynb
│
├── src/
│   ├── preprocessing.py
│   ├── visualization.py
│   └── modeling.py
│
├── requirements.txt
├── README.md
└── .gitignore
