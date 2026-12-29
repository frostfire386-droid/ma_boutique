import 'package:flutter/material.dart';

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
final ValueNotifier<int> panierCount = ValueNotifier<int>(0);

void _majCompteur() {
  int total = 0;
  for (final item in panier) {
    total += item.quantite;
  }
  panierCount.value = total;
}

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
  _majCompteur();
}

void supprimerDuPanier(int index) {
  panier.removeAt(index);
  _majCompteur();
}

void viderPanier() {
  panier.clear();
  _majCompteur();
}

num calculerTotalPanier() {
  num total = 0;
  for (final item in panier) {
    total += item.prix * item.quantite;
  }
  return total;
}
