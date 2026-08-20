void main(){
  List <int> nombres =  [3, 9, 12, 15, 18, 21, 24, 27, 30]; 
  int somme = 0;
  for (int nombre in nombres){
    if (nombre % 3 == 0){
      print("$nombre est un multiple de 3");
    }else{
      print("$nombre n'est pas un multiple de 3");
    }
    switch(nombre){
      case < 15:
        print("Categorie: Faible");
        break;
      case >= 15 && <= 25:
        print("Categorie: Moyen");
        break;
      default:
      print("Categorie: Eleve");
    if (nombre % 3 ==0 && nombre > 15){
      somme += nombre;
    }

    }
  }
  print("Somme des multiples de 3 superieurs a 15: $somme");
  
  
}