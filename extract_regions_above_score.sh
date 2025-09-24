#!/bin/bash
# Description : Lire un fichier BED et extraire toutes les regions dont le score (colonne 5)
# est superieur a une valeur seuil S donnee par l’utilisateur.
# Produire deux fichiers de sortie : un fichier avec les regions selectionnees
# et un fichier avec la liste des chromosomes uniques.
# Usage : ./extract_regions_above_score.sh <fichier.bed> <score_seuil>

input_file="$1"
seuil="$2"
base_name=$(basename "$input_file" .bed)

# a) Extraire les lignes dont le score (colonne 5) est > seuil
awk -v seuil="$seuil" '$5 > seuil {print}' "$input_file" > regions_aboveS_"$base_name".bed
echo "Fichier cree : regions_aboveS_${base_name}.bed (contient toutes les regions avec score > $seuil)"

# b) Extraire la liste des chromosomes uniques (colonne 1)
awk '{print $1}' regions_aboveS_"$base_name".bed | sort -u > chromosomes_aboveS_"$base_name".txt
echo "Fichier cree : chromosomes_aboveS_${base_name}.txt (liste unique des chromosomes)"
