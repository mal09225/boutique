# TD Flutter – Application Boutique

## Informations des étudiants

- **Nom et Prénoms :**
  - KOUAME MARC AUREL YOAN
  - FOFANA ROXANE
- **Filière :** MIAGE
- **Groupe :** Groupe 2
- **Email de rendu :** `r4gamia@gmail.com`
- **Lien GitHub :** _À compléter avec l'URL du dépôt GitHub_

---

## Présentation du travail réalisé (Étapes 1 à 5)

Application Flutter consommant l'API REST `https://fakestoreapi.com/products` :

- **Modèle (`lib/models/product.dart`) :** classe immuable `Product` avec désérialisation JSON sécurisée (`Product.fromJson`).
- **Service (`lib/services/product_api.dart`) :** classe `ProductApi` utilisant `package:http/http.dart` avec client injectable (`http.Client?`) et timeout de 10 secondes.
- **Interface (`lib/screens/product_list_screen.dart` & `lib/main.dart`) :** écran `ProductListScreen` avec `FutureBuilder<List<Product>>` initialisé dans `initState()`, affichant un indicateur de chargement, les erreurs éventuelles, puis la liste des produits (`ListView.builder`).
- **Tests (`test/widget_test.dart`) :** tests unitaires (`Product.fromJson`, `ProductApi.fetchAll` via `MockClient`) et test widget (`BoutiqueApp`).
