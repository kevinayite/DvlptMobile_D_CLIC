import 'dart:io';
double calculerMoyenne(List<double> valeurs) {
  double somme = valeurs.reduce((valeurPrecedente, element) =>
      valeurPrecedente + element);

  return somme / valeurs.length;
}

String classerDepense(double depense) {
  String budget = "";

  if (depense < 10) {
    budget = "Faible";
  } else if (depense >= 10 && depense <= 25) {
    budget = "Moyenne";
  } else {
    budget = "Elevee";
  }

  return budget;
}

void main() {
  print("Bienvenue dans l'application de suivi des dépenses.");


  List<double> depenses = [];
  for (int i =0; i < 5; i++){
    bool valide = false;
    while (!valide){
      print("Entrer la depense ${i + 1}: ");
      String?  saisie = stdin.readLineSync();
      double? depense = double.tryParse(saisie!);
      if (depense == null) {
        print("Saisie invalide. Veuillez entrer un nombre.");
      } else {
        depenses.add(depense);
        valide = true;
      }

    }
  }
  

  print("Dépenses de la semaine :");
  print(depenses);
  depenses.sort();
  print(depenses);

  for (double depense in depenses) {
    String budget = classerDepense(depense);

    print("- $depense DT : $budget");
  }

  double somme = depenses.reduce((valeurPrecedente, element) =>
      valeurPrecedente + element);

  double maximum = depenses.reduce((valeurPrecedente, element) =>
      valeurPrecedente > element ? valeurPrecedente : element);

  double moyenne = calculerMoyenne(depenses);

  print("Total : $somme DT");
  print("Maximum : $maximum DT");
  print("Moyenne : $moyenne DT");

  if (somme <= 50) {
    print("Conseil : budget maîtrisé.");
  } else if (somme <= 100) {
    print("Conseil : budget à surveiller.");
  } else {
    print("Conseil : budget élevé.");
  }
}
