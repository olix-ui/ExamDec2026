-- Jeu de données de test pour le MLD de REGLE_DE_GESTION_MCD_MLD.pdf
-- Compatible avec MySQL. Les identifiants sont explicites pour faciliter les tests.

START TRANSACTION;

INSERT INTO livreur (id_livreur, nom, prenom, telephone) VALUES
(1, 'Ramanantsoa', 'Aina', '0340000001'),
(2, 'Rakoto', 'Hery', '0340000002'),
(3, 'Andria', 'Miora', '0340000003'),
(4, 'Rabe', 'Tiana', '0340000004');

INSERT INTO moto (id_moto, immatriculation, modele) VALUES
(1, 'AAB-101', 'Honda CG 125'),
(2, 'AAB-102', 'Yamaha YBR 125'),
(3, 'AAB-103', 'Honda Wave 110'),
(4, 'AAB-104', 'Suzuki GN 125');

INSERT INTO depot (id_depot, nom_depot, adresse) VALUES
(1, 'Depot Analakely', 'Analakely, Antananarivo'),
(2, 'Depot Ivandry', 'Ivandry, Antananarivo');

INSERT INTO zone (id_zone, nom_zone) VALUES
(1, 'Analakely'),
(2, 'Ivandry'),
(3, 'Ankorondrano'),
(4, 'Ambohijatovo');

INSERT INTO trajet (id_depot, id_zone, distance_km) VALUES
(1, 1, 2.5),
(1, 2, 8.0),
(1, 3, 6.0),
(1, 4, 3.5),
(2, 1, 7.5),
(2, 2, 1.5),
(2, 3, 3.0),
(2, 4, 9.0);

INSERT INTO versement_minimum
    (id_versement_min, montant_minimum, date_application, id_moto)
VALUES
(1, 50000.00, '2026-01-01', 1),
(2, 50000.00, '2026-01-01', 2),
(3, 55000.00, '2026-01-01', 3),
(4, 55000.00, '2026-01-01', 4);

INSERT INTO parametre_taux
    (id_parametre, date_application, taux_atteint, taux_non_atteint)
VALUES
(1, '2026-01-01', 0.25, 0.08);

INSERT INTO tournee
    (id_tournee, date_heure_debut, date_heure_fin, recette, carburant,
     id_moto, id_livreur, id_depot, id_zone)
VALUES
-- Plusieurs tournées le même jour ; le livreur 1 change de moto le lendemain.
(1, '2026-10-05 08:00:00', '2026-10-05 10:00:00', 40000.00, 8000.00, 1, 1, 1, 2),
(2, '2026-10-05 08:30:00', '2026-10-05 11:00:00', 60000.00, 12000.00, 2, 2, 2, 3),
(3, '2026-10-06 09:00:00', '2026-10-06 11:15:00', 70000.00, 10000.00, 3, 1, 1, 4),
(4, '2026-11-03 07:45:00', '2026-11-03 10:30:00', 65000.00, 11000.00, 3, 3, 2, 1),
(5, '2026-11-03 08:00:00', '2026-11-03 10:00:00', 30000.00, 7000.00, 4, 4, 2, 4),
(6, '2026-11-04 13:00:00', '2026-11-04 15:00:00', 55000.00, 9000.00, 2, 2, 1, 3),
(7, '2026-11-04 15:30:00', '2026-11-04 17:00:00', 30000.00, 6000.00, 2, 2, 2, 4);

INSERT INTO panne (id_panne, date_debut, date_fin, id_moto) VALUES
(1, '2026-10-30', '2026-11-02', 4),
(2, '2026-11-10', '2026-11-12', 1);

INSERT INTO salaire_journalier
    (id_salaire, date_jour, versement_moto, minimum_applique, taux_applique,
     montant_salaire, id_livreur, id_moto)
VALUES
(1, '2026-10-05', 40000.00, 50000.00, 0.08, 3200.00, 1, 1),
(2, '2026-10-05', 60000.00, 50000.00, 0.25, 15000.00, 2, 2),
(3, '2026-10-06', 70000.00, 55000.00, 0.25, 17500.00, 1, 3),
(4, '2026-11-03', 65000.00, 55000.00, 0.25, 16250.00, 3, 3),
(5, '2026-11-03', 30000.00, 55000.00, 0.08, 2400.00, 4, 4),
(6, '2026-11-04', 85000.00, 50000.00, 0.25, 21250.00, 2, 2);

COMMIT;
