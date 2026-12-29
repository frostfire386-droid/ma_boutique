import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  String lang = 'fr';

  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('darkMode') ?? false;
    themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    lang = prefs.getString('lang') ?? 'fr';
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    themeMode =
        themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', themeMode == ThemeMode.dark);
    notifyListeners();
  }

  Future<void> toggleLang() async {
    lang = lang == 'fr' ? 'en' : 'fr';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', lang);
    notifyListeners();
  }

  String t(String key) {
    final map = _translations[lang] ?? _translations['fr']!;
    return map[key] ?? key;
  }
}

final AppSettings appSettings = AppSettings();

class AppSettingsProvider extends InheritedNotifier<AppSettings> {
  const AppSettingsProvider({
    super.key,
    required AppSettings notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AppSettings of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AppSettingsProvider>()!
        .notifier!;
  }
}

const Map<String, Map<String, String>> _translations = {
  'fr': {
    'app_title': 'Ma Boutique',
    'login': 'Connexion',
    'login_subtitle': 'Connectez-vous pour continuer',
    'username': "Email ou nom d'utilisateur",
    'password': 'Mot de passe',
    'confirm_password': 'Confirmer le mot de passe',
    'sign_in': 'Se connecter',
    'create_account': 'Créer un compte',
    'register': 'Inscription',
    'create_the_account': 'Créer le compte',
    'fill_all': 'Remplissez tous les champs',
    'passwords_no_match': 'Les mots de passe ne correspondent pas',
    'account_exists': 'Ce compte existe déjà',
    'account_created': 'Compte créé avec succès !',
    'invalid_credentials': 'Email ou mot de passe incorrect',
    'hello': 'Bonjour',
    'discover': 'Découvrez nos produits',
    'see_products': 'Voir les produits',
    'home': 'Accueil',
    'products': 'Produits',
    'cart': 'Panier',
    'about': 'À propos',
    'logout': 'Déconnexion',
    'dark_mode': 'Mode sombre',
    'language': 'Langue : Français',
    'search_hint': 'Rechercher un produit...',
    'error': 'Erreur',
    'product': 'Produit',
    'stock': 'Stock',
    'total': 'Total',
    'add_to_cart': 'Ajouter au panier',
    'buy_now': 'Acheter maintenant',
    'added_to_cart': 'ajouté(s) au panier',
    'empty_cart': 'Votre panier est vide',
    'clear_cart': 'Vider le panier',
    'order_pay': 'Commander et payer',
    'confirm_payment': 'Confirmer le paiement',
    'total_to_pay': 'Montant total à payer',
    'cancel': 'Annuler',
    'pay': 'Payer',
    'payment_success': 'Paiement effectué avec succès !',
    'group': 'Groupe : L-GL 3A.FR',
    'user': 'Utilisateur',
    'all': 'Tous',
    'favorites': 'Favoris',
    'no_favorites': 'Aucun favori pour le moment',
    'orders': 'Commandes',
    'no_orders': 'Aucune commande passée',
    'brand': 'Marque',
    'sort': 'Trier',
    'sort_default': 'Par défaut',
    'sort_price_asc': 'Prix croissant',
    'sort_price_desc': 'Prix décroissant',
    'sort_rating': 'Meilleure note',
    'promo_code': 'Code promo (ex: PROMO10)',
    'apply': 'Appliquer',
    'promo_applied': 'Code promo appliqué (-10%)',
    'promo_invalid': 'Code promo invalide',
    'profile': 'Profil',
    'total_orders': 'Commandes passées',
    'total_favorites': 'Produits favoris',
  },
  'en': {
    'app_title': 'Ma Boutique',
    'login': 'Login',
    'login_subtitle': 'Sign in to continue',
    'username': 'Email or username',
    'password': 'Password',
    'confirm_password': 'Confirm password',
    'sign_in': 'Sign in',
    'create_account': 'Create an account',
    'register': 'Sign up',
    'create_the_account': 'Create account',
    'fill_all': 'Please fill in all fields',
    'passwords_no_match': 'Passwords do not match',
    'account_exists': 'This account already exists',
    'account_created': 'Account created successfully!',
    'invalid_credentials': 'Incorrect email or password',
    'hello': 'Hello',
    'discover': 'Discover our products',
    'see_products': 'Browse products',
    'home': 'Home',
    'products': 'Products',
    'cart': 'Cart',
    'about': 'About',
    'logout': 'Logout',
    'dark_mode': 'Dark mode',
    'language': 'Language: English',
    'search_hint': 'Search for a product...',
    'error': 'Error',
    'product': 'Product',
    'stock': 'Stock',
    'total': 'Total',
    'add_to_cart': 'Add to cart',
    'buy_now': 'Buy now',
    'added_to_cart': 'added to cart',
    'empty_cart': 'Your cart is empty',
    'clear_cart': 'Clear cart',
    'order_pay': 'Checkout & Pay',
    'confirm_payment': 'Confirm payment',
    'total_to_pay': 'Total amount to pay',
    'cancel': 'Cancel',
    'pay': 'Pay',
    'payment_success': 'Payment completed successfully!',
    'group': 'Group: L-GL 3A.FR',
    'user': 'User',
    'all': 'All',
    'favorites': 'Favorites',
    'no_favorites': 'No favorites yet',
    'orders': 'Orders',
    'no_orders': 'No orders yet',
    'brand': 'Brand',
    'sort': 'Sort',
    'sort_default': 'Default',
    'sort_price_asc': 'Price: Low to High',
    'sort_price_desc': 'Price: High to Low',
    'sort_rating': 'Top Rated',
    'promo_code': 'Promo code (e.g. PROMO10)',
    'apply': 'Apply',
    'promo_applied': 'Promo code applied (-10%)',
    'promo_invalid': 'Invalid promo code',
    'profile': 'Profile',
    'total_orders': 'Orders placed',
    'total_favorites': 'Favorite products',
  },
};
