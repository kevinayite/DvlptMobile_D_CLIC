import 'dart:io';
void main(){
  print("Bienvenue dans l’application de calcul d'IMC !");
  stdout.write("Entrez votre poids en kg : ");
  double poids = double.parse(stdin.readLineSync()!); // Le symbole ! indique que l’on suppose que la valeur lue n’est pas null.
  stdout.write("Entrez votre taille en metres : ");
  double taille = double.parse(stdin.readLineSync()!);
  double imc = poids / (taille * taille);
  String diagnostic = "";
  switch(imc){
    case <18.5:
      diagnostic = "Sous-poids" ;
      break;
     case >= 18.5 && < 25:
      diagnostic = "Poids normal";
      break;
    case >= 25 && < 30:
      diagnostic = "surpoids";
      break;
    default:
      diagnostic = "Obesiste";
      break;
  }
  print("Votre IMC est : ${imc.toStringAsFixed(2)}"); // 2 digits after the dot
  print("Diagnostic : $diagnostic");
}