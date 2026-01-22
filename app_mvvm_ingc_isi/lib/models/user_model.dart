class UserModel {
  final int _identifiant;
  String _prenomNom;
  String _nomUtilisateur;
  String _emailUtilisateur;

  UserModel({
    required int identifiant,
    required String prenomNom,
    required String nomUtilisateur, 
    required String emailUtilisateur,
  }): _identifiant = identifiant,
  _prenomNom = prenomNom,
  _nomUtilisateur = nomUtilisateur,
  _emailUtilisateur = emailUtilisateur {
    //règles métier
    _validationIdentifiant(_identifiant);
    _validationPrenomNom(_prenomNom);
    _validationNomUtilisateur(_nomUtilisateur);
    _validationEmailUtilisateur(_emailUtilisateur);
  }

  // Régles métier privées
  _validationIdentifiant(int identifiant){
    if (identifiant < 0){
      throw Exception("Identifiant ne peut pas etre inferieur a 0");
    }
  }
  _validationPrenomNom(String prenomNom){
    if  (prenomNom.trim().isEmpty){
      throw Exception("Le prenom et le nom ne doivent pas etre vide");
    }
  }
  _validationNomUtilisateur(String nomUtilisateur){
    if (nomUtilisateur.trim().contains(' ')){
      throw Exception("le nom d'utilisateur ne doit pas contenir d'espace");
    }
  }

  _validationEmailUtilisateur(String emailUtilisateur){
    if(!emailUtilisateur.trim().contains("@")){
      throw Exception("l'adresse mail doit contenir  l'@");
    }
  }

  // Les getters 
  int get  identifiant => _identifiant;
  String get prenomNom => _prenomNom;
  String get nomUtilisateur => _nomUtilisateur;
  String get emailUtilisateur => _emailUtilisateur;

  // les methodes metiers
  void changerPrenomNom(String nouveauPrenomNom){
    _validationPrenomNom(nouveauPrenomNom);
    _prenomNom = nouveauPrenomNom;
  }
  void changerNomUtilisateur(String nouveauNomUtilisateur){
    _validationNomUtilisateur( nouveauNomUtilisateur);
    _nomUtilisateur = nouveauNomUtilisateur;
  }
  void changerEmailUtilisateur(String nouveauEmailUtilisateur){
    _validationEmailUtilisateur(nouveauEmailUtilisateur);
    _emailUtilisateur = nouveauEmailUtilisateur;
  }
}