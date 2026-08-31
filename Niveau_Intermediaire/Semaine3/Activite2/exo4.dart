Future<String> fetchNomEtudiant(int id) async { 
await Future.delayed(Duration(seconds: 2)); 
return 'Etudiant #$id : Alex Guomet'; 
} 
Future<double> fetchMoyenne(int id) async { 
await Future.delayed(Duration(seconds: 1)); 
return 15.5; 
}


Future<void> chargerProfil(int id) async { 
print('Chargement du profil $id...'); 
String nom = await fetchNomEtudiant(id); 
double moyenne = await fetchMoyenne(id); 
print('Profil chargé : $nom — Moyenne : $moyenne/20'); 
} 
Future<void> main() async { 
await chargerProfil(42); 
}
