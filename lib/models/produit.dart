class Produit {
  final String id;
  final String nom;
  final int quantite;
  final double prix;
  final String categorie;
  bool estAchete;

  Produit({
    required this.id,
    required this.nom,
    required this.quantite,
    required this.prix,
    required this.categorie,
    this.estAchete = false,
  });

  double get total => prix * quantite;

  Produit copyWith({
    String? id,
    String? nom,
    int? quantite,
    double? prix,
    String? categorie,
    bool? estAchete,
  }) {
    return Produit(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      quantite: quantite ?? this.quantite,
      prix: prix ?? this.prix,
      categorie: categorie ?? this.categorie,
      estAchete: estAchete ?? this.estAchete,
    );
  }
}