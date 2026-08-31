import 'dart:async';
class Apprenant {
  final int id;
  final String nom;
  final String prenom;
  final String niveau;

  // Liste privée pour contrôler l'ajout des notes
  final List<double> _notes = [];

  // Constructeur principal
  Apprenant(
    this.id,
    this.nom,
    this.prenom,
    this.niveau, {
    List<double>? notes,
  }) {
    if (notes != null) {
      for (double note in notes) {
        ajouterNote(note);
      }
    }
  }

  // Constructeur nommé : apprenant sans notes
  Apprenant.sansNotes(
    this.id,
    this.nom,
    this.prenom,
    this.niveau,
  );

  // Retourne une copie de la liste pour protéger la liste originale
  List<double> get notes => List.unmodifiable(_notes);

  // Ajout d'une note avec contrôle
  void ajouterNote(double note) {
    if (note < 0 || note > 20) {
      throw ArgumentError(
        'La note doit être comprise entre 0 et 20.',
      );
    }

    _notes.add(note);
  }

  // Calcul de la moyenne
  double get moyenne {
    if (_notes.isEmpty) {
      return 0;
    }

    double somme = _notes.reduce((a, b) => a + b);
    return somme / _notes.length;
  }

  @override
  String toString() {
    return 'Apprenant : $prenom $nom\n'
        'ID : $id\n'
        'Niveau : $niveau\n'
        'Notes : ${_notes.map((n) => n.toStringAsFixed(1)).join(', ')}\n'
        'Moyenne : ${moyenne.toStringAsFixed(2)}/20';
  }
}



class ModuleFormation {
  final String code;
  final String titre;
  final int duree;
  final String formateur;

  ModuleFormation(
    this.code,
    this.titre,
    this.duree,
    this.formateur,
  );

  @override
  String toString() {
    return '$code - $titre | '
        'Durée : $duree heures | '
        'Formateur : $formateur';
  }
}



class ServiceFormation {
  // Base de données simulée
  static final Map<int, Apprenant> _apprenants = {
    1: Apprenant(
      1,
      'AYITE',
      'Kevin',
      'Licence 3',
      notes: [15, 14, 16],
    ),
    2: Apprenant(
      2,
      'DIOP',
      'Amadou',
      'Licence 2',
      notes: [12, 13.5, 15],
    ),
    3: Apprenant.sansNotes(
      3,
      'NDIAYE',
      'Fatou',
      'Master 1',
    ),
  };

  // Simulation du chargement d'un apprenant
  static Future<Apprenant> chargerApprenant(int id) async {
    print('Chargement de l’apprenant $id...');

    // Simulation d'un délai réseau
    await Future.delayed(const Duration(seconds: 2));

    final apprenant = _apprenants[id];

    if (apprenant == null) {
      throw Exception(
        'Aucun apprenant trouvé avec l’identifiant $id.',
      );
    }

    return apprenant;
  }

  // Simulation du chargement des modules
  static Future<List<ModuleFormation>> chargerModules(
    int apprenantId,
  ) async {
    print(
      'Chargement des modules de l’apprenant $apprenantId...',
    );

    await Future.delayed(const Duration(seconds: 2));

    // Simulation de modules
    return [
      ModuleFormation(
        'DART101',
        'Programmation Dart',
        30,
        'M. Diop',
      ),
      ModuleFormation(
        'FLUT201',
        'Développement Flutter',
        40,
        'Mme Ndiaye',
      ),
      ModuleFormation(
        'DB301',
        'Bases de données',
        25,
        'M. Fall',
      ),
    ];
  }
}



Future<void> chargerDossierApprenant(int id) async {
  print('\n========================================');
  print('CHARGEMENT DU DOSSIER');
  print('========================================');

  try {
    // Future.wait permet de charger en parallèle
    final resultats = await Future.wait([
      ServiceFormation.chargerApprenant(id),
      ServiceFormation.chargerModules(id),
    ]);

    final apprenant = resultats[0] as Apprenant;
    final modules = resultats[1] as List<ModuleFormation>;

    print('\n--- INFORMATIONS DE L’APPRENANT ---');
    print(apprenant);

    print('\n--- MODULES DE FORMATION ---');

    for (final module in modules) {
      print(module);
    }

    print('\nDossier chargé avec succès.');
  } catch (e) {
    print('\nErreur lors du chargement du dossier :');
    print(e);
  }
}



// Émet les notes progressivement
Stream<double> streamNotes(List<double> notes) async* {
  for (final note in notes) {
    // Simulation d'une arrivée progressive des notes
    await Future.delayed(const Duration(seconds: 1));

    yield note;
  }
}



Future<void> afficherMoyenneProgressive(
  Apprenant apprenant,
) async {
  print('\n========================================');
  print('MOYENNE PROGRESSIVE');
  print('========================================');

  final notesRecues = <double>[];

  await for (final note in streamNotes(apprenant.notes)) {
    notesRecues.add(note);

    final somme = notesRecues.reduce((a, b) => a + b);
    final moyenne = somme / notesRecues.length;

    print(
      'Nouvelle note : ${note.toStringAsFixed(1)} '
      '| Moyenne courante : ${moyenne.toStringAsFixed(2)}/20',
    );
  }

  print('Toutes les notes ont été reçues.');
}



Future<void> main() async {
  print('========================================');
  print('APPLICATION DE GESTION DE FORMATION');
  print('========================================');

  

  final apprenantTest = Apprenant(
    10,
    'BA',
    'Moussa',
    'Licence 3',
  );

  print('\n--- TEST DE CRÉATION ---');

  apprenantTest.ajouterNote(14);
  apprenantTest.ajouterNote(16);
  apprenantTest.ajouterNote(15);

  print(apprenantTest);

  print('\n--- TEST DE CONTRÔLE DES NOTES ---');

  try {
    apprenantTest.ajouterNote(25);
  } catch (e) {
    print('Erreur correctement détectée : $e');
  }

  

  await chargerDossierApprenant(1);


  await chargerDossierApprenant(999);

  

  try {
    final apprenant = await ServiceFormation.chargerApprenant(1);

    await afficherMoyenneProgressive(apprenant);
  } catch (e) {
    print('Erreur : $e');
  }

  print('\n========================================');
  print('FIN DU PROGRAMME');
  print('========================================');
}