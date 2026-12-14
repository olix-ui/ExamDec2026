<h2>Enregistrer une tournée</h2>

<?php if (!empty($erreur)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($erreur) ?>
    </div>
<?php endif; ?>

<form method="POST" action="/tournees/enregistrer">

    <div>
        <label>Livreur :</label>
        <select name="id_livreur" required>
            <option value="">-- Choisir un livreur --</option>

            <?php foreach ($livreurs as $livreur): ?>
                <option value="<?= $livreur['id_livreur'] ?>">
                    <?= htmlspecialchars($livreur['nom']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>

    <div>
        <label>Moto :</label>
        <select name="id_moto" required>
            <option value="">-- Choisir une moto --</option>

            <?php foreach ($motos as $moto): ?>
                <option value="<?= $moto['id_moto'] ?>">
                    <?= htmlspecialchars($moto['immatriculation']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>

    <div>
        <label>Dépôt de départ :</label>
        <select name="id_depot" required>
            <option value="">-- Choisir un dépôt --</option>

            <?php foreach ($depots as $depot): ?>
                <option value="<?= $depot['id_depot'] ?>">
                    <?= htmlspecialchars($depot['nom']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>

    <div>
        <label>Zone de livraison :</label>
        <select name="id_zone" required>
            <option value="">-- Choisir une zone --</option>

            <?php foreach ($zones as $zone): ?>
                <option value="<?= $zone['id_zone'] ?>">
                    <?= htmlspecialchars($zone['nom']) ?>
                </option>
            <?php endforeach; ?>
        </select>
    </div>

    <div>
        <label>Date et heure de début :</label>
        <input type="datetime-local"
               name="date_debut"
               required>
    </div>

    <div>
        <label>Date et heure de fin :</label>
        <input type="datetime-local"
               name="date_fin"
               required>
    </div>

    <div>
        <label>Montant de la recette :</label>
        <input type="number"
               name="recette"
               min="0"
               step="0.01"
               required>
    </div>

    <div>
        <label>Montant du carburant :</label>
        <input type="number"
               name="carburant"
               min="0"
               step="0.01"
               required>
    </div>

    <button type="submit">Enregistrer la tournée</button>

</form>