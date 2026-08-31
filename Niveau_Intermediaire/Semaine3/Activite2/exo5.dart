Future<String> fetchDonnees(int id) async { 
await Future.delayed(Duration(seconds: 1)); 
if (id <= 0) { 
throw Exception('ID invalide : $id'); 
} 
if (id > 100) { 
throw Exception('Etudiant $id introuvable'); 
} 
return 'Données de l’étudiant $id'; 
} 
Future<void> main() async { 
try { 
String data = await fetchDonnees(42); 
print('Succès : $data'); 
} catch (e) { 
print('Erreur : $e'); 
} finally { 
print('Opération terminée'); 
} 

// Élément de réponse : ajouter un cas introuvable 
try { 
String data = await fetchDonnees(150); 
print('Succès : $data'); 
} catch (e) { 
if (e.toString().contains('introuvable')) { 
print('Cet étudiant n’existe pas dans la base de données.'); 
} else { 
print('Erreur inattendue : $e'); 
} 
} finally { 
print('Opération terminée'); 
}
} 