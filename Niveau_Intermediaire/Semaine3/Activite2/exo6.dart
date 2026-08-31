Future<String> fetchNom(int id) async { 
await Future.delayed(Duration(seconds: 2)); 
return 'Alex Guomet'; 
} 
Future<double> fetchMoyenne(int id) async { 
await Future.delayed(Duration(seconds: 1)); 
return 15.5; 
} 
Future<List<String>> fetchCours(int id) async { 
await Future.delayed(Duration(seconds: 2)); 
return ['Algorithmes', 'POO', 'Réseaux']; 
} 
Future<void> main() async { 
final debut = DateTime.now(); 
var resultats = await Future.wait([ 
fetchNom(1), 
fetchMoyenne(1), 
fetchCours(1), 
]); 
final duree = DateTime.now().difference(debut).inSeconds; 
print('Chargé en $duree secondes'); 
print(resultats); 
} 