Future<void> main() async { 
print('1. Début du programme'); 
Future.delayed(Duration(seconds: 2), () { 
print('3. Opération terminée (2 secondes plus tard)'); 
}); 
print('2. Fin du programme (exécuté avant la fin de l’opération)'); 
} 