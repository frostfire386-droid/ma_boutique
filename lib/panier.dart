class PanierItem {
  final String titre;
  final num prix;
  final String image;
  int quantite;

  PanierItem({
    required this.titre,
    required this.prix,
    required this.image,
    required this.quantite,
  });
}

final List<PanierItem> panier = [];

void ajouterAuPanier({
  required String titre,
  required num prix,
  required String image,
  required int quantite,
}) {
  final index = panier.indexWhere((item) => item.titre == titre);
  if (index != -1) {
    panier[index].quantite += quantite;
  } else {
    panier.add(
      PanierItem(
        titre: titre,
        prix: prix,
        image: image,
        quantite: quantite,
      ),
    );
  }
}

num calculerTotalPanier() {
  num total = 0;
  for (final item in panier) {
    total += item.prix * item.quantite;
  }
  return total;
}
