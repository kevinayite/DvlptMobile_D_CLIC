Stream<double> streamNotes (List<double> notes) async*{
  for (var note in notes){
    await Future.delayed(Duration(milliseconds: 500));
    yield note;
  }
}
Future<void> main() async{
  var notes = [12.5, 15.0, 9.0, 17.5, 14.0];
  double somme = 0;
  int count = 0;

  await for (var note in streamNotes(notes)){
    count ++;
    somme += note;
    double moyenne = somme / count;
    print("Note $count: $note/20 (moyenne courante: ${moyenne.toStringAsFixed(1)})");
  }
  print("Moyenne finale: ${(somme / count).toStringAsFixed(2)}/20");
}