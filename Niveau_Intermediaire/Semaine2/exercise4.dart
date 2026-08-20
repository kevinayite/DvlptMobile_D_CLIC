void main(){
  List <String> etudiants =  ["Alice", "Bob", "Charlie", "David", "Eve"];
  print("Affichage en majuscules");
  for (String nom in etudiants){
    print(nom.toUpperCase());
  }
  print("Affichage en miniscules");
  for (String nom in etudiants){
    print(nom.toLowerCase());
  }


  if (etudiants.contains("Alice")){
    print("Alice est presente");
  }else{
    print("Alice est absente");
  }

  if (etudiants.isEmpty){
    print("Liste vide");
  }else{
    print("Liste non vide");
  }


}