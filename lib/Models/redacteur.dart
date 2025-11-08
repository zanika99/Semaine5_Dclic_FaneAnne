class Redacteur {
  int? id;
  final String prenom;
  final String nom;
  final String email;
//premier constructeur
  Redacteur({
    this.id,
    required this.prenom,
    required this.nom,
    required this.email,
  });
//constructeur sans l'attribut id
  Redacteur.SansId({
    required this.prenom,
    required this.nom,
    required this.email,
  });
//convertir en MAp
  Map<String, dynamic> toMap() {
    return {'id': id, 'prenom': prenom, 'nom': nom, 'email': email};
  }
//recréer un redacteur à partir d'un MAp existant
  factory Redacteur.fromMap(Map<String, dynamic> map) {
    return Redacteur(
      id: map['id'],
      prenom: map['prenom'],
      nom: map['nom'],
      email: map['email'],
    );
  }
}
