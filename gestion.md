# Règles de gestion

## Tournées

1. Un livreur peut effectuer plusieurs tournées, mais une tournée est effectuée par un seul livreur.
2. Une moto peut être utilisée pour plusieurs tournées, mais une tournée utilise une seule moto.
3. Un livreur peut changer de moto d'un jour à l'autre, mais pas en cours de tournée.
4. Une tournée doit être associée à un dépôt de départ, à une zone de livraison et aux deux ressources concernées : le livreur et la moto.
5. La distance en kilomètres est définie par couple (dépôt de départ, zone de livraison).
6. Une tournée enregistre obligatoirement sa date et heure de début, sa date et heure de fin, sa recette, son montant de carburant, sa moto, son livreur, son dépôt de départ et sa zone de livraison.
7. La date et l'heure de fin d'une tournée doivent être postérieures à sa date et heure de début.
8. Un livreur ne doit pas avoir deux tournées qui se chevauchent.

## Pannes et disponibilité

9. Une moto peut avoir plusieurs périodes de panne, chacune ayant une date de début et une date de fin.
10. Une moto est disponible à une date donnée si aucune période de panne ne contient cette date.
11. Une panne peut commencer un mois et se terminer dans un autre mois.

## Salaire des livreurs

12. Le versement journalier d'une moto correspond à la somme des recettes de ses tournées pour la journée.
13. Si le versement journalier d'une moto est supérieur ou égal au versement minimum, le pourcentage applicable est 25 %.
14. Si le versement journalier d'une moto est inférieur au versement minimum, le pourcentage applicable est 8 %.
15. Le versement minimum par moto et les pourcentages 25 % et 8 % doivent être historisés avec une date d'application.
16. Le salaire déjà calculé ne doit pas être modifié lorsqu'un paramètre de salaire est changé ultérieurement.
