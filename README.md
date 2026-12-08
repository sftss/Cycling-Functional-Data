# Cycling-Functional-Data

Projet de Master 1 (2026-27) : prédire la puissance développée par un cycliste à partir des autres variables mesurées par ses capteurs.

## Méthodes comparées

1. Régression linéaire multiple
2. Modèle linéaire mixte (effet aléatoire « série »)
3. Régression multivariée (réseaux de neurones)
4. Approche données fonctionnelles

Analyses réalisées en R (fichier R Markdown), résultats présentés dans un article en LaTeX.

## Base commune d'évaluation : `split_indices.csv`

**Le fichier `data/split_indices.csv` sert de base commune à l'ensemble du projet.** Toutes les méthodes comparées doivent impérativement utiliser ce même découpage entraînement/test afin de garantir des résultats strictement comparables et reproductibles.

- **Génération :** script `create_split.R` (graine fixée avec `set.seed(42)`).
- **Répartition (216 séries) :** 75 % pour l'entraînement (`train`, 162 séries) et 25 % pour l'évaluation (`test`, 54 séries).
- **Format :** colonnes `serie` (indice de 1 à 216) et `set` (`"train"` ou `"test"`).

Exemple d'intégration dans un script R (détails dans `utiliser_split_indices.md`) :

```r
split_df <- read.csv("data/split_indices.csv")
id_train <- split_df$serie[split_df$set == "train"]
id_test  <- split_df$serie[split_df$set == "test"]

train <- dat[dat$serie %in% id_train, ]
test  <- dat[dat$serie %in% id_test, ]
```

## Données brutes

Jeu de données `cycling.Rdata` : 216 observations de 9 courbes. Source : <https://github.com/JuJacques/Functional-Data>.

J. Jacques, S. Samardzic (2022). *Analyzing cycling sensors data through ordinal logistic regression with functional covariates*. Journal of the Royal Statistical Society, Series C, 71(4), 969-986.
