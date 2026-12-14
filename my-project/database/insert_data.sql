
INSERT INTO depots(nom,adresse) VALUES ('Dépôt Analakely','Analakely, Antananarivo'),('Dépôt Ankorondrano','Ankorondrano, Antananarivo');
INSERT INTO zones(nom,description) VALUES ('Analakely','Centre-ville'),('Ivandry','Zone nord'),('Anosy','Zone sud'),('Ambohijatovo','Centre-est');
INSERT INTO distances(depot_id,zone_id,distance_km) VALUES
(1,1,2.5),(1,2,7.2),(1,3,3.8),(1,4,2.1),(2,1,6.8),(2,2,2.4),(2,3,8.1),(2,4,5.7);
INSERT INTO motos(immatriculation,marque,modele,date_mise_service) VALUES
('MOTO-001','Honda','Wave 110','2024-01-10'),('MOTO-002','Yamaha','Crypton','2024-02-15'),
('MOTO-003','Honda','Click 125','2024-04-01'),('MOTO-004','Suzuki','Smash','2024-05-20');
INSERT INTO livreurs(nom,prenom,telephone,date_embauche) VALUES
('RAKOTO','Jean','0340000001','2024-01-01'),('RABE','Paul','0340000002','2024-01-15'),
('RANDRIA','Mamy','0340000003','2024-02-01'),('ANDRIAM','Lita','0340000004','2024-03-01');
INSERT INTO parametres_salaire(date_application,versement_minimum,taux_bas,taux_haut) VALUES
('2026-01-01',50000,8,25);

INSERT INTO tournees(date_debut,date_fin,recette,carburant,moto_id,livreur_id,depot_id,zone_id,distance_km) VALUES
('2026-11-03 08:00:00','2026-11-03 09:00:00',65000,9000,1,1,1,2,7.2),
('2026-11-03 10:00:00','2026-11-03 10:45:00',42000,6000,1,1,1,1,2.5),
('2026-11-03 08:30:00','2026-11-03 09:20:00',38000,5500,2,2,2,2,2.4),
('2026-11-04 08:10:00','2026-11-04 09:10:00',80000,11000,1,2,1,3,3.8),
('2026-11-04 09:00:00','2026-11-04 10:00:00',55000,8000,3,3,2,1,6.8),
('2026-11-05 08:00:00','2026-11-05 08:50:00',30000,5000,4,4,1,4,2.1),
('2026-12-02 08:00:00','2026-12-02 09:00:00',90000,12000,1,1,1,2,7.2),
('2026-12-02 10:00:00','2026-12-02 10:50:00',48000,7000,1,1,1,1,2.5),
('2026-12-02 08:15:00','2026-12-02 09:00:00',44000,6500,2,2,2,2,2.4),
('2026-12-03 08:00:00','2026-12-03 09:00:00',62000,8500,3,3,2,3,8.1),
('2026-12-04 08:00:00','2026-12-04 08:45:00',35000,5000,4,4,1,1,2.5);
INSERT INTO pannes(moto_id,date_debut,date_fin,description) VALUES
(2,'2026-11-28','2026-12-04','Panne moteur chevauchant deux mois'),
(3,'2026-12-10',NULL,'En attente de réparation');
