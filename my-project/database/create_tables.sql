CREATE TABLE depots (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  adresse VARCHAR(255),
  actif TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE zones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL UNIQUE,
  description VARCHAR(255),
  actif TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE distances (
  id INT AUTO_INCREMENT PRIMARY KEY,
  depot_id INT NOT NULL,
  zone_id INT NOT NULL,
  distance_km DECIMAL(8,2) NOT NULL,
  UNIQUE KEY uq_distance (depot_id, zone_id),
  FOREIGN KEY (depot_id) REFERENCES depots(id),
  FOREIGN KEY (zone_id) REFERENCES zones(id),
  CHECK (distance_km > 0)
);

CREATE TABLE motos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  immatriculation VARCHAR(30) NOT NULL UNIQUE,
  marque VARCHAR(80),
  modele VARCHAR(80),
  date_mise_service DATE,
  actif TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE livreurs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  telephone VARCHAR(30),
  date_embauche DATE,
  actif TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE tournees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date_debut DATETIME NOT NULL,
  date_fin DATETIME NOT NULL,
  recette DECIMAL(12,2) NOT NULL DEFAULT 0,
  carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
  moto_id INT NOT NULL,
  livreur_id INT NOT NULL,
  depot_id INT NOT NULL,
  zone_id INT NOT NULL,
  distance_km DECIMAL(8,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_tournee_date (date_debut),
  INDEX idx_tournee_moto (moto_id),
  FOREIGN KEY (moto_id) REFERENCES motos(id),
  FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
  FOREIGN KEY (depot_id) REFERENCES depots(id),
  FOREIGN KEY (zone_id) REFERENCES zones(id),
  CHECK (date_fin > date_debut),
  CHECK (recette >= 0),
  CHECK (carburant >= 0),
  CHECK (distance_km > 0)
);

CREATE TABLE pannes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  moto_id INT NOT NULL,
  date_debut DATE NOT NULL,
  date_fin DATE NULL,
  description VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_panne_dates (date_debut, date_fin),
  FOREIGN KEY (moto_id) REFERENCES motos(id),
  CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE parametres_salaire (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date_application DATE NOT NULL,
  versement_minimum DECIMAL(12,2) NOT NULL,
  taux_bas DECIMAL(5,2) NOT NULL DEFAULT 8.00,
  taux_haut DECIMAL(5,2) NOT NULL DEFAULT 25.00,
  UNIQUE KEY uq_param_date (date_application),
  CHECK (versement_minimum >= 0),
  CHECK (taux_bas >= 0 AND taux_bas <= 100),
  CHECK (taux_haut >= 0 AND taux_haut <= 100)
);

CREATE TABLE salaires (
  id INT AUTO_INCREMENT PRIMARY KEY,
  jour DATE NOT NULL,
  moto_id INT NOT NULL,
  livreur_id INT NOT NULL,
  versement DECIMAL(12,2) NOT NULL,
  taux_applique DECIMAL(5,2) NOT NULL,
  salaire DECIMAL(12,2) NOT NULL,
  parametre_id INT NULL,
  calcule_le TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_salaire_jour_moto_livreur (jour, moto_id, livreur_id),
  FOREIGN KEY (moto_id) REFERENCES motos(id),
  FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
  FOREIGN KEY (parametre_id) REFERENCES parametres_salaire(id)
);
