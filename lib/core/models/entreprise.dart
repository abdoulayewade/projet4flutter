class Entreprise {
  final int id;
  final String posteOccupe;
  final String nomEntreprise;
  final String adresseEntreprise;
  final String responsableEntreprise;
  final bool administrateurDeLEntreprise;

  Entreprise({
    required this.id,
    required this.posteOccupe,
    required this.nomEntreprise,
    required this.adresseEntreprise,
    required this.responsableEntreprise,
    required this.administrateurDeLEntreprise,
  });

  factory Entreprise.fromJson(Map<String, dynamic> json) {
    return Entreprise(
      id: json['id'],
      posteOccupe: json['posteOccupe'] ?? '',
      nomEntreprise: json['nomEntreprise'] ?? '',
      adresseEntreprise: json['adresseEntreprise'] ?? '',
      responsableEntreprise: json['responsableEntreprise'] ?? '',
      administrateurDeLEntreprise: json['administrateurDeLEntreprise'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'posteOccupe': posteOccupe,
      'nomEntreprise': nomEntreprise,
      'adresseEntreprise': adresseEntreprise,
      'responsableEntreprise': responsableEntreprise,
      'administrateurDeLEntreprise': administrateurDeLEntreprise,
    };
  }
}
