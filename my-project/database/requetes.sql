USE coop_livraison;

SELECT DATE(t.date_debut) AS jour, m.immatriculation, CONCAT(l.prenom,' ',l.nom) AS livreur,
       SUM(t.distance_km * 2) AS kilometres_effectues,
       SUM(t.recette) AS montant_recette, SUM(t.carburant) AS montant_carburant
FROM tournees t JOIN motos m ON m.id=t.moto_id JOIN livreurs l ON l.id=t.livreur_id
GROUP BY DATE(t.date_debut),m.id,l.id ORDER BY jour,m.immatriculation;


SELECT m.immatriculation,SUM(t.recette-t.carburant) AS benefice_total
FROM tournees t JOIN motos m ON m.id=t.moto_id GROUP BY m.id ORDER BY benefice_total DESC;


SELECT DATE(date_debut) AS jour,SUM(recette-carburant) AS benefice_journalier
FROM tournees GROUP BY DATE(date_debut) ORDER BY jour;


SELECT x.* FROM (
 SELECT DATE(t.date_debut) AS jour,t.id,m.immatriculation,
        CONCAT(l.prenom,' ',l.nom) AS livreur,t.recette,t.carburant,
        (t.recette-t.carburant) AS benefice,
        DENSE_RANK() OVER(PARTITION BY DATE(t.date_debut) ORDER BY (t.recette-t.carburant) DESC) AS rang
 FROM tournees t JOIN motos m ON m.id=t.moto_id JOIN livreurs l ON l.id=t.livreur_id
) x WHERE x.rang=1 ORDER BY x.jour;


SET @date_recherche = '2026-12-02';
SELECT m.* FROM motos m WHERE m.actif=1 AND NOT EXISTS (
 SELECT 1 FROM pannes p WHERE p.moto_id=m.id AND p.date_debut<=@date_recherche
 AND (p.date_fin IS NULL OR p.date_fin>=@date_recherche)
);


SET @mois = '2026-12-01';
SELECT m.immatriculation,
 ROUND(LEAST(25,COALESCE(SUM(
  GREATEST(0,DATEDIFF(
   LEAST(COALESCE(p.date_fin,LAST_DAY(@mois)),LAST_DAY(@mois)),
   GREATEST(p.date_debut,@mois)
  )+1
  ),0))/25*100,2) AS taux_panne
FROM motos m LEFT JOIN pannes p ON p.moto_id=m.id
 AND p.date_debut<=LAST_DAY(@mois) AND (p.date_fin IS NULL OR p.date_fin>=@mois)
GROUP BY m.id;

SELECT DATE(t.date_debut) AS jour,m.immatriculation,CONCAT(l.prenom,' ',l.nom) AS livreur,
 SUM(t.recette) AS versement,
 CASE WHEN SUM(t.recette)>=p.versement_minimum THEN p.taux_haut ELSE p.taux_bas END AS taux,
 ROUND(SUM(t.recette)*CASE WHEN SUM(t.recette)>=p.versement_minimum THEN p.taux_haut ELSE p.taux_bas END/100,2) AS salaire
FROM tournees t JOIN motos m ON m.id=t.moto_id JOIN livreurs l ON l.id=t.livreur_id
JOIN parametres_salaire p ON p.date_application=(
 SELECT MAX(p2.date_application) FROM parametres_salaire p2 WHERE p2.date_application<=DATE(t.date_debut)
)
GROUP BY DATE(t.date_debut),m.id,l.id,p.id ORDER BY jour,livreur;
