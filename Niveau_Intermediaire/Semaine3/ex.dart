Future<String> fetchUserData() { 
print('Début de la récupération des données utilisateur...'); 
return Future.delayed(const Duration(seconds: 3), () { 
print('Données utilisateur récupérées.'); 
return '{"name": "Alice", "age": 30}'; 
}); 
} 
// Cette fonction est asynchrone et utilise await 
void printUserData() async { 
print('Appel de printUserData...'); 
// Mettre en pause l'exécution ici jusqu'à ce que fetchUserData 
soit terminé 
// Pendant ce temps, l'UI peut continuer à se mettre à jour 
String userData = await fetchUserData(); 
// Cette ligne ne sera exécutée qu'après que fetchUserData soit 
complété 
print('Données reçues (dans printUserData) : $userData'); 
print('Fin de printUserData.'); 
} 
// Pour lancer l'exemple (par exemple dans main() ou un bouton 
onPressed) 
void main() { 
print('Début du programme.'); 
printUserData(); // Appel de la fonction asynchrone 
print('Programme continue après avoir appelé printUserData (qui 
s\'exécute en arrière-plan).'); 
// Le programme principal peut faire d'autres choses pendant 
que fetchUserData attend 
} 
/* 
Sortie possible (l'ordre exact peut varier légèrement pour les 
deux dernières lignes): 
Début du programme. 
Appel de printUserData... 
Début de la récupération des données utilisateur... 
Programme continue après avoir appelé printUserData (qui 
s'exécute en arrière-plan). 
(Pause de 3 secondes pendant que l'UI est réactive) 
Données utilisateur récupérées. 
Données reçues (dans printUserData) : {"name": "Alice", "age": 
30} 
Fin de printUserData. 
*/ 