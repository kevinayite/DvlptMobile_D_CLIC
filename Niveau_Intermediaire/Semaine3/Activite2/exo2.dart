// Élément de réponse 
Future<double> fetchMoyenne(int etudiantId) { 
return Future.delayed( 
Duration(seconds: 1), 
() => 16, 
); 
} 
void main() { 
fetchMoyenne(42).then((moy) => print('Moyenne : $moy/20')); 
} 