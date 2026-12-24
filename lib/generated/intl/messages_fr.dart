// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'fr';

  static String m0(active, total) => "${active} actives sur ${total}";

  static String m1(count) => "Interactions : ${count}";

  static String m2(count) => "Basé sur ${count} avis";

  static String m3(count) => "${count} panier";

  static String m4(count) => "${count} clics";

  static String m5(price) => "Prix actuel : ${price}";

  static String m6(count) => "Il y a ${count} jours";

  static String m7(value) => "Pourcentage de remise : ${value}%";

  static String m8(date) => "Terminée le : ${date}";

  static String m9(date) => "Expire le : ${date}";

  static String m10(message) => "Échec du chargement des articles : ${message}";

  static String m11(count) => "${count} fav";

  static String m12(feature) =>
      "Votre abonnement Pro a expiré. Renouvelez votre forfait pour débloquer ${feature} à nouveau.";

  static String m13(date, feature) =>
      "Votre abonnement Pro a expiré le ${date}. Renouvelez votre forfait pour débloquer ${feature} à nouveau.";

  static String m14(date, limit, feature) =>
      "Votre abonnement Pro a expiré le ${date} et votre restaurant dépasse la limite gratuite (${limit}). Renouvelez pour ajouter plus de ${feature}.";

  static String m15(limit, feature) =>
      "Vous avez atteint la limite du plan gratuit (${limit}) pour ${feature}. Passez à Pro pour des limites supérieures.";

  static String m16(feature) =>
      "Abonnez-vous à RestoQR Pro pour débloquer ${feature} et développer votre restaurant.";

  static String m17(feature) =>
      "Votre abonnement est suspendu suite à un échec de paiement. Mettez à jour votre mode de paiement dans Google Play ou renouvelez pour restaurer ${feature}.";

  static String m18(feature) => "${feature} est une fonctionnalité Pro";

  static String m19(date) =>
      "Toutes les fonctionnalités Pro sont gratuites pendant le lancement jusqu\'au ${date} !";

  static String m20(count) => "Il y a ${count} h";

  static String m21(count) => "${count} éléments";

  static String m22(index) => "Ingrédient ${index}";

  static String m23(count) => "${count} ingrédients";

  static String m24(count) => "${count} clics";

  static String m25(count) => "${count} vues";

  static String m26(count) => "${count} articles";

  static String m27(count) => "Il y a ${count} min";

  static String m28(max) => "sur ${max}";

  static String m29(date) => "Expiré le ${date}";

  static String m30(date) => "Expire le ${date}";

  static String m31(date) => "Accès Pro gratuit jusqu\'au ${date}";

  static String m32(date) => "Renouvellement le ${date}";

  static String m33(date) => "Fin de l\'essai le ${date}";

  static String m34(count) => "${count} clics au total";

  static String m35(version) => "RestoQR ${version}";

  static String m36(count) => "${count} vues";

  static String m37(visible, total) => "${visible} visibles sur ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "SelectDateAndTime": MessageLookupByLibrary.simpleMessage(
      "Sélectionner la date et l\'heure",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Compte"),
    "accountCreated": MessageLookupByLibrary.simpleMessage("Compte créé !"),
    "accountCreatedDescription": MessageLookupByLibrary.simpleMessage(
      "Bienvenue ! Vous êtes maintenant prêt à créer et gérer les menus numériques de votre restaurant.",
    ),
    "accountInfo": MessageLookupByLibrary.simpleMessage(
      "Informations du compte",
    ),
    "accountNotFound": MessageLookupByLibrary.simpleMessage(
      "Aucun compte trouvé avec cet e-mail.",
    ),
    "accountSecurity": MessageLookupByLibrary.simpleMessage(
      "Sécurité du compte",
    ),
    "accountSettings": MessageLookupByLibrary.simpleMessage(
      "Paramètres du compte",
    ),
    "accountSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Gérez votre profil, vos notifications et vos préférences",
    ),
    "actionButton": MessageLookupByLibrary.simpleMessage("Bouton d\'action"),
    "actions": MessageLookupByLibrary.simpleMessage("Actions"),
    "active": MessageLookupByLibrary.simpleMessage("Actif"),
    "activeBanners": MessageLookupByLibrary.simpleMessage("Bannières actives"),
    "activeBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Performances de vos bannières promotionnelles actives",
    ),
    "activeOfTotal": m0,
    "activityNotifications": MessageLookupByLibrary.simpleMessage(
      "Notifications d\'activité",
    ),
    "addAtLeastOneItem": MessageLookupByLibrary.simpleMessage(
      "Veuillez ajouter au moins un article",
    ),
    "addBanner": MessageLookupByLibrary.simpleMessage("Ajouter une bannière"),
    "addCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Ajoutez des catégories pour créer votre menu et organiser vos articles",
    ),
    "addCategory": MessageLookupByLibrary.simpleMessage(
      "Ajouter une catégorie",
    ),
    "addIngredient": MessageLookupByLibrary.simpleMessage(
      "Ajouter un ingrédient",
    ),
    "addIngredients": MessageLookupByLibrary.simpleMessage(
      "Ajouter des ingrédients",
    ),
    "addItem": MessageLookupByLibrary.simpleMessage("Ajouter un article"),
    "addItems": MessageLookupByLibrary.simpleMessage("Ajouter des articles"),
    "addNewBanner": MessageLookupByLibrary.simpleMessage(
      "Ajouter une bannière",
    ),
    "addNewItem": MessageLookupByLibrary.simpleMessage("Ajouter un article"),
    "addNewOffer": MessageLookupByLibrary.simpleMessage("Ajouter une offre"),
    "addOffersDescription": MessageLookupByLibrary.simpleMessage(
      "Ajoutez des offres à votre menu et faites-en la promotion auprès de vos clients",
    ),
    "addRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Ajoutez une brève description de votre restaurant",
    ),
    "addRestaurantDetails": MessageLookupByLibrary.simpleMessage(
      "Ajoutez les informations de votre restaurant pour que les clients puissent le trouver.",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("Ajouts au panier"),
    "adjustCardCorners": MessageLookupByLibrary.simpleMessage(
      "Ajustez l\'arrondi des coins de vos cartes d\'articles",
    ),
    "all": MessageLookupByLibrary.simpleMessage("Tous"),
    "allTime": MessageLookupByLibrary.simpleMessage("Tout"),
    "analyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Détails Analytiques",
    ),
    "analyticsOverview": MessageLookupByLibrary.simpleMessage(
      "Aperçu Analytique",
    ),
    "analyticsOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Vue rapide des visites du menu, interactions et compteurs du catalogue",
    ),
    "anonymousCustomer": MessageLookupByLibrary.simpleMessage("Client"),
    "appCrashDescription": MessageLookupByLibrary.simpleMessage(
      "Nous rencontrons des difficultés pour afficher cette page. Notre équipe technique a été informée et travaille dessus.",
    ),
    "appCrashTitle": MessageLookupByLibrary.simpleMessage(
      "Désolé, une erreur s\'est produite",
    ),
    "appUnderMaintenance": MessageLookupByLibrary.simpleMessage(
      "Application en maintenance",
    ),
    "appUnderMaintenanceDescription": MessageLookupByLibrary.simpleMessage(
      "Nous mettons actuellement l\'application à jour pour vous offrir une expérience plus rapide et plus fluide. Merci pour votre patience — nous serons très bientôt de retour !",
    ),
    "applyDiscount": MessageLookupByLibrary.simpleMessage(
      "Appliquer une remise",
    ),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "Au moins 8 caractères",
    ),
    "atLeastOneLowercase": MessageLookupByLibrary.simpleMessage(
      "Au moins une lettre minuscule (a-z)",
    ),
    "atLeastOneNumber": MessageLookupByLibrary.simpleMessage(
      "Au moins un chiffre",
    ),
    "atLeastOneSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "Au moins un caractère spécial",
    ),
    "atLeastOneUppercase": MessageLookupByLibrary.simpleMessage(
      "Au moins une lettre majuscule (A-Z)",
    ),
    "authenticationError": MessageLookupByLibrary.simpleMessage(
      "Erreur d\'authentification",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Disponibilité"),
    "availablePlans": MessageLookupByLibrary.simpleMessage(
      "Forfaits disponibles",
    ),
    "backgroundColor": MessageLookupByLibrary.simpleMessage(
      "Couleur d\'arrière-plan",
    ),
    "backgroundColorPreview": MessageLookupByLibrary.simpleMessage(
      "Aperçu de la couleur d\'arrière-plan",
    ),
    "backgroundColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Découvrez l\'apparence de la couleur choisie comme arrière-plan de page",
    ),
    "backgroundProcessTimeout": MessageLookupByLibrary.simpleMessage(
      "Le processus en arrière-plan a mis trop de temps. Veuillez réessayer.",
    ),
    "bannerAdded": MessageLookupByLibrary.simpleMessage("Bannière ajoutée"),
    "bannerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Votre bannière a été ajoutée avec succès.",
    ),
    "bannerClicks": MessageLookupByLibrary.simpleMessage("Clics bannières"),
    "bannerDeleted": MessageLookupByLibrary.simpleMessage("Bannière supprimée"),
    "bannerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Votre bannière a été supprimée avec succès.",
    ),
    "bannerExpirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Date d\'expiration (facultatif)",
    ),
    "bannerInteractions": m1,
    "bannerPerformance": MessageLookupByLibrary.simpleMessage(
      "Performance des bannières",
    ),
    "bannerToggled": MessageLookupByLibrary.simpleMessage(
      "Statut de la bannière modifié",
    ),
    "bannerToggledDescription": MessageLookupByLibrary.simpleMessage(
      "Le statut de votre bannière a été mis à jour avec succès.",
    ),
    "bannerUpdated": MessageLookupByLibrary.simpleMessage(
      "Bannière mise à jour",
    ),
    "bannerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Votre bannière a été mise à jour avec succès.",
    ),
    "basedOnReviews": m2,
    "bestValue": MessageLookupByLibrary.simpleMessage("Meilleure offre"),
    "billingError": MessageLookupByLibrary.simpleMessage(
      "Erreur de facturation",
    ),
    "billingUnavailable": MessageLookupByLibrary.simpleMessage(
      "Google Play Billing n\'est pas disponible sur cet appareil pour le moment.",
    ),
    "brandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Couleur principale de la marque",
    ),
    "buildYourMenu": MessageLookupByLibrary.simpleMessage("Créer votre menu"),
    "buildYourMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Transformez votre menu en une expérience numérique remarquable",
    ),
    "business": MessageLookupByLibrary.simpleMessage("Entreprise"),
    "businessDetails": MessageLookupByLibrary.simpleMessage(
      "Détails de l\'entreprise",
    ),
    "businessDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Mettez à jour les informations de votre restaurant",
    ),
    "businessEmail": MessageLookupByLibrary.simpleMessage(
      "E-mail professionnel",
    ),
    "businessInfo": MessageLookupByLibrary.simpleMessage(
      "Informations de l\'entreprise",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "cardElevation": MessageLookupByLibrary.simpleMessage(
      "Élévation de la carte",
    ),
    "cardRadius": MessageLookupByLibrary.simpleMessage("Rayon de la carte"),
    "cardRadiusPreview": MessageLookupByLibrary.simpleMessage(
      "Aperçu du rayon des cartes",
    ),
    "cardRadiusPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Découvrez l\'apparence de vos cartes d\'articles avec les paramètres sélectionnés",
    ),
    "cardsRadius": MessageLookupByLibrary.simpleMessage("Rayon des cartes"),
    "cartShortLabel": m3,
    "catalogOverview": MessageLookupByLibrary.simpleMessage(
      "Restaurant & catalogue",
    ),
    "catalogOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Compteurs en direct des catégories, plats, offres et bannières",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Catégories"),
    "categoryAdded": MessageLookupByLibrary.simpleMessage("Catégorie ajoutée"),
    "categoryAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Catégorie ajoutée à votre menu",
    ),
    "categoryDeleted": MessageLookupByLibrary.simpleMessage(
      "Catégorie supprimée",
    ),
    "categoryDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Catégorie supprimée de votre menu",
    ),
    "categoryDetails": MessageLookupByLibrary.simpleMessage(
      "Détails de la catégorie",
    ),
    "categoryDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Gardez les noms courts et descriptifs, par exemple Pizza, Salades",
    ),
    "categoryFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la catégorie",
    ),
    "categoryHiddenStatusDescription": MessageLookupByLibrary.simpleMessage(
      "La catégorie est maintenant masquée de votre menu",
    ),
    "categoryImage": MessageLookupByLibrary.simpleMessage(
      "Image de la catégorie",
    ),
    "categoryImageDescription": MessageLookupByLibrary.simpleMessage(
      "Une photo de haute qualité aide les clients à reconnaître cette catégorie",
    ),
    "categoryInfo": MessageLookupByLibrary.simpleMessage(
      "Les catégories aident les clients à parcourir votre menu. Nous recommandons de garder les noms courts et d\'utiliser des photos de haute qualité.",
    ),
    "categoryItems": MessageLookupByLibrary.simpleMessage(
      "Articles de la catégorie",
    ),
    "categoryLiveStatusDescription": MessageLookupByLibrary.simpleMessage(
      "La catégorie est maintenant visible sur votre menu",
    ),
    "categoryName": MessageLookupByLibrary.simpleMessage("Nom de la catégorie"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "ex. Pizza, Pâtes, etc.",
    ),
    "categoryToggled": MessageLookupByLibrary.simpleMessage(
      "Statut de la catégorie modifié",
    ),
    "categoryUpdated": MessageLookupByLibrary.simpleMessage(
      "Catégorie mise à jour",
    ),
    "categoryUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Catégorie mise à jour dans votre menu",
    ),
    "categoryVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Contrôlez la visibilité de cette catégorie pour les clients",
    ),
    "change": MessageLookupByLibrary.simpleMessage("Modifier"),
    "changePassword": MessageLookupByLibrary.simpleMessage(
      "Modifier le mot de passe",
    ),
    "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre nouveau mot de passe en respectant les critères de sécurité suivants",
    ),
    "changePasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Vérifiez votre e-mail par code pour définir un nouveau mot de passe",
    ),
    "checkInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Veuillez vérifier votre connexion Internet.",
    ),
    "chooseBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Choisissez la couleur d\'arrière-plan des pages de votre site",
    ),
    "choosePlanDescription": MessageLookupByLibrary.simpleMessage(
      "Débloquez tous les outils RestoQR Pro pour votre restaurant",
    ),
    "choosePrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Choisissez la couleur principale de votre marque",
    ),
    "chooseTypography": MessageLookupByLibrary.simpleMessage(
      "Choisissez la typographie qui correspond au style de votre restaurant",
    ),
    "clicks": m4,
    "closeTime": MessageLookupByLibrary.simpleMessage("Heure de fermeture"),
    "closeTimeRequired": MessageLookupByLibrary.simpleMessage(
      "L\'heure de fermeture est requise",
    ),
    "closeTimeSameAsOpen": MessageLookupByLibrary.simpleMessage(
      "L\'heure de fermeture doit différer de l\'ouverture",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Terminé"),
    "components": MessageLookupByLibrary.simpleMessage("Composants"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "Confirmer le mot de passe",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage(
      "Erreur de connexion",
    ),
    "controlShadowDepth": MessageLookupByLibrary.simpleMessage(
      "Contrôlez la profondeur de l\'ombre sous la carte",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(" Créer un compte"),
    "createLoginCredentials": MessageLookupByLibrary.simpleMessage(
      "Créez vos identifiants de connexion pour gérer le menu de votre restaurant.",
    ),
    "currentLocation": MessageLookupByLibrary.simpleMessage(
      "Position actuelle",
    ),
    "currentPlan": MessageLookupByLibrary.simpleMessage("Forfait actuel"),
    "currentPlanBadge": MessageLookupByLibrary.simpleMessage("Actuel"),
    "currentPrice": m5,
    "currentSelection": MessageLookupByLibrary.simpleMessage(
      "Sélection actuelle",
    ),
    "customPeriod": MessageLookupByLibrary.simpleMessage("Personnalisé"),
    "customerReviews": MessageLookupByLibrary.simpleMessage("Avis clients"),
    "customizeBrandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Personnalisez la couleur principale de votre marque",
    ),
    "customizeCardRadius": MessageLookupByLibrary.simpleMessage(
      "Personnalisez l\'arrondi de vos cartes d\'articles",
    ),
    "customizeWebsiteBackground": MessageLookupByLibrary.simpleMessage(
      "Personnalisez la couleur d\'arrière-plan de votre site",
    ),
    "customizeWebsiteFont": MessageLookupByLibrary.simpleMessage(
      "Personnalisez le style de police de votre site",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("Mode sombre"),
    "darkModeDescription": MessageLookupByLibrary.simpleMessage(
      "Activez le thème sombre pour un meilleur rendu",
    ),
    "dataDrivenDecisions": MessageLookupByLibrary.simpleMessage(
      "Des décisions fondées sur les données",
    ),
    "dataDrivenDecisionsDescription": MessageLookupByLibrary.simpleMessage(
      "Comprenez les envies de vos clients. Suivez les consultations du menu et les articles populaires pour maximiser vos revenus",
    ),
    "dataError": MessageLookupByLibrary.simpleMessage("Erreur de données"),
    "daysAgo": m6,
    "defaultLanguage": MessageLookupByLibrary.simpleMessage("Par défaut"),
    "delete": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "deleteBanner": MessageLookupByLibrary.simpleMessage(
      "Supprimer la bannière",
    ),
    "deleteBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment supprimer cette bannière ?",
    ),
    "deleteExpiredBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment supprimer définitivement cette bannière expirée ?",
    ),
    "deleteItem": MessageLookupByLibrary.simpleMessage("Supprimer l\'article"),
    "deleteItemConfirmation": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment supprimer cet article ? \nCette action est irréversible.",
    ),
    "deleteOffer": MessageLookupByLibrary.simpleMessage("Supprimer l\'offre"),
    "deleteOfferConfirmation": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment supprimer cette offre ? \nCette action est irréversible.",
    ),
    "deleteOfferConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "Supprimer l\'offre",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Description"),
    "descriptionHint": MessageLookupByLibrary.simpleMessage(
      "Décrivez les ingrédients, les allergènes ou la préparation...",
    ),
    "descriptionOptional": MessageLookupByLibrary.simpleMessage(
      "Description (facultatif)",
    ),
    "differentPrice": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir un prix différent",
    ),
    "discountLessThanOriginal": MessageLookupByLibrary.simpleMessage(
      "Le prix remisé doit être inférieur au prix d\'origine",
    ),
    "discountPercentage": m7,
    "discountedPrice": MessageLookupByLibrary.simpleMessage("Prix remisé"),
    "discountedPriceHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nouveau prix (ex. 19.99)",
    ),
    "displaySetting": MessageLookupByLibrary.simpleMessage(
      "Paramètre d\'affichage",
    ),
    "dynamicContentDescription": MessageLookupByLibrary.simpleMessage(
      "Faites participer vos clients grâce à du contenu dynamique",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Modifier"),
    "editBanner": MessageLookupByLibrary.simpleMessage("Modifier la bannière"),
    "editCategory": MessageLookupByLibrary.simpleMessage(
      "Modifier la catégorie",
    ),
    "editItem": MessageLookupByLibrary.simpleMessage("Modifier l\'article"),
    "editItemDetails": MessageLookupByLibrary.simpleMessage(
      "Modifier les détails de l\'article",
    ),
    "editOffer": MessageLookupByLibrary.simpleMessage("Modifier l\'offre"),
    "editOfferTitle": MessageLookupByLibrary.simpleMessage("Modifier l\'offre"),
    "email": MessageLookupByLibrary.simpleMessage("E-mail"),
    "emailAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "Un compte associé à cet e-mail existe déjà.",
    ),
    "emailNotConfirmed": MessageLookupByLibrary.simpleMessage(
      "Veuillez vérifier votre adresse e-mail avant de vous connecter.",
    ),
    "emailNotFound": MessageLookupByLibrary.simpleMessage("E-mail introuvable"),
    "emailNotFoundDescription": MessageLookupByLibrary.simpleMessage(
      "Nous n\'avons pas trouvé votre adresse e-mail",
    ),
    "emailRequired": MessageLookupByLibrary.simpleMessage("E-mail requis"),
    "enableShadow": MessageLookupByLibrary.simpleMessage("Activer l\'ombre"),
    "endDate": MessageLookupByLibrary.simpleMessage("Date de fin"),
    "ended": m8,
    "enterCategoryName": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir le nom de la catégorie",
    ),
    "enterCountryNameOrCode": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nom ou le code du pays",
    ),
    "enterDescription": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir la description",
    ),
    "enterDiscountedPrice": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir un prix remisé",
    ),
    "enterItemName": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir le nom de l\'article",
    ),
    "enterOfferName": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir le nom de l\'offre",
    ),
    "enterPrice": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir le prix",
    ),
    "enterRestaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Saisissez l\'adresse de votre restaurant",
    ),
    "enterRestaurantName": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nom de votre restaurant",
    ),
    "enterVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Saisissez le code de vérification",
    ),
    "enterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre e-mail",
    ),
    "enterYourFullName": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre nom complet",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre mot de passe",
    ),
    "enterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre numéro de téléphone",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Erreur"),
    "errorLoadingBanners": MessageLookupByLibrary.simpleMessage(
      "Erreur lors du chargement des bannières",
    ),
    "errorLoadingTopItems": MessageLookupByLibrary.simpleMessage(
      "Échec du chargement des articles les plus consultés",
    ),
    "eventsBreakdown": MessageLookupByLibrary.simpleMessage(
      "Détail des événements",
    ),
    "eventsBreakdownDescription": MessageLookupByLibrary.simpleMessage(
      "Interactions clients enregistrées sur la période sélectionnée",
    ),
    "expirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Date et heure d\'expiration (facultatif)",
    ),
    "expired": MessageLookupByLibrary.simpleMessage("Expirée"),
    "expires": m9,
    "failedToLoadAnalytics": MessageLookupByLibrary.simpleMessage(
      "Échec du chargement des analyses",
    ),
    "failedToLoadBanners": MessageLookupByLibrary.simpleMessage(
      "Échec du chargement des bannières",
    ),
    "failedToLoadCategories": MessageLookupByLibrary.simpleMessage(
      "Échec du chargement des catégories",
    ),
    "failedToLoadCustomizations": MessageLookupByLibrary.simpleMessage(
      "Échec du chargement des personnalisations",
    ),
    "failedToLoadItems": m10,
    "failedToLoadReviews": MessageLookupByLibrary.simpleMessage(
      "Échec du chargement des avis",
    ),
    "failedToOpenInBrowser": MessageLookupByLibrary.simpleMessage(
      "Échec de l\'ouverture dans le navigateur",
    ),
    "favoritesCount": MessageLookupByLibrary.simpleMessage("Favoris"),
    "favoritesShortLabel": m11,
    "featureAnalyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Analyses complètes et filtres",
    ),
    "featureBundleOffers": MessageLookupByLibrary.simpleMessage(
      "Offres groupées",
    ),
    "featureCustomerReviews": MessageLookupByLibrary.simpleMessage(
      "Avis clients",
    ),
    "featureItemDiscounts": MessageLookupByLibrary.simpleMessage(
      "Remises sur les plats",
    ),
    "featureLockedError": MessageLookupByLibrary.simpleMessage(
      "Cette fonctionnalité nécessite un abonnement RestoQR Pro actif.",
    ),
    "featureLockedExpired": m12,
    "featureLockedExpiredWithDate": m13,
    "featureLockedLimitExpired": m14,
    "featureLockedLimitReached": m15,
    "featureLockedNotSubscribed": m16,
    "featureLockedOnHold": m17,
    "featureLockedTitle": m18,
    "featureMenuCategories": MessageLookupByLibrary.simpleMessage(
      "Catégories du menu",
    ),
    "featureMenuItems": MessageLookupByLibrary.simpleMessage("Plats du menu"),
    "featurePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Bannières promotionnelles",
    ),
    "featureQrPrintPdf": MessageLookupByLibrary.simpleMessage(
      "Impression QR et export PDF",
    ),
    "featureWebsiteTheme": MessageLookupByLibrary.simpleMessage(
      "Personnalisation du thème web",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage(
      "Le fichier demandé est introuvable.",
    ),
    "fileTooLarge": MessageLookupByLibrary.simpleMessage(
      "Le fichier est trop volumineux. Veuillez télécharger un fichier plus petit.",
    ),
    "fileUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Échec du téléchargement du fichier. Veuillez vérifier votre connexion.",
    ),
    "fillItemDetails": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nom, le prix et une courte description",
    ),
    "fontClean": MessageLookupByLibrary.simpleMessage("Épuré"),
    "fontElegant": MessageLookupByLibrary.simpleMessage("Élégant"),
    "fontModern": MessageLookupByLibrary.simpleMessage("Moderne"),
    "fontStyle": MessageLookupByLibrary.simpleMessage("Style de police"),
    "fontStylePreview": MessageLookupByLibrary.simpleMessage(
      "Aperçu du style de police",
    ),
    "fontStylePreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Découvrez l\'apparence de la police sélectionnée sur votre menu",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "Mot de passe oublié ?",
    ),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre e-mail et nous vous enverrons un code OTP pour réinitialiser votre mot de passe.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Mot de passe oublié",
    ),
    "freePromoBannerMessage": m19,
    "freeTrialAvailable": MessageLookupByLibrary.simpleMessage(
      "Essai gratuit inclus",
    ),
    "generateQrCodes": MessageLookupByLibrary.simpleMessage(
      "Générer des codes QR",
    ),
    "generateQrCodesDescription": MessageLookupByLibrary.simpleMessage(
      "Créez des codes QR uniques pour vos menus afin que les clients puissent les scanner et y accéder instantanément",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("Commencer"),
    "goToDashboard": MessageLookupByLibrary.simpleMessage(
      "Accéder au tableau de bord",
    ),
    "goToLogin": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "grilledSalmon": MessageLookupByLibrary.simpleMessage(
      "Saumon grillé — \$18.99",
    ),
    "hidden": MessageLookupByLibrary.simpleMessage("Masquée"),
    "home": MessageLookupByLibrary.simpleMessage("Accueil"),
    "hoursAgo": m20,
    "imageCompressionFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de traiter l\'image sélectionnée. Veuillez essayer une autre photo.",
    ),
    "imageMustBeLessThanFiveMb": MessageLookupByLibrary.simpleMessage(
      "L\'image doit faire moins de 5 Mo",
    ),
    "imagesRequired": MessageLookupByLibrary.simpleMessage("Images requises"),
    "incorrectCredentials": MessageLookupByLibrary.simpleMessage(
      "E-mail ou mot de passe incorrect. Veuillez réessayer.",
    ),
    "ingredientCount": m21,
    "ingredientHint": MessageLookupByLibrary.simpleMessage(
      "ex. Poulet, Riz, Légumes",
    ),
    "ingredientLabel": m22,
    "ingredientPerLine": MessageLookupByLibrary.simpleMessage(
      "Un ingrédient par ligne pour des menus clairs.",
    ),
    "ingredientsCount": m23,
    "ingredientsDescription": MessageLookupByLibrary.simpleMessage(
      "Indiquez les principaux ingrédients pour aider les clients ayant des préférences alimentaires ou des allergies",
    ),
    "ingredientsOptional": MessageLookupByLibrary.simpleMessage(
      "Ingrédients (facultatif)",
    ),
    "ingredientsTip": MessageLookupByLibrary.simpleMessage(
      "Astuce : laissez un champ vide pour l\'ignorer.",
    ),
    "insufficientFunds": MessageLookupByLibrary.simpleMessage(
      "Vous ne disposez pas de fonds suffisants pour effectuer cette action.",
    ),
    "interactionsLabel": m24,
    "invalidEmail": MessageLookupByLibrary.simpleMessage("E-mail invalide"),
    "invalidNumber": MessageLookupByLibrary.simpleMessage("Numéro invalide"),
    "invalidOperationState": MessageLookupByLibrary.simpleMessage(
      "L\'opération ne peut pas se poursuivre en raison d\'un état non valide.",
    ),
    "itemAdded": MessageLookupByLibrary.simpleMessage("Article ajouté"),
    "itemAddedDescription": MessageLookupByLibrary.simpleMessage(
      "L\'article a été ajouté à votre menu avec succès.",
    ),
    "itemCartLabel": MessageLookupByLibrary.simpleMessage("Plats au panier"),
    "itemDeleted": MessageLookupByLibrary.simpleMessage("Article supprimé"),
    "itemDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "L\'article a été supprimé de votre menu avec succès.",
    ),
    "itemDetails": MessageLookupByLibrary.simpleMessage(
      "Détails de l\'article",
    ),
    "itemFavoritesLabel": MessageLookupByLibrary.simpleMessage("Plats favoris"),
    "itemImages": MessageLookupByLibrary.simpleMessage("Images de l\'article"),
    "itemInstructions": MessageLookupByLibrary.simpleMessage(
      "Appuyez sur un article pour voir les détails ou le modifier",
    ),
    "itemName": MessageLookupByLibrary.simpleMessage("Nom de l\'article"),
    "itemNameHint": MessageLookupByLibrary.simpleMessage(
      "ex. Pâtes Alfredo au poulet",
    ),
    "itemUpdated": MessageLookupByLibrary.simpleMessage("Article mis à jour"),
    "itemUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "L\'article a été mis à jour dans votre menu avec succès.",
    ),
    "itemViews": MessageLookupByLibrary.simpleMessage(
      "Consultations des articles",
    ),
    "itemViewsCount": m25,
    "itemVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Contrôlez la visibilité de cet article pour les clients",
    ),
    "itemVisibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Article visible par les clients",
    ),
    "items": MessageLookupByLibrary.simpleMessage("Articles"),
    "itemsCount": m26,
    "justNow": MessageLookupByLibrary.simpleMessage("À l\'instant"),
    "language": MessageLookupByLibrary.simpleMessage("Langue"),
    "last30Days": MessageLookupByLibrary.simpleMessage("30 jours"),
    "last7Days": MessageLookupByLibrary.simpleMessage("7 jours"),
    "later": MessageLookupByLibrary.simpleMessage("Plus tard"),
    "leaderboard": MessageLookupByLibrary.simpleMessage("Classement"),
    "leaderboardDescription": MessageLookupByLibrary.simpleMessage(
      "Articles classés selon le nombre total de consultations de votre menu",
    ),
    "limitedTimeOffer": MessageLookupByLibrary.simpleMessage(
      "Offre à durée limitée (facultatif)",
    ),
    "live": MessageLookupByLibrary.simpleMessage("Active"),
    "login": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "loginFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la connexion",
    ),
    "logoRequired": MessageLookupByLibrary.simpleMessage("Logo requis"),
    "makeBannerLive": MessageLookupByLibrary.simpleMessage(
      "Activer la bannière maintenant ?",
    ),
    "manageInGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Gérer dans Google Play",
    ),
    "manageItem": MessageLookupByLibrary.simpleMessage("Gérer l\'article"),
    "manageMultipleBranches": MessageLookupByLibrary.simpleMessage(
      "Gérer plusieurs établissements",
    ),
    "manageMultipleBranchesDescription": MessageLookupByLibrary.simpleMessage(
      "Contrôlez les menus, les prix et les codes QR de tous vos établissements depuis un seul tableau de bord.",
    ),
    "manageNotificationPreferences": MessageLookupByLibrary.simpleMessage(
      "Gérer les préférences de notification",
    ),
    "manageOffer": MessageLookupByLibrary.simpleMessage("Gérer l\'offre"),
    "managePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Gérer les bannières et publicités promotionnelles",
    ),
    "mandatoryUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "Une nouvelle version de RestoQR est disponible. Veuillez mettre à jour l\'application pour continuer à l\'utiliser.",
    ),
    "marketingAndPromotions": MessageLookupByLibrary.simpleMessage(
      "Marketing et promotions",
    ),
    "menuCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Gérez les catégories de votre menu et leurs articles",
    ),
    "menuInteractionsDescription": MessageLookupByLibrary.simpleMessage(
      "Restez informé des interactions avec votre menu",
    ),
    "menuUrlCopied": MessageLookupByLibrary.simpleMessage(
      "URL du menu copiée dans le presse-papiers",
    ),
    "menuVisits": MessageLookupByLibrary.simpleMessage("Visites du menu"),
    "minutesAgo": m27,
    "missingRelatedData": MessageLookupByLibrary.simpleMessage(
      "L\'opération a échoué, car elle dépend de données manquantes.",
    ),
    "moreComponentsInfo": MessageLookupByLibrary.simpleMessage(
      "D\'autres composants seront ajoutés dans les prochaines mises à jour !",
    ),
    "myMenu": MessageLookupByLibrary.simpleMessage("Mon menu"),
    "newMenuVisits": MessageLookupByLibrary.simpleMessage(
      "Nouvelles visites du menu",
    ),
    "newToRestoQr": MessageLookupByLibrary.simpleMessage(
      "Nouveau sur RestoQR ?",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Suivant"),
    "noActiveBanners": MessageLookupByLibrary.simpleMessage(
      "Aucune bannière active",
    ),
    "noActiveBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Vous n\'avez actuellement aucune bannière active.",
    ),
    "noActiveBannersTitle": MessageLookupByLibrary.simpleMessage(
      "Aucune bannière active",
    ),
    "noAnalyticsActivity": MessageLookupByLibrary.simpleMessage(
      "Aucune activité enregistrée pour cette période",
    ),
    "noBanners": MessageLookupByLibrary.simpleMessage("Aucune bannière"),
    "noBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Vous n\'avez actuellement aucune bannière. Ajoutez-en pour promouvoir vos articles !",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Aucune catégorie trouvée",
    ),
    "noCategoriesYet": MessageLookupByLibrary.simpleMessage(
      "Aucune catégorie pour le moment",
    ),
    "noCompletedBanners": MessageLookupByLibrary.simpleMessage(
      "Aucune bannière terminée",
    ),
    "noCompletedBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Les bannières expirées apparaîtront ici.",
    ),
    "noDiscount": MessageLookupByLibrary.simpleMessage("Aucune remise"),
    "noExpiration": MessageLookupByLibrary.simpleMessage("Aucune expiration"),
    "noExpirationDate": MessageLookupByLibrary.simpleMessage(
      "Aucune date d\'expiration",
    ),
    "noItems": MessageLookupByLibrary.simpleMessage("Aucun article"),
    "noItemsAvailable": MessageLookupByLibrary.simpleMessage(
      "Aucun article disponible à ajouter à cette offre.",
    ),
    "noItemsFound": MessageLookupByLibrary.simpleMessage(
      "Aucun article trouvé",
    ),
    "noItemsInCategory": MessageLookupByLibrary.simpleMessage(
      "Aucun article trouvé dans cette catégorie",
    ),
    "noItemsToDisplay": MessageLookupByLibrary.simpleMessage(
      "Aucun article à afficher.",
    ),
    "noOffersYet": MessageLookupByLibrary.simpleMessage(
      "Aucune offre pour le moment",
    ),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "Aucun forfait d\'abonnement n\'est disponible pour le moment.",
    ),
    "noRedirect": MessageLookupByLibrary.simpleMessage("Aucune redirection"),
    "noRedirectLink": MessageLookupByLibrary.simpleMessage(
      "Aucun lien de redirection",
    ),
    "noReviewsForFilter": MessageLookupByLibrary.simpleMessage(
      "Aucun avis avec cette note pour le moment",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage(
      "Aucun avis pour le moment",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Pas maintenant"),
    "notificationSettings": MessageLookupByLibrary.simpleMessage(
      "Paramètres des notifications",
    ),
    "notificationSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Les modifications effectuées ici concernent uniquement les notifications de cet appareil.",
    ),
    "offerActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Offre activée avec succès",
    ),
    "offerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Offre ajoutée avec succès",
    ),
    "offerCartLabel": MessageLookupByLibrary.simpleMessage("Offres au panier"),
    "offerDeactivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Offre désactivée avec succès",
    ),
    "offerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Offre supprimée avec succès",
    ),
    "offerDetails": MessageLookupByLibrary.simpleMessage("Détails de l\'offre"),
    "offerDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Ajoutez les informations que les clients doivent connaître sur cette offre",
    ),
    "offerInstructions": MessageLookupByLibrary.simpleMessage(
      "Appuyez sur une offre pour voir les détails ou la modifier",
    ),
    "offerItems": MessageLookupByLibrary.simpleMessage("Articles de l\'offre"),
    "offerItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Indiquez les articles inclus dans l\'offre",
    ),
    "offerName": MessageLookupByLibrary.simpleMessage("Nom de l\'offre"),
    "offerNameHint": MessageLookupByLibrary.simpleMessage(
      "ex. Menu repas complet",
    ),
    "offerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Offre mise à jour avec succès",
    ),
    "offerViewsLabel": MessageLookupByLibrary.simpleMessage("Vues des offres"),
    "offers": MessageLookupByLibrary.simpleMessage("Offres"),
    "offlineProMutationBlocked": MessageLookupByLibrary.simpleMessage(
      "Veuillez vous reconnecter à Internet pour vérifier votre abonnement Pro avant d\'effectuer cette modification.",
    ),
    "open": MessageLookupByLibrary.simpleMessage("Ouvrir"),
    "openQrCodeInBrowserError": MessageLookupByLibrary.simpleMessage(
      "Une erreur s\'est produite lors de la tentative d\'ouverture du code QR dans le navigateur.",
    ),
    "openTime": MessageLookupByLibrary.simpleMessage("Heure d\'ouverture"),
    "openTimeRequired": MessageLookupByLibrary.simpleMessage(
      "L\'heure d\'ouverture est requise",
    ),
    "openingHours": MessageLookupByLibrary.simpleMessage(
      "Horaires d\'ouverture",
    ),
    "operationTimeout": MessageLookupByLibrary.simpleMessage(
      "L\'opération a expiré. Veuillez réessayer.",
    ),
    "optionalUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "Une nouvelle version de RestoQR est disponible. Souhaitez-vous effectuer la mise à jour ?",
    ),
    "orderNow": MessageLookupByLibrary.simpleMessage("Commander maintenant"),
    "otpRequired": MessageLookupByLibrary.simpleMessage("Code OTP requis"),
    "otpSendFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de l\'envoi du code de vérification. Veuillez réessayer.",
    ),
    "otpSent": MessageLookupByLibrary.simpleMessage("Code OTP envoyé"),
    "otpSentToEmail": MessageLookupByLibrary.simpleMessage(
      "Le code OTP a été envoyé à votre adresse e-mail",
    ),
    "otpVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "Code de vérification invalide ou expiré. Veuillez réessayer.",
    ),
    "outOfFive": m28,
    "ownedByOtherAccount": MessageLookupByLibrary.simpleMessage(
      "Cet abonnement Google Play est déjà lié à un autre compte RestoQR.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "passwordChangeFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de mettre à jour votre mot de passe pour le moment. Veuillez réessayer.",
    ),
    "passwordChanged": MessageLookupByLibrary.simpleMessage(
      "Mot de passe modifié",
    ),
    "passwordChangedDescription": MessageLookupByLibrary.simpleMessage(
      "Félicitations, le mot de passe de votre compte a été modifié. Vous pouvez maintenant accéder à votre compte avec votre nouveau mot de passe",
    ),
    "passwordConfirmationRequired": MessageLookupByLibrary.simpleMessage(
      "Confirmation du mot de passe requise",
    ),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Mot de passe requis",
    ),
    "passwordRequirementsNotMet": MessageLookupByLibrary.simpleMessage(
      "Le mot de passe doit respecter toutes les exigences ci-dessous",
    ),
    "passwordTooShort": MessageLookupByLibrary.simpleMessage(
      "Votre mot de passe doit comporter au moins 6 caractères.",
    ),
    "passwordsNotIdentical": MessageLookupByLibrary.simpleMessage(
      "Les mots de passe ne sont pas identiques",
    ),
    "paymentIssueBannerGrace": MessageLookupByLibrary.simpleMessage(
      "Nous n\'avons pas pu traiter votre renouvellement. Mettez à jour votre mode de paiement dans Google Play pour conserver Pro.",
    ),
    "paymentIssueBannerHold": MessageLookupByLibrary.simpleMessage(
      "Votre abonnement est suspendu suite à un problème de paiement. Mettez à jour votre mode de paiement dans Google Play pour restaurer Pro.",
    ),
    "paymentIssueBannerTitle": MessageLookupByLibrary.simpleMessage(
      "Action requise : problème de paiement",
    ),
    "paymentPendingDescription": MessageLookupByLibrary.simpleMessage(
      "Votre paiement est en cours de traitement par Google Play. L\'accès s\'ouvrira automatiquement après confirmation.",
    ),
    "paymentPendingTitle": MessageLookupByLibrary.simpleMessage(
      "Paiement en attente",
    ),
    "permissionDenied": MessageLookupByLibrary.simpleMessage(
      "Vous n\'êtes pas autorisé à effectuer cette action.",
    ),
    "personalizeMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Personnalisez l\'apparence de votre menu numérique pour vos clients",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Numéro de téléphone"),
    "phoneRequired": MessageLookupByLibrary.simpleMessage(
      "Numéro de téléphone requis",
    ),
    "pickAColor": MessageLookupByLibrary.simpleMessage("Choisir une couleur"),
    "planBadgeExpired": MessageLookupByLibrary.simpleMessage("Expiré"),
    "planBadgeFree": MessageLookupByLibrary.simpleMessage("Plan gratuit"),
    "planBadgeFreeLaunch": MessageLookupByLibrary.simpleMessage(
      "Accès lancement gratuit",
    ),
    "planBadgePaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Problème de paiement",
    ),
    "planBadgePro": MessageLookupByLibrary.simpleMessage("Pro"),
    "planBadgeProTrial": MessageLookupByLibrary.simpleMessage("Essai Pro"),
    "planLimitReachedError": MessageLookupByLibrary.simpleMessage(
      "Vous avez atteint la limite de votre forfait actuel. Passez à Pro pour en ajouter davantage.",
    ),
    "platformUpdatesDescription": MessageLookupByLibrary.simpleMessage(
      "Mises à jour de la plateforme et améliorations des performances",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir votre nom",
    ),
    "preferedLanguage": MessageLookupByLibrary.simpleMessage("Langue préférée"),
    "preferedLanguageDescription": MessageLookupByLibrary.simpleMessage(
      "Choisissez la langue préférée pour votre expérience dans l\'application",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Aperçu"),
    "previewBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Aperçu de la couleur d\'arrière-plan",
    ),
    "price": MessageLookupByLibrary.simpleMessage("Prix"),
    "priceHint": MessageLookupByLibrary.simpleMessage("ex. 12.99"),
    "priceTag": MessageLookupByLibrary.simpleMessage("Étiquette de prix"),
    "primaryColorPreview": MessageLookupByLibrary.simpleMessage(
      "Aperçu de la couleur principale",
    ),
    "primaryColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Découvrez l\'apparence de la couleur de votre marque sur les éléments clés",
    ),
    "print": MessageLookupByLibrary.simpleMessage("Imprimer"),
    "printFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de l\'impression",
    ),
    "procedureError": MessageLookupByLibrary.simpleMessage(
      "Erreur de procédure",
    ),
    "procedureExecutionFailed": MessageLookupByLibrary.simpleMessage(
      "Un problème est survenu lors de l\'exécution de la procédure demandée.",
    ),
    "procedurePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Vous ne disposez pas des autorisations nécessaires pour exécuter cette procédure.",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profileDetails": MessageLookupByLibrary.simpleMessage("Détails du profil"),
    "profileDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Consultez et modifiez les informations de votre profil",
    ),
    "profileSettings": MessageLookupByLibrary.simpleMessage(
      "Paramètres du profil",
    ),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Profil mis à jour"),
    "profileUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Les informations de votre profil ont été mises à jour avec succès.",
    ),
    "promoClicks": MessageLookupByLibrary.simpleMessage(
      "Clics sur les promotions",
    ),
    "promotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Bannières promotionnelles",
    ),
    "purchaseCanceled": MessageLookupByLibrary.simpleMessage(
      "L\'achat a été annulé.",
    ),
    "purchaseVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de vérifier votre achat pour le moment. Veuillez réessayer dans un instant.",
    ),
    "qrCode": MessageLookupByLibrary.simpleMessage("Code QR"),
    "qrCodeActionsDescription": MessageLookupByLibrary.simpleMessage(
      "Partagez ou enregistrez votre code QR pour promouvoir votre menu",
    ),
    "qrCodeInfo": MessageLookupByLibrary.simpleMessage(
      "Le scan de ce code dirige les clients directement vers le menu numérique de votre restaurant",
    ),
    "qrPrintErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Une erreur s\'est produite lors de l\'impression du code QR. Veuillez réessayer.",
    ),
    "qrSaveErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Une erreur s\'est produite lors de l\'enregistrement du code QR dans votre galerie. Veuillez réessayer.",
    ),
    "qrScanNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Recevez des notifications lorsqu\'une personne scanne votre code QR",
    ),
    "qrShareErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Une erreur s\'est produite lors du partage de l\'URL du code QR. Veuillez réessayer.",
    ),
    "quickBrownFox": MessageLookupByLibrary.simpleMessage(
      "Le rapide renard brun",
    ),
    "ratingsAndReviews": MessageLookupByLibrary.simpleMessage("Notes & Avis"),
    "ratingsAndReviewsDescription": MessageLookupByLibrary.simpleMessage(
      "Dernières notes et avis de vos clients",
    ),
    "recordAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Cet enregistrement existe déjà. Veuillez en utiliser un autre.",
    ),
    "redirectToItemOptional": MessageLookupByLibrary.simpleMessage(
      "Rediriger vers un article (facultatif)",
    ),
    "reenterTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Saisissez à nouveau le même mot de passe",
    ),
    "registerRestaurant": MessageLookupByLibrary.simpleMessage(
      "Enregistrer le restaurant",
    ),
    "registerRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Rejoignez des milliers d\'établissements. Configurez votre profil, téléchargez votre logo et préparez-vous à servir vos clients au format numérique.",
    ),
    "removeDiscount": MessageLookupByLibrary.simpleMessage(
      "Supprimer la remise",
    ),
    "removeDiscountConfirmation": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment supprimer la remise de cet article ?",
    ),
    "removeDiscountTitle": MessageLookupByLibrary.simpleMessage(
      "Supprimer la remise",
    ),
    "renewPlan": MessageLookupByLibrary.simpleMessage("Renouveler"),
    "republishBanner": MessageLookupByLibrary.simpleMessage(
      "Republier la bannière",
    ),
    "requestProcessingFailed": MessageLookupByLibrary.simpleMessage(
      "Une erreur s\'est produite lors du traitement de votre demande.",
    ),
    "requestTimedOut": MessageLookupByLibrary.simpleMessage(
      "Délai d\'attente de la demande dépassé",
    ),
    "requestTooSlow": MessageLookupByLibrary.simpleMessage(
      "L\'opération a pris trop de temps. Vérifiez la vitesse de votre connexion ou réessayez plus tard.",
    ),
    "resendCode": MessageLookupByLibrary.simpleMessage("Renvoyer le code"),
    "resendCodeIn": MessageLookupByLibrary.simpleMessage(
      "Renvoyer le code dans :",
    ),
    "restQrTagline": MessageLookupByLibrary.simpleMessage(
      "Votre restaurant, à un scan de distance.",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage(
      "Redémarrer l\'application",
    ),
    "restaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Adresse du restaurant",
    ),
    "restaurantAddressRequired": MessageLookupByLibrary.simpleMessage(
      "Adresse du restaurant requise",
    ),
    "restaurantFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Favoris restaurant",
    ),
    "restaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Emplacement du restaurant",
    ),
    "restaurantLocationRequired": MessageLookupByLibrary.simpleMessage(
      "Emplacement du restaurant requis",
    ),
    "restaurantName": MessageLookupByLibrary.simpleMessage("Nom du restaurant"),
    "restaurantNameHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez le nom de votre restaurant",
    ),
    "restaurantNameRequired": MessageLookupByLibrary.simpleMessage(
      "Nom du restaurant requis",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Restaurer les achats",
    ),
    "restorePurchasesEmpty": MessageLookupByLibrary.simpleMessage(
      "Aucun abonnement actif trouvé sur ce compte Google Play",
    ),
    "restorePurchasesSuccess": MessageLookupByLibrary.simpleMessage(
      "Achats restaurés",
    ),
    "salmonDescription": MessageLookupByLibrary.simpleMessage(
      "Filet de saumon atlantique frais avec sauce au beurre citronné.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "saveCategory": MessageLookupByLibrary.simpleMessage(
      "Enregistrer la catégorie",
    ),
    "saveChanges": MessageLookupByLibrary.simpleMessage(
      "Enregistrer les modifications",
    ),
    "saveDataFailed": MessageLookupByLibrary.simpleMessage(
      "Un problème est survenu lors de l\'enregistrement de vos données.",
    ),
    "saveFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de l\'enregistrement",
    ),
    "saveItem": MessageLookupByLibrary.simpleMessage("Enregistrer l\'article"),
    "saveOffer": MessageLookupByLibrary.simpleMessage("Enregistrer l\'offre"),
    "saveToGallery": MessageLookupByLibrary.simpleMessage(
      "Enregistrer dans la galerie",
    ),
    "savedToGalleryDescription": MessageLookupByLibrary.simpleMessage(
      "L\'image de votre code QR a été enregistrée dans la galerie de votre appareil.",
    ),
    "searchCountry": MessageLookupByLibrary.simpleMessage("Rechercher un pays"),
    "secureAccountAccess": MessageLookupByLibrary.simpleMessage(
      "Accès sécurisé au compte",
    ),
    "securityPlatformUpdates": MessageLookupByLibrary.simpleMessage(
      "Mises à jour de sécurité et de la plateforme",
    ),
    "select": MessageLookupByLibrary.simpleMessage("Sélectionner"),
    "selectCloseTime": MessageLookupByLibrary.simpleMessage(
      "Choisir la fermeture",
    ),
    "selectDateRange": MessageLookupByLibrary.simpleMessage(
      "Choisir une période",
    ),
    "selectDateTime": MessageLookupByLibrary.simpleMessage(
      "Sélectionner la date et l\'heure",
    ),
    "selectFont": MessageLookupByLibrary.simpleMessage(
      "Sélectionner une police",
    ),
    "selectMenuItem": MessageLookupByLibrary.simpleMessage(
      "Sélectionner un article du menu",
    ),
    "selectOfferItems": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez les articles de cette offre",
    ),
    "selectOpenTime": MessageLookupByLibrary.simpleMessage(
      "Choisir l\'ouverture",
    ),
    "selectRestaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Appuyez pour sélectionner l\'emplacement de votre restaurant",
    ),
    "selectYourRestaurant": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez votre restaurant",
    ),
    "serverFunctionNotFound": MessageLookupByLibrary.simpleMessage(
      "La fonction serveur demandée est introuvable.",
    ),
    "serverTimeout": MessageLookupByLibrary.simpleMessage(
      "Le serveur a mis trop de temps à répondre. Veuillez réessayer.",
    ),
    "serverTrouble": MessageLookupByLibrary.simpleMessage(
      "Nos serveurs rencontrent actuellement des difficultés. Nous travaillons à les résoudre.",
    ),
    "serverUnreachable": MessageLookupByLibrary.simpleMessage(
      "Nous ne pouvons pas joindre le serveur. Vérifiez votre connexion Internet et réessayez.",
    ),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Le service que vous recherchez est actuellement indisponible.",
    ),
    "setDateTimeForOffer": MessageLookupByLibrary.simpleMessage(
      "Définissez une date de début et de fin pour cette offre",
    ),
    "share": MessageLookupByLibrary.simpleMessage("Partager"),
    "shareFailed": MessageLookupByLibrary.simpleMessage("Échec du partage"),
    "shareQrCodeImage": MessageLookupByLibrary.simpleMessage(
      "Partager l\'image du code QR",
    ),
    "shareUrl": MessageLookupByLibrary.simpleMessage("Partager l\'URL"),
    "showAll": MessageLookupByLibrary.simpleMessage("Tout afficher"),
    "signInFailed": MessageLookupByLibrary.simpleMessage(
      "Nous n\'avons pas pu vous connecter. Veuillez réessayer plus tard.",
    ),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous pour continuer à gérer votre restaurant.",
    ),
    "signOut": MessageLookupByLibrary.simpleMessage("Se déconnecter"),
    "signOutConfirmation": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment vous déconnecter ?",
    ),
    "signUpFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de créer votre compte pour le moment. Veuillez réessayer.",
    ),
    "signoutDescription": MessageLookupByLibrary.simpleMessage(
      "Vous devrez vous reconnecter pour accéder à votre tableau de bord.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("Date de début"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("S\'abonner"),
    "subscriptionActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Vos fonctionnalités RestoQR Pro sont maintenant débloquées !",
    ),
    "subscriptionActivatedTitle": MessageLookupByLibrary.simpleMessage(
      "Abonnement activé",
    ),
    "subscriptionExpiredOn": m29,
    "subscriptionExpiresOn": m30,
    "subscriptionFreePromoActive": MessageLookupByLibrary.simpleMessage(
      "Accès Pro gratuit actif",
    ),
    "subscriptionFreePromoUntil": m31,
    "subscriptionPaymentOnHoldShort": MessageLookupByLibrary.simpleMessage(
      "Problème de paiement — mise à jour requise",
    ),
    "subscriptionRenewsOn": m32,
    "subscriptionTrialEndsOn": m33,
    "subscriptionUpgradeToPro": MessageLookupByLibrary.simpleMessage(
      "Passer à Pro",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Abonnements"),
    "success": MessageLookupByLibrary.simpleMessage("Réussite"),
    "supportedImageFormats": MessageLookupByLibrary.simpleMessage(
      "Formats pris en charge : JPG, PNG, JPEG",
    ),
    "switchPlan": MessageLookupByLibrary.simpleMessage("Changer de forfait"),
    "systemAndGrowth": MessageLookupByLibrary.simpleMessage(
      "Système et croissance",
    ),
    "systemError": MessageLookupByLibrary.simpleMessage("Erreur système"),
    "systemUpdates": MessageLookupByLibrary.simpleMessage(
      "Mises à jour du système",
    ),
    "thisMonth": MessageLookupByLibrary.simpleMessage("Ce mois-ci"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("Cette semaine"),
    "today": MessageLookupByLibrary.simpleMessage("Aujourd\'hui"),
    "tokenAccountMismatch": MessageLookupByLibrary.simpleMessage(
      "Cet abonnement appartient à un autre compte.",
    ),
    "topCategories": MessageLookupByLibrary.simpleMessage(
      "Catégories les plus consultées",
    ),
    "topCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Aperçu des catégories de votre menu",
    ),
    "topItems": MessageLookupByLibrary.simpleMessage(
      "Articles les plus consultés",
    ),
    "topItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Articles les plus consultés de votre menu cette semaine",
    ),
    "topPerformingItems": MessageLookupByLibrary.simpleMessage(
      "Plats les plus performants",
    ),
    "topPerformingOffers": MessageLookupByLibrary.simpleMessage(
      "Offres les plus performantes",
    ),
    "totalClicks": m34,
    "totalEvents": MessageLookupByLibrary.simpleMessage("Total événements"),
    "totalMenuViews": MessageLookupByLibrary.simpleMessage(
      "Nombre total de consultations du menu",
    ),
    "totalMenuVisits": MessageLookupByLibrary.simpleMessage(
      "Nombre total de visites du menu",
    ),
    "unexpectedError": MessageLookupByLibrary.simpleMessage(
      "Erreur inattendue",
    ),
    "unexpectedErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Une erreur inattendue s\'est produite. Veuillez réessayer plus tard.",
    ),
    "uniqueSessions": MessageLookupByLibrary.simpleMessage("Sessions uniques"),
    "unsupportedFileFormat": MessageLookupByLibrary.simpleMessage(
      "Ce format de fichier n\'est pas pris en charge.",
    ),
    "updateAvailable": MessageLookupByLibrary.simpleMessage(
      "Mise à jour disponible",
    ),
    "updateBanner": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour la bannière",
    ),
    "updateDiscount": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour la remise",
    ),
    "updateLogo": MessageLookupByLibrary.simpleMessage("Mettre à jour le logo"),
    "updateLogoDescription": MessageLookupByLibrary.simpleMessage(
      "Appuyez sur l\'icône en forme de crayon pour mettre à jour votre logo",
    ),
    "updateNow": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour maintenant",
    ),
    "updatePaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour le paiement",
    ),
    "updating": MessageLookupByLibrary.simpleMessage("Mise à jour..."),
    "uploadBannerImage": MessageLookupByLibrary.simpleMessage(
      "Télécharger l\'image de la bannière",
    ),
    "uploadCategoryImage": MessageLookupByLibrary.simpleMessage(
      "Télécharger l\'image de la catégorie",
    ),
    "uploadClearPhotos": MessageLookupByLibrary.simpleMessage(
      "Téléchargez des photos nettes pour attirer les clients vers cet article",
    ),
    "uploadError": MessageLookupByLibrary.simpleMessage(
      "Erreur de téléchargement",
    ),
    "uploadFoodImages": MessageLookupByLibrary.simpleMessage(
      "Télécharger des images de plats",
    ),
    "uploadOfferImage": MessageLookupByLibrary.simpleMessage(
      "Télécharger l\'image de l\'offre",
    ),
    "uploadRestaurantLogo": MessageLookupByLibrary.simpleMessage(
      "Télécharger le logo du restaurant",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("Nom d\'utilisateur"),
    "username": MessageLookupByLibrary.simpleMessage("Nom d\'utilisateur"),
    "usernameHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre nom d\'utilisateur",
    ),
    "usernameRequired": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir votre nom d\'utilisateur",
    ),
    "verificationCodeIntro": MessageLookupByLibrary.simpleMessage(
      "Nous avons envoyé un code à 4 chiffres à :\n",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Vérifier"),
    "verifyEmail": MessageLookupByLibrary.simpleMessage("Vérifier l\'e-mail"),
    "version": m35,
    "versionLoading": MessageLookupByLibrary.simpleMessage(
      "Chargement de RestoQR...",
    ),
    "viewPlans": MessageLookupByLibrary.simpleMessage("Voir les forfaits"),
    "viewsShortLabel": m36,
    "visibleOfTotal": m37,
    "visibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Visible par les clients",
    ),
    "visibleToCustomersDescription": MessageLookupByLibrary.simpleMessage(
      "Publier immédiatement sur votre menu numérique",
    ),
    "website": MessageLookupByLibrary.simpleMessage("Site web"),
    "websiteChangesSaved": MessageLookupByLibrary.simpleMessage(
      "Vos modifications ont été enregistrées et apparaîtront bientôt sur votre menu numérique.",
    ),
    "websiteCustomization": MessageLookupByLibrary.simpleMessage(
      "Personnalisation du site",
    ),
    "websiteUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Site mis à jour avec succès !",
    ),
    "weekly": MessageLookupByLibrary.simpleMessage("Cette semaine"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Bon retour"),
    "welcomeBackHome": MessageLookupByLibrary.simpleMessage("Bon retour"),
    "yesterday": MessageLookupByLibrary.simpleMessage("Hier"),
  };
}
