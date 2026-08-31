class Etudiant{
    String nom;
    String prenom;
    String filiere;
    int age;
    double _moyenne = 0.0; // the variable is private

    Etudiant(this.prenom,this.nom,  this.age, this.filiere);
    Etudiant.sansFiliere(this.nom, this.prenom, this.age)
    : filiere = 'Non definie';
      // GETTER :
    // Permet de récupérer/lire la valeur de la moyenne.
    // Au lieu d'accéder directement à _moyenne,
    // on utilise e1.moyenne.
    double get moyenne => _moyenne;
     // SETTER :
    // Permet de modifier la moyenne.
    // Avant de modifier _moyenne, on vérifie que
    // la valeur est comprise entre 0 et 20.
    set moyenne(double valeur){
        if (valeur < 0 || valeur > 20){
            print("Erreur: la moyenne doit etre comprise entre 0 et 20");
            // Si la valeur est incorrecte, on arrête ici.
            // _moyenne garde donc son ancienne valeur.
            return;
        }
        _moyenne = valeur;
    }

    String get mention{
        if(_moyenne>= 16) return "Tres bien";
        if(_moyenne>= 14) return "Bien";
        if(_moyenne>= 12) return "Assez bien";
        if(_moyenne>= 10) return "Passable";
        return "Insuffisant";
    }
    void sePresenter(){
        print("Je me nomme $prenom $nom,\n"
        "j'ai $age, et je suis une formation en $filiere");
    }

    void afficherInfos(){
        print("-----Fiche Etudiant--------- ");
        print("Nom:  $nom");
        print("Prenom:  $prenom");
        print("Age: $age");
        print("Filere: $filiere");
    }

    
}


class EtudiantBoursier extends Etudiant{
  double montantBourse;
  String typeBourse;

  EtudiantBoursier(
    String nom,
    String prenom,
    int age,
    String filiere,
    this.montantBourse,
    this.typeBourse,
  ): super(nom, prenom, age, filiere); // super(...) appelle le constructeur de la classe parente. 
  @override // @override est utilisé parce que la classe EtudiantBoursier redéfinit une méthode qui existe déjà dans la classe Etudiant.
  void sePresenter(){
    print("Je suis $prenom $nom, $filiere.");
    print("Bourse: $typeBourse (${montantBourse.toStringAsFixed(2)}) €/mois)");
  }

  bool estEligibleRenouvellement(){
    return moyenne>= 12;
  }
}

void main(){
    var e1 = Etudiant('David', 'Ayite', 18, 'Robotique');
    var e2 = Etudiant('Kevin', 'Ayite', 25, 'Informatique');
    e1.sePresenter();
    e2.sePresenter();
    print('');
    e1.afficherInfos();
    var e3 = Etudiant.sansFiliere('Lea', 'Ayite', 19); 
    e3.sePresenter(); 


    e1.moyenne = 15.5; 
    e1.moyenne = 25.0;  // ne sera pas assigne, va print la phrase d'erreur
    print('Moyenne actuelle : ${e1.moyenne}'); 
    print('Mention : ${e1.mention}'); 

    var boursier = EtudiantBoursier( 
'Boucher', 'Patrick', 22, 'Médecine', 350.0, 'Mérite'); 
boursier.moyenne = 17.5; 
boursier.sePresenter(); 
print('Renouvellement : ${boursier.estEligibleRenouvellement()}'); 


var eleve1 = Etudiant('Martin', 'Lina', 20, 'Informatique'); 
var eleve2 = Etudiant.sansFiliere('Ben Ali', 'Sami', 19); 
var eleve3 = EtudiantBoursier('Durand', 'Emma', 22, 'Droit', 300.0, 'Sociale'); 
e1.moyenne = 13.5; 
e2.moyenne = 10.0; 
e3.moyenne = 16.0; 
print('${eleve1.prenom} ${eleve1.nom} : ${eleve1.moyenne}/20 - ${eleve1.mention}'); 
print('${eleve2.prenom} ${eleve2.nom} : ${eleve2.moyenne}/20 - ${eleve2.mention}'); 
eleve3.sePresenter();


}