void main(){
  List <int> myList = [5, 10, 15, 20, 25];
  int somme = myList.reduce((valeurPrecedente, element) =>
  valeurPrecedente + element);
  int maximum = myList.reduce((valeurPrecedente, element) => 
  valeurPrecedente > element ? valeurPrecedente : element);

  // valeurPrecedente > element
  //   ? valeurPrecedente; this is return 
  //   : element; else statement
// If valeurPrecedente is greater than element, 
// return valeurPrecedente; otherwise, return element.

  double valeurMoyenne = somme / myList.length;

  print("La somme totale est de $somme");
  print("Le plus grand nombre est de $maximum");
  print("La valeur moyenne est de $valeurMoyenne" );
}