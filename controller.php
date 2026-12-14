<?php

class TourneeController
{
    // Afficher le formulaire
    public static function formulaire()
    {
        $db = Flight::get('db');

        $livreurs = $db->query(
            "SELECT * FROM livreurs"
        )->fetchAll(PDO::FETCH_ASSOC);

        $motos = $db->query(
            "SELECT * FROM motos"
        )->fetchAll(PDO::FETCH_ASSOC);

        $depots = $db->query(
            "SELECT * FROM depots"
        )->fetchAll(PDO::FETCH_ASSOC);

        $zones = $db->query(
            "SELECT * FROM zones"
        )->fetchAll(PDO::FETCH_ASSOC);

        Flight::render('tournees/formulaire', [
            'livreurs' => $livreurs,
            'motos' => $motos,
            'depots' => $depots,
            'zones' => $zones
        ]);
    }


    // Enregistrer une tournée
    public static function enregistrer()
    {
        $db = Flight::get('db');

        $id_livreur = $_POST['id_livreur'];
        $id_moto = $_POST['id_moto'];
        $id_depot = $_POST['id_depot'];
        $id_zone = $_POST['id_zone'];

        $date_debut = $_POST['date_debut'];
        $date_fin = $_POST['date_fin'];

        $recette = $_POST['recette'];
        $carburant = $_POST['carburant'];


        // 1. Vérifier que la date de fin est postérieure au début
        if (strtotime($date_fin) <= strtotime($date_debut)) {
            self::afficherErreur(
                $db,
                "La date et l'heure de fin doivent être postérieures au début."
            );
            return;
        }


        // 2. Vérifier que le livreur ne change pas de moto
        // pendant une tournée déjà enregistrée.
        $sql = "
            SELECT COUNT(*)
            FROM tournees
            WHERE id_livreur = :id_livreur
              AND id_moto <> :id_moto
              AND date_debut < :date_fin
              AND date_fin > :date_debut
        ";

        $stmt = $db->prepare($sql);

        $stmt->execute([
            ':id_livreur' => $id_livreur,
            ':id_moto' => $id_moto,
            ':date_debut' => $date_debut,
            ':date_fin' => $date_fin
        ]);

        $conflit = $stmt->fetchColumn();

        if ($conflit > 0) {
            self::afficherErreur(
                $db,
                "Ce livreur utilise déjà une autre moto pendant cette période."
            );
            return;
        }


        // 3. Enregistrer la tournée
        $sql = "
            INSERT INTO tournees (
                id_livreur,
                id_moto,
                id_depot,
                id_zone,
                date_debut,
                date_fin,
                recette,
                carburant
            )
            VALUES (
                :id_livreur,
                :id_moto,
                :id_depot,
                :id_zone,
                :date_debut,
                :date_fin,
                :recette,
                :carburant
            )
        ";

        $stmt = $db->prepare($sql);

        $stmt->execute([
            ':id_livreur' => $id_livreur,
            ':id_moto' => $id_moto,
            ':id_depot' => $id_depot,
            ':id_zone' => $id_zone,
            ':date_debut' => $date_debut,
            ':date_fin' => $date_fin,
            ':recette' => $recette,
            ':carburant' => $carburant
        ]);

        Flight::redirect('/tournees');
    }


    // Réafficher le formulaire avec un message d'erreur
    private static function afficherErreur($db, $erreur)
    {
        $livreurs = $db->query(
            "SELECT * FROM livreurs"
        )->fetchAll(PDO::FETCH_ASSOC);

        $motos = $db->query(
            "SELECT * FROM motos"
        )->fetchAll(PDO::FETCH_ASSOC);

        $depots = $db->query(
            "SELECT * FROM depots"
        )->fetchAll(PDO::FETCH_ASSOC);

        $zones = $db->query(
            "SELECT * FROM zones"
        )->fetchAll(PDO::FETCH_ASSOC);

        Flight::render('tournees/formulaire', [
            'livreurs' => $livreurs,
            'motos' => $motos,
            'depots' => $depots,
            'zones' => $zones,
            'erreur' => $erreur
        ]);
    }
}