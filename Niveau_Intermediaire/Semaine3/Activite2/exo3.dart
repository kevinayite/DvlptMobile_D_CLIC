Future<String> fetchNomEtudiant(int id) async { 
await Future.delayed(Duration(seconds: 2)); 
return 'Etudiant #$id : Alex Guomet'; 
} 
Future<double> fetchMoyenne(int id) async { 
await Future.delayed(Duration(seconds: 1)); 
return 15.5; 
} 
Future<void> main() async { 
print('Début'); 
String nom = await fetchNomEtudiant(42); 
print('Nom : $nom'); 
double moyenne = await fetchMoyenne(42); 
print('Moyenne : $moyenne/20'); 
print('Fin'); 
} 