<? Flight::route('GET /tournees/nouvelle', [
    'TourneeController',
    'formulaire'
]);

Flight::route('POST /tournees/enregistrer', [
    'TourneeController',
    'enregistrer'
]);
?>
//jj