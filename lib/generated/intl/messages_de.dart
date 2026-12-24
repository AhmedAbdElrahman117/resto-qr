// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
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
  String get localeName => 'de';

  static String m0(active, total) => "${active} aktiv von ${total}";

  static String m1(count) => "Interaktionen: ${count}";

  static String m2(count) => "Basierend auf ${count} Bewertungen";

  static String m3(count) => "${count} Warenkorb";

  static String m4(count) => "${count} Klicks";

  static String m5(price) => "Aktueller Preis: ${price}";

  static String m6(count) => "Vor ${count} Tagen";

  static String m7(value) => "Rabattprozentsatz: ${value}%";

  static String m8(date) => "Beendet: ${date}";

  static String m9(date) => "Läuft ab: ${date}";

  static String m10(message) =>
      "Artikel konnten nicht geladen werden: ${message}";

  static String m11(count) => "${count} Fav.";

  static String m12(feature) =>
      "Ihr Pro-Abonnement ist abgelaufen. Verlängern Sie Ihren Plan, um ${feature} wieder zu nutzen.";

  static String m13(date, feature) =>
      "Ihr Pro-Abonnement ist am ${date} abgelaufen. Verlängern Sie Ihren Plan, um ${feature} wieder zu nutzen.";

  static String m14(date, limit, feature) =>
      "Ihr Pro-Abonnement ist am ${date} abgelaufen und Ihr Restaurant überschreitet das kostenlose Limit (${limit}). Verlängern Sie, um mehr ${feature} hinzuzufügen.";

  static String m15(limit, feature) =>
      "Sie haben das kostenlose Limit (${limit}) für ${feature} erreicht. Upgraden Sie auf Pro für höhere Limits.";

  static String m16(feature) =>
      "Abonnieren Sie RestoQR Pro, um ${feature} freizuschalten und Ihr Restaurant auszubauen.";

  static String m17(feature) =>
      "Ihr Abonnement ist wegen einer fehlgeschlagenen Zahlung pausiert. Aktualisieren Sie Ihre Zahlungsmethode in Google Play oder verlängern Sie, um ${feature} wiederherzustellen.";

  static String m18(feature) => "${feature} ist eine Pro-Funktion";

  static String m19(date) =>
      "Alle Pro-Funktionen sind während unserer Startphase bis zum ${date} kostenlos!";

  static String m20(count) => "Vor ${count} Std.";

  static String m21(count) => "${count} Artikel";

  static String m22(index) => "Zutat ${index}";

  static String m23(count) => "${count} Zutaten";

  static String m24(count) => "${count} Klicks";

  static String m25(count) => "${count} Aufrufe";

  static String m26(count) => "${count} Artikel";

  static String m27(count) => "Vor ${count} Min.";

  static String m28(max) => "von ${max}";

  static String m29(date) => "Abgelaufen am ${date}";

  static String m30(date) => "Läuft ab am ${date}";

  static String m31(date) => "Kostenloser Pro-Zugang bis ${date}";

  static String m32(date) => "Verlängert sich am ${date}";

  static String m33(date) => "Testphase endet am ${date}";

  static String m34(count) => "${count} Klicks insgesamt";

  static String m35(version) => "RestoQR ${version}";

  static String m36(count) => "${count} Aufrufe";

  static String m37(visible, total) => "${visible} sichtbar von ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "SelectDateAndTime": MessageLookupByLibrary.simpleMessage(
      "Datum und Uhrzeit auswählen",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Konto"),
    "accountCreated": MessageLookupByLibrary.simpleMessage("Konto erstellt!"),
    "accountCreatedDescription": MessageLookupByLibrary.simpleMessage(
      "Willkommen! Sie können jetzt Ihre digitalen Restaurantmenüs erstellen und verwalten.",
    ),
    "accountInfo": MessageLookupByLibrary.simpleMessage("Kontoinformationen"),
    "accountNotFound": MessageLookupByLibrary.simpleMessage(
      "Kein Konto mit dieser E-Mail-Adresse gefunden.",
    ),
    "accountSecurity": MessageLookupByLibrary.simpleMessage("Kontosicherheit"),
    "accountSettings": MessageLookupByLibrary.simpleMessage(
      "Kontoeinstellungen",
    ),
    "accountSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Verwalten Sie Ihr Profil, Ihre Benachrichtigungen und Einstellungen",
    ),
    "actionButton": MessageLookupByLibrary.simpleMessage("Aktionsschaltfläche"),
    "actions": MessageLookupByLibrary.simpleMessage("Aktionen"),
    "active": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "activeBanners": MessageLookupByLibrary.simpleMessage("Aktive Banner"),
    "activeBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Leistung Ihrer live geschalteten Werbebanner",
    ),
    "activeOfTotal": m0,
    "activityNotifications": MessageLookupByLibrary.simpleMessage(
      "Aktivitätsbenachrichtigungen",
    ),
    "addAtLeastOneItem": MessageLookupByLibrary.simpleMessage(
      "Bitte fügen Sie mindestens einen Artikel hinzu",
    ),
    "addBanner": MessageLookupByLibrary.simpleMessage("Banner hinzufügen"),
    "addCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Fügen Sie Kategorien hinzu, um Ihr Menü aufzubauen und Ihre Artikel zu organisieren",
    ),
    "addCategory": MessageLookupByLibrary.simpleMessage("Kategorie hinzufügen"),
    "addIngredient": MessageLookupByLibrary.simpleMessage("Zutat hinzufügen"),
    "addIngredients": MessageLookupByLibrary.simpleMessage(
      "Zutaten hinzufügen",
    ),
    "addItem": MessageLookupByLibrary.simpleMessage("Artikel hinzufügen"),
    "addItems": MessageLookupByLibrary.simpleMessage("Artikel hinzufügen"),
    "addNewBanner": MessageLookupByLibrary.simpleMessage(
      "Neues Banner hinzufügen",
    ),
    "addNewItem": MessageLookupByLibrary.simpleMessage(
      "Neuen Artikel hinzufügen",
    ),
    "addNewOffer": MessageLookupByLibrary.simpleMessage(
      "Neues Angebot hinzufügen",
    ),
    "addOffersDescription": MessageLookupByLibrary.simpleMessage(
      "Fügen Sie Angebote zu Ihrem Menü hinzu und bewerben Sie sie bei Ihren Kunden",
    ),
    "addRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Fügen Sie eine kurze Beschreibung Ihres Restaurants hinzu",
    ),
    "addRestaurantDetails": MessageLookupByLibrary.simpleMessage(
      "Fügen Sie Ihre Restaurantdaten hinzu, damit Kunden Sie finden können.",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("In den Warenkorb"),
    "adjustCardCorners": MessageLookupByLibrary.simpleMessage(
      "Passen Sie die Abrundung der Artikelkarten an",
    ),
    "all": MessageLookupByLibrary.simpleMessage("Alle"),
    "allTime": MessageLookupByLibrary.simpleMessage("Gesamt"),
    "analyticsDetails": MessageLookupByLibrary.simpleMessage("Analysedetails"),
    "analyticsOverview": MessageLookupByLibrary.simpleMessage(
      "Analyseübersicht",
    ),
    "analyticsOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Live-Überblick über Menübesuche, Ereignisse und Katalogzahlen",
    ),
    "anonymousCustomer": MessageLookupByLibrary.simpleMessage("Gast"),
    "appCrashDescription": MessageLookupByLibrary.simpleMessage(
      "Beim Anzeigen dieser Seite ist ein Problem aufgetreten. Unser Entwicklerteam wurde benachrichtigt und arbeitet daran.",
    ),
    "appCrashTitle": MessageLookupByLibrary.simpleMessage(
      "Entschuldigung, etwas ist schiefgelaufen",
    ),
    "appUnderMaintenance": MessageLookupByLibrary.simpleMessage(
      "App in Wartung",
    ),
    "appUnderMaintenanceDescription": MessageLookupByLibrary.simpleMessage(
      "Wir aktualisieren die App derzeit, um Ihnen ein schnelleres und reibungsloseres Erlebnis zu bieten. Vielen Dank für Ihre Geduld — wir sind sehr bald wieder da!",
    ),
    "applyDiscount": MessageLookupByLibrary.simpleMessage("Rabatt anwenden"),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "Mindestens 8 Zeichen",
    ),
    "atLeastOneLowercase": MessageLookupByLibrary.simpleMessage(
      "Mindestens ein Kleinbuchstabe (a-z)",
    ),
    "atLeastOneNumber": MessageLookupByLibrary.simpleMessage(
      "Mindestens eine Zahl",
    ),
    "atLeastOneSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "Mindestens ein Sonderzeichen",
    ),
    "atLeastOneUppercase": MessageLookupByLibrary.simpleMessage(
      "Mindestens ein Großbuchstabe (A-Z)",
    ),
    "authenticationError": MessageLookupByLibrary.simpleMessage(
      "Authentifizierungsfehler",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Verfügbarkeit"),
    "availablePlans": MessageLookupByLibrary.simpleMessage("Verfügbare Pläne"),
    "backgroundColor": MessageLookupByLibrary.simpleMessage("Hintergrundfarbe"),
    "backgroundColorPreview": MessageLookupByLibrary.simpleMessage(
      "Vorschau der Hintergrundfarbe",
    ),
    "backgroundColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Sehen Sie, wie Ihre ausgewählte Farbe als Seitenhintergrund wirkt",
    ),
    "backgroundProcessTimeout": MessageLookupByLibrary.simpleMessage(
      "Der Hintergrundprozess hat zu lange gedauert. Bitte versuchen Sie es erneut.",
    ),
    "bannerAdded": MessageLookupByLibrary.simpleMessage("Banner hinzugefügt"),
    "bannerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Ihr Banner wurde erfolgreich hinzugefügt.",
    ),
    "bannerClicks": MessageLookupByLibrary.simpleMessage("Banner-Klicks"),
    "bannerDeleted": MessageLookupByLibrary.simpleMessage("Banner gelöscht"),
    "bannerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Ihr Banner wurde erfolgreich gelöscht.",
    ),
    "bannerExpirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Ablaufdatum (optional)",
    ),
    "bannerInteractions": m1,
    "bannerPerformance": MessageLookupByLibrary.simpleMessage(
      "Banner-Leistung",
    ),
    "bannerToggled": MessageLookupByLibrary.simpleMessage(
      "Bannerstatus geändert",
    ),
    "bannerToggledDescription": MessageLookupByLibrary.simpleMessage(
      "Der Status Ihres Banners wurde erfolgreich aktualisiert.",
    ),
    "bannerUpdated": MessageLookupByLibrary.simpleMessage(
      "Banner aktualisiert",
    ),
    "bannerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Ihr Banner wurde erfolgreich aktualisiert.",
    ),
    "basedOnReviews": m2,
    "bestValue": MessageLookupByLibrary.simpleMessage("Bester Wert"),
    "billingError": MessageLookupByLibrary.simpleMessage("Abrechnungsfehler"),
    "billingUnavailable": MessageLookupByLibrary.simpleMessage(
      "Google Play Billing ist auf diesem Gerät derzeit nicht verfügbar.",
    ),
    "brandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Primärfarbe der Marke",
    ),
    "buildYourMenu": MessageLookupByLibrary.simpleMessage("Menü erstellen"),
    "buildYourMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Verwandeln Sie Ihr Menü in ein beeindruckendes digitales Erlebnis",
    ),
    "business": MessageLookupByLibrary.simpleMessage("Geschäft"),
    "businessDetails": MessageLookupByLibrary.simpleMessage("Geschäftsdetails"),
    "businessDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Aktualisieren Sie Ihre Restaurantinformationen",
    ),
    "businessEmail": MessageLookupByLibrary.simpleMessage(
      "Geschäftliche E-Mail-Adresse",
    ),
    "businessInfo": MessageLookupByLibrary.simpleMessage(
      "Geschäftsinformationen",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "cardElevation": MessageLookupByLibrary.simpleMessage("Kartenerhebung"),
    "cardRadius": MessageLookupByLibrary.simpleMessage("Kartenecken"),
    "cardRadiusPreview": MessageLookupByLibrary.simpleMessage(
      "Vorschau der Kartenecken",
    ),
    "cardRadiusPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Sehen Sie, wie Ihre Artikelkarten mit den ausgewählten Einstellungen aussehen",
    ),
    "cardsRadius": MessageLookupByLibrary.simpleMessage("Kartenecken"),
    "cartShortLabel": m3,
    "catalogOverview": MessageLookupByLibrary.simpleMessage(
      "Restaurant & Katalog",
    ),
    "catalogOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Aktuelle Zahlen zu Kategorien, Gerichten, Angeboten und Bannern",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Kategorien"),
    "categoryAdded": MessageLookupByLibrary.simpleMessage(
      "Kategorie hinzugefügt",
    ),
    "categoryAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Kategorie zu Ihrem Menü hinzugefügt",
    ),
    "categoryDeleted": MessageLookupByLibrary.simpleMessage(
      "Kategorie gelöscht",
    ),
    "categoryDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Kategorie aus Ihrem Menü gelöscht",
    ),
    "categoryDetails": MessageLookupByLibrary.simpleMessage("Kategoriedetails"),
    "categoryDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Halten Sie Namen kurz und aussagekräftig, z. B. Pizza, Salate",
    ),
    "categoryFailed": MessageLookupByLibrary.simpleMessage(
      "Kategorie fehlgeschlagen",
    ),
    "categoryHiddenStatusDescription": MessageLookupByLibrary.simpleMessage(
      "Kategorie ist jetzt in Ihrer Speisekarte ausgeblendet",
    ),
    "categoryImage": MessageLookupByLibrary.simpleMessage("Kategoriebild"),
    "categoryImageDescription": MessageLookupByLibrary.simpleMessage(
      "Ein hochwertiges Foto hilft Kunden, diese Kategorie zu erkennen",
    ),
    "categoryInfo": MessageLookupByLibrary.simpleMessage(
      "Kategorien helfen Kunden, sich in Ihrem Menü zurechtzufinden. Wir empfehlen kurze Kategorienamen und hochwertige Fotos.",
    ),
    "categoryItems": MessageLookupByLibrary.simpleMessage(
      "Artikel der Kategorie",
    ),
    "categoryLiveStatusDescription": MessageLookupByLibrary.simpleMessage(
      "Kategorie ist jetzt in Ihrer Speisekarte sichtbar",
    ),
    "categoryName": MessageLookupByLibrary.simpleMessage("Kategoriename"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "z. B. Pizza, Pasta usw.",
    ),
    "categoryToggled": MessageLookupByLibrary.simpleMessage(
      "Kategorienstatus geändert",
    ),
    "categoryUpdated": MessageLookupByLibrary.simpleMessage(
      "Kategorie aktualisiert",
    ),
    "categoryUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Kategorie in Ihrem Menü aktualisiert",
    ),
    "categoryVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Steuern Sie, ob diese Kategorie für Kunden sichtbar ist",
    ),
    "change": MessageLookupByLibrary.simpleMessage("Ändern"),
    "changePassword": MessageLookupByLibrary.simpleMessage("Passwort ändern"),
    "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihr neues Passwort gemäß den folgenden Sicherheitsanforderungen ein",
    ),
    "changePasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "E-Mail per Code bestätigen, um ein neues Passwort festzulegen",
    ),
    "checkInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Bitte überprüfen Sie Ihre Internetverbindung.",
    ),
    "chooseBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie die Hintergrundfarbe für Ihre Website-Seiten",
    ),
    "choosePlanDescription": MessageLookupByLibrary.simpleMessage(
      "Schalten Sie alle RestoQR Pro-Funktionen für Ihr Restaurant frei",
    ),
    "choosePrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie die Primärfarbe Ihrer Marke",
    ),
    "chooseTypography": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie eine Typografie, die zum Stil Ihres Restaurants passt",
    ),
    "clicks": m4,
    "closeTime": MessageLookupByLibrary.simpleMessage("Schließzeit"),
    "closeTimeRequired": MessageLookupByLibrary.simpleMessage(
      "Schließzeit ist erforderlich",
    ),
    "closeTimeSameAsOpen": MessageLookupByLibrary.simpleMessage(
      "Schließzeit muss sich von der Öffnungszeit unterscheiden",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Abgeschlossen"),
    "components": MessageLookupByLibrary.simpleMessage("Komponenten"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "Passwort bestätigen",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage(
      "Verbindungsfehler",
    ),
    "controlShadowDepth": MessageLookupByLibrary.simpleMessage(
      "Steuern Sie die Schattentiefe unter der Karte",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(" Konto erstellen"),
    "createLoginCredentials": MessageLookupByLibrary.simpleMessage(
      "Erstellen Sie Ihre Anmeldedaten, um Ihr Restaurantmenü zu verwalten.",
    ),
    "currentLocation": MessageLookupByLibrary.simpleMessage(
      "Aktueller Standort",
    ),
    "currentPlan": MessageLookupByLibrary.simpleMessage("Aktueller Plan"),
    "currentPlanBadge": MessageLookupByLibrary.simpleMessage("Aktuell"),
    "currentPrice": m5,
    "currentSelection": MessageLookupByLibrary.simpleMessage(
      "Aktuelle Auswahl",
    ),
    "customPeriod": MessageLookupByLibrary.simpleMessage("Benutzerdefiniert"),
    "customerReviews": MessageLookupByLibrary.simpleMessage(
      "Kundenbewertungen",
    ),
    "customizeBrandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Passen Sie die Primärfarbe Ihrer Marke an",
    ),
    "customizeCardRadius": MessageLookupByLibrary.simpleMessage(
      "Passen Sie die Rundung Ihrer Artikelkarten an",
    ),
    "customizeWebsiteBackground": MessageLookupByLibrary.simpleMessage(
      "Passen Sie die Hintergrundfarbe Ihrer Website an",
    ),
    "customizeWebsiteFont": MessageLookupByLibrary.simpleMessage(
      "Passen Sie den Schriftstil Ihrer Website an",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("Dunkelmodus"),
    "darkModeDescription": MessageLookupByLibrary.simpleMessage(
      "Aktivieren Sie das dunkle Design für eine bessere Darstellung",
    ),
    "dataDrivenDecisions": MessageLookupByLibrary.simpleMessage(
      "Datenbasierte Entscheidungen",
    ),
    "dataDrivenDecisionsDescription": MessageLookupByLibrary.simpleMessage(
      "Verstehen Sie, worauf Ihre Kunden Appetit haben. Verfolgen Sie Menüaufrufe und beliebte Artikel, um Ihren Umsatz zu maximieren",
    ),
    "dataError": MessageLookupByLibrary.simpleMessage("Datenfehler"),
    "daysAgo": m6,
    "defaultLanguage": MessageLookupByLibrary.simpleMessage("Standard"),
    "delete": MessageLookupByLibrary.simpleMessage("Löschen"),
    "deleteBanner": MessageLookupByLibrary.simpleMessage("Banner löschen"),
    "deleteBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "Möchten Sie dieses Banner wirklich löschen?",
    ),
    "deleteExpiredBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "Möchten Sie dieses abgelaufene Banner wirklich dauerhaft löschen?",
    ),
    "deleteItem": MessageLookupByLibrary.simpleMessage("Artikel löschen"),
    "deleteItemConfirmation": MessageLookupByLibrary.simpleMessage(
      "Sind Sie sicher, dass Sie diesen Artikel löschen möchten? \nDiese Aktion kann nicht rückgängig gemacht werden.",
    ),
    "deleteOffer": MessageLookupByLibrary.simpleMessage("Angebot löschen"),
    "deleteOfferConfirmation": MessageLookupByLibrary.simpleMessage(
      "Möchten Sie dieses Angebot wirklich löschen? \nDiese Aktion kann nicht rückgängig gemacht werden.",
    ),
    "deleteOfferConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "Angebot löschen",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Beschreibung"),
    "descriptionHint": MessageLookupByLibrary.simpleMessage(
      "Beschreiben Sie Zutaten, Allergene oder Zubereitung...",
    ),
    "descriptionOptional": MessageLookupByLibrary.simpleMessage(
      "Beschreibung (optional)",
    ),
    "differentPrice": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie einen anderen Preis ein",
    ),
    "discountLessThanOriginal": MessageLookupByLibrary.simpleMessage(
      "Der reduzierte Preis muss niedriger als der ursprüngliche Preis sein",
    ),
    "discountPercentage": m7,
    "discountedPrice": MessageLookupByLibrary.simpleMessage(
      "Reduzierter Preis",
    ),
    "discountedPriceHint": MessageLookupByLibrary.simpleMessage(
      "Neuen Preis eingeben (z. B. 19,99)",
    ),
    "displaySetting": MessageLookupByLibrary.simpleMessage(
      "Anzeigeeinstellung",
    ),
    "dynamicContentDescription": MessageLookupByLibrary.simpleMessage(
      "Binden Sie Ihre Kunden mit dynamischen Inhalten",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Bearbeiten"),
    "editBanner": MessageLookupByLibrary.simpleMessage("Banner bearbeiten"),
    "editCategory": MessageLookupByLibrary.simpleMessage(
      "Kategorie bearbeiten",
    ),
    "editItem": MessageLookupByLibrary.simpleMessage("Artikel bearbeiten"),
    "editItemDetails": MessageLookupByLibrary.simpleMessage(
      "Artikeldetails bearbeiten",
    ),
    "editOffer": MessageLookupByLibrary.simpleMessage("Angebot bearbeiten"),
    "editOfferTitle": MessageLookupByLibrary.simpleMessage(
      "Angebot bearbeiten",
    ),
    "email": MessageLookupByLibrary.simpleMessage("E-Mail"),
    "emailAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "Ein Konto mit dieser E-Mail-Adresse existiert bereits.",
    ),
    "emailNotConfirmed": MessageLookupByLibrary.simpleMessage(
      "Bitte bestätigen Sie Ihre E-Mail-Adresse, bevor Sie sich anmelden.",
    ),
    "emailNotFound": MessageLookupByLibrary.simpleMessage(
      "E-Mail nicht gefunden",
    ),
    "emailNotFoundDescription": MessageLookupByLibrary.simpleMessage(
      "Wir konnten Ihre E-Mail-Adresse nicht finden",
    ),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "E-Mail erforderlich",
    ),
    "enableShadow": MessageLookupByLibrary.simpleMessage("Schatten aktivieren"),
    "endDate": MessageLookupByLibrary.simpleMessage("Enddatum"),
    "ended": m8,
    "enterCategoryName": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie einen Kategorienamen ein",
    ),
    "enterCountryNameOrCode": MessageLookupByLibrary.simpleMessage(
      "Geben Sie den Ländernamen oder -code ein",
    ),
    "enterDescription": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie die Beschreibung ein",
    ),
    "enterDiscountedPrice": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie einen reduzierten Preis ein",
    ),
    "enterItemName": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie den Artikelnamen ein",
    ),
    "enterOfferName": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie den Angebotsnamen ein",
    ),
    "enterPrice": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie den Preis ein",
    ),
    "enterRestaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Geben Sie die Restaurantadresse ein",
    ),
    "enterRestaurantName": MessageLookupByLibrary.simpleMessage(
      "Geben Sie den Restaurantnamen ein",
    ),
    "enterVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Bestätigungscode eingeben",
    ),
    "enterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihre E-Mail-Adresse ein",
    ),
    "enterYourFullName": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihren vollständigen Namen ein",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihr Passwort ein",
    ),
    "enterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihre Telefonnummer ein",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Fehler"),
    "errorLoadingBanners": MessageLookupByLibrary.simpleMessage(
      "Fehler beim Laden der Banner",
    ),
    "errorLoadingTopItems": MessageLookupByLibrary.simpleMessage(
      "Top-Artikel konnten nicht geladen werden",
    ),
    "eventsBreakdown": MessageLookupByLibrary.simpleMessage(
      "Ereignisaufschlüsselung",
    ),
    "eventsBreakdownDescription": MessageLookupByLibrary.simpleMessage(
      "Erfasste Kundeninteraktionen im ausgewählten Zeitraum",
    ),
    "expirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Ablaufdatum und -zeit (optional)",
    ),
    "expired": MessageLookupByLibrary.simpleMessage("Abgelaufen"),
    "expires": m9,
    "failedToLoadAnalytics": MessageLookupByLibrary.simpleMessage(
      "Analysen konnten nicht geladen werden",
    ),
    "failedToLoadBanners": MessageLookupByLibrary.simpleMessage(
      "Banner konnten nicht geladen werden",
    ),
    "failedToLoadCategories": MessageLookupByLibrary.simpleMessage(
      "Kategorien konnten nicht geladen werden",
    ),
    "failedToLoadCustomizations": MessageLookupByLibrary.simpleMessage(
      "Anpassungen konnten nicht geladen werden",
    ),
    "failedToLoadItems": m10,
    "failedToLoadReviews": MessageLookupByLibrary.simpleMessage(
      "Bewertungen konnten nicht geladen werden",
    ),
    "failedToOpenInBrowser": MessageLookupByLibrary.simpleMessage(
      "Öffnen im Browser fehlgeschlagen",
    ),
    "favoritesCount": MessageLookupByLibrary.simpleMessage("Favoriten"),
    "favoritesShortLabel": m11,
    "featureAnalyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Vollständige Analysen & Filter",
    ),
    "featureBundleOffers": MessageLookupByLibrary.simpleMessage(
      "Paketangebote",
    ),
    "featureCustomerReviews": MessageLookupByLibrary.simpleMessage(
      "Kundenbewertungen",
    ),
    "featureItemDiscounts": MessageLookupByLibrary.simpleMessage(
      "Artikelrabatte",
    ),
    "featureLockedError": MessageLookupByLibrary.simpleMessage(
      "Diese Funktion erfordert ein aktives RestoQR Pro-Abonnement.",
    ),
    "featureLockedExpired": m12,
    "featureLockedExpiredWithDate": m13,
    "featureLockedLimitExpired": m14,
    "featureLockedLimitReached": m15,
    "featureLockedNotSubscribed": m16,
    "featureLockedOnHold": m17,
    "featureLockedTitle": m18,
    "featureMenuCategories": MessageLookupByLibrary.simpleMessage(
      "Menükategorien",
    ),
    "featureMenuItems": MessageLookupByLibrary.simpleMessage("Menüartikel"),
    "featurePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Werbebanner",
    ),
    "featureQrPrintPdf": MessageLookupByLibrary.simpleMessage(
      "QR-Druck & PDF-Export",
    ),
    "featureWebsiteTheme": MessageLookupByLibrary.simpleMessage(
      "Website-Design-Anpassung",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage(
      "Die angeforderte Datei wurde nicht gefunden.",
    ),
    "fileTooLarge": MessageLookupByLibrary.simpleMessage(
      "Die Datei ist zu groß. Bitte laden Sie eine kleinere Datei hoch.",
    ),
    "fileUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Die Datei konnte nicht hochgeladen werden. Bitte überprüfen Sie Ihre Verbindung.",
    ),
    "fillItemDetails": MessageLookupByLibrary.simpleMessage(
      "Geben Sie den Namen, den Preis und eine kurze Beschreibung ein",
    ),
    "fontClean": MessageLookupByLibrary.simpleMessage("Klar"),
    "fontElegant": MessageLookupByLibrary.simpleMessage("Elegant"),
    "fontModern": MessageLookupByLibrary.simpleMessage("Modern"),
    "fontStyle": MessageLookupByLibrary.simpleMessage("Schriftstil"),
    "fontStylePreview": MessageLookupByLibrary.simpleMessage(
      "Vorschau des Schriftstils",
    ),
    "fontStylePreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Sehen Sie, wie die ausgewählte Schrift in Ihrem Menü wirkt",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "Passwort vergessen?",
    ),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihre E-Mail-Adresse ein. Wir senden Ihnen einen OTP-Code zum Zurücksetzen Ihres Passworts.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Passwort vergessen",
    ),
    "freePromoBannerMessage": m19,
    "freeTrialAvailable": MessageLookupByLibrary.simpleMessage(
      "Inklusive kostenloser Testphase",
    ),
    "generateQrCodes": MessageLookupByLibrary.simpleMessage(
      "QR-Codes erstellen",
    ),
    "generateQrCodesDescription": MessageLookupByLibrary.simpleMessage(
      "Erstellen Sie einzigartige QR-Codes für Ihre Menüs, die Kunden scannen können, um sofort darauf zuzugreifen",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("Loslegen"),
    "goToDashboard": MessageLookupByLibrary.simpleMessage("Zum Dashboard"),
    "goToLogin": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "grilledSalmon": MessageLookupByLibrary.simpleMessage(
      "Gegrillter Lachs — 18,99 \$",
    ),
    "hidden": MessageLookupByLibrary.simpleMessage("Ausgeblendet"),
    "home": MessageLookupByLibrary.simpleMessage("Startseite"),
    "hoursAgo": m20,
    "imageCompressionFailed": MessageLookupByLibrary.simpleMessage(
      "Das ausgewählte Bild konnte nicht verarbeitet werden. Bitte versuchen Sie ein anderes Foto.",
    ),
    "imageMustBeLessThanFiveMb": MessageLookupByLibrary.simpleMessage(
      "Das Bild muss kleiner als 5 MB sein",
    ),
    "imagesRequired": MessageLookupByLibrary.simpleMessage(
      "Bilder erforderlich",
    ),
    "incorrectCredentials": MessageLookupByLibrary.simpleMessage(
      "Falsche E-Mail-Adresse oder falsches Passwort. Bitte versuchen Sie es erneut.",
    ),
    "ingredientCount": m21,
    "ingredientHint": MessageLookupByLibrary.simpleMessage(
      "z. B. Hähnchen, Reis, Gemüse",
    ),
    "ingredientLabel": m22,
    "ingredientPerLine": MessageLookupByLibrary.simpleMessage(
      "Eine Zutat pro Zeile für übersichtliche Menüs.",
    ),
    "ingredientsCount": m23,
    "ingredientsDescription": MessageLookupByLibrary.simpleMessage(
      "Listen Sie die wichtigsten Zutaten auf, damit Kunden Ernährungswünsche oder Allergien berücksichtigen können",
    ),
    "ingredientsOptional": MessageLookupByLibrary.simpleMessage(
      "Zutaten (optional)",
    ),
    "ingredientsTip": MessageLookupByLibrary.simpleMessage(
      "Tipp: Lassen Sie ein Feld leer, um es zu überspringen.",
    ),
    "insufficientFunds": MessageLookupByLibrary.simpleMessage(
      "Ihr Guthaben reicht für diese Aktion nicht aus.",
    ),
    "interactionsLabel": m24,
    "invalidEmail": MessageLookupByLibrary.simpleMessage(
      "Ungültige E-Mail-Adresse",
    ),
    "invalidNumber": MessageLookupByLibrary.simpleMessage("Ungültige Nummer"),
    "invalidOperationState": MessageLookupByLibrary.simpleMessage(
      "Der Vorgang kann aufgrund eines ungültigen Zustands nicht fortgesetzt werden.",
    ),
    "itemAdded": MessageLookupByLibrary.simpleMessage("Artikel hinzugefügt"),
    "itemAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Der Artikel wurde erfolgreich zu Ihrem Menü hinzugefügt.",
    ),
    "itemCartLabel": MessageLookupByLibrary.simpleMessage(
      "Gerichte im Warenkorb",
    ),
    "itemDeleted": MessageLookupByLibrary.simpleMessage("Artikel gelöscht"),
    "itemDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Der Artikel wurde erfolgreich aus Ihrem Menü gelöscht.",
    ),
    "itemDetails": MessageLookupByLibrary.simpleMessage("Artikeldetails"),
    "itemFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Gericht-Favoriten",
    ),
    "itemImages": MessageLookupByLibrary.simpleMessage("Artikelbilder"),
    "itemInstructions": MessageLookupByLibrary.simpleMessage(
      "Tippen Sie auf einen Artikel, um Details anzuzeigen oder Änderungen vorzunehmen",
    ),
    "itemName": MessageLookupByLibrary.simpleMessage("Artikelname"),
    "itemNameHint": MessageLookupByLibrary.simpleMessage(
      "z. B. Hähnchen-Alfredo-Pasta",
    ),
    "itemUpdated": MessageLookupByLibrary.simpleMessage("Artikel aktualisiert"),
    "itemUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Der Artikel wurde erfolgreich in Ihrem Menü aktualisiert.",
    ),
    "itemViews": MessageLookupByLibrary.simpleMessage("Artikelaufrufe"),
    "itemViewsCount": m25,
    "itemVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Steuern Sie, ob dieser Artikel für Kunden sichtbar ist",
    ),
    "itemVisibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Artikel für Kunden sichtbar",
    ),
    "items": MessageLookupByLibrary.simpleMessage("Artikel"),
    "itemsCount": m26,
    "justNow": MessageLookupByLibrary.simpleMessage("Gerade eben"),
    "language": MessageLookupByLibrary.simpleMessage("Sprache"),
    "last30Days": MessageLookupByLibrary.simpleMessage("30 Tage"),
    "last7Days": MessageLookupByLibrary.simpleMessage("7 Tage"),
    "later": MessageLookupByLibrary.simpleMessage("Später"),
    "leaderboard": MessageLookupByLibrary.simpleMessage("Rangliste"),
    "leaderboardDescription": MessageLookupByLibrary.simpleMessage(
      "Artikel nach Gesamtaufrufen in Ihrem Menü sortiert",
    ),
    "limitedTimeOffer": MessageLookupByLibrary.simpleMessage(
      "Zeitlich begrenztes Angebot (optional)",
    ),
    "live": MessageLookupByLibrary.simpleMessage("Live"),
    "login": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "loginFailed": MessageLookupByLibrary.simpleMessage(
      "Anmeldung fehlgeschlagen",
    ),
    "logoRequired": MessageLookupByLibrary.simpleMessage("Logo erforderlich"),
    "makeBannerLive": MessageLookupByLibrary.simpleMessage(
      "Banner jetzt veröffentlichen?",
    ),
    "manageInGooglePlay": MessageLookupByLibrary.simpleMessage(
      "In Google Play verwalten",
    ),
    "manageItem": MessageLookupByLibrary.simpleMessage("Artikel verwalten"),
    "manageMultipleBranches": MessageLookupByLibrary.simpleMessage(
      "Mehrere Filialen verwalten",
    ),
    "manageMultipleBranchesDescription": MessageLookupByLibrary.simpleMessage(
      "Verwalten Sie Menüs, Preise und QR-Codes für alle Ihre Standorte über ein einziges Dashboard.",
    ),
    "manageNotificationPreferences": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungseinstellungen verwalten",
    ),
    "manageOffer": MessageLookupByLibrary.simpleMessage("Angebot verwalten"),
    "managePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Verwalten Sie Werbebanner und Anzeigen",
    ),
    "mandatoryUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "Eine neue Version von RestoQR ist verfügbar. Bitte aktualisieren Sie die App, um sie weiter zu verwenden.",
    ),
    "marketingAndPromotions": MessageLookupByLibrary.simpleMessage(
      "Marketing & Werbeaktionen",
    ),
    "menuCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Verwalten Sie Ihre Menükategorien und deren Artikel",
    ),
    "menuInteractionsDescription": MessageLookupByLibrary.simpleMessage(
      "Bleiben Sie über Interaktionen mit Ihrem Menü informiert",
    ),
    "menuUrlCopied": MessageLookupByLibrary.simpleMessage(
      "Menü-URL in die Zwischenablage kopiert",
    ),
    "menuVisits": MessageLookupByLibrary.simpleMessage("Menübesuche"),
    "minutesAgo": m27,
    "missingRelatedData": MessageLookupByLibrary.simpleMessage(
      "Der Vorgang ist fehlgeschlagen, weil erforderliche Daten fehlen.",
    ),
    "moreComponentsInfo": MessageLookupByLibrary.simpleMessage(
      "In zukünftigen Updates werden weitere Komponenten hinzugefügt!",
    ),
    "myMenu": MessageLookupByLibrary.simpleMessage("Mein Menü"),
    "newMenuVisits": MessageLookupByLibrary.simpleMessage("Neue Menübesuche"),
    "newToRestoQr": MessageLookupByLibrary.simpleMessage("Neu bei RestoQR?"),
    "next": MessageLookupByLibrary.simpleMessage("Weiter"),
    "noActiveBanners": MessageLookupByLibrary.simpleMessage(
      "Keine aktiven Banner",
    ),
    "noActiveBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Sie haben derzeit keine aktiven Banner.",
    ),
    "noActiveBannersTitle": MessageLookupByLibrary.simpleMessage(
      "Keine aktiven Banner",
    ),
    "noAnalyticsActivity": MessageLookupByLibrary.simpleMessage(
      "Keine Aktivitäten in diesem Zeitraum erfasst",
    ),
    "noBanners": MessageLookupByLibrary.simpleMessage("Keine Banner"),
    "noBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Sie haben derzeit keine Banner. Fügen Sie welche hinzu, um Ihre Menüpunkte zu bewerben!",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Keine Kategorien gefunden",
    ),
    "noCategoriesYet": MessageLookupByLibrary.simpleMessage(
      "Noch keine Kategorien",
    ),
    "noCompletedBanners": MessageLookupByLibrary.simpleMessage(
      "Keine abgeschlossenen Banner",
    ),
    "noCompletedBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Abgelaufene Banner werden hier angezeigt.",
    ),
    "noDiscount": MessageLookupByLibrary.simpleMessage("Kein Rabatt"),
    "noExpiration": MessageLookupByLibrary.simpleMessage("Kein Ablaufdatum"),
    "noExpirationDate": MessageLookupByLibrary.simpleMessage(
      "Kein Ablaufdatum",
    ),
    "noItems": MessageLookupByLibrary.simpleMessage("Keine Artikel"),
    "noItemsAvailable": MessageLookupByLibrary.simpleMessage(
      "Keine Artikel zum Hinzufügen zu diesem Angebot verfügbar.",
    ),
    "noItemsFound": MessageLookupByLibrary.simpleMessage(
      "Keine Artikel gefunden",
    ),
    "noItemsInCategory": MessageLookupByLibrary.simpleMessage(
      "Keine Artikel in dieser Kategorie gefunden",
    ),
    "noItemsToDisplay": MessageLookupByLibrary.simpleMessage(
      "Keine Artikel zum Anzeigen vorhanden.",
    ),
    "noOffersYet": MessageLookupByLibrary.simpleMessage("Noch keine Angebote"),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "Derzeit sind keine Abonnementpläne verfügbar.",
    ),
    "noRedirect": MessageLookupByLibrary.simpleMessage("Keine Weiterleitung"),
    "noRedirectLink": MessageLookupByLibrary.simpleMessage(
      "Kein Weiterleitungslink",
    ),
    "noReviewsForFilter": MessageLookupByLibrary.simpleMessage(
      "Noch keine Bewertungen mit dieser Sterneanzahl",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage(
      "Noch keine Bewertungen",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Nicht jetzt"),
    "notificationSettings": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungseinstellungen",
    ),
    "notificationSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Die hier vorgenommenen Änderungen betreffen nur die Benachrichtigungen dieses Geräts.",
    ),
    "offerActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Angebot erfolgreich aktiviert",
    ),
    "offerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Angebot erfolgreich hinzugefügt",
    ),
    "offerCartLabel": MessageLookupByLibrary.simpleMessage(
      "Angebote im Warenkorb",
    ),
    "offerDeactivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Angebot erfolgreich deaktiviert",
    ),
    "offerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Angebot erfolgreich gelöscht",
    ),
    "offerDetails": MessageLookupByLibrary.simpleMessage("Angebotsdetails"),
    "offerDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Fügen Sie die Details hinzu, die Kunden über dieses Angebot wissen müssen",
    ),
    "offerInstructions": MessageLookupByLibrary.simpleMessage(
      "Tippen Sie auf ein Angebot, um Details anzuzeigen oder Änderungen vorzunehmen",
    ),
    "offerItems": MessageLookupByLibrary.simpleMessage("Angebotsartikel"),
    "offerItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Listen Sie die im Angebot enthaltenen Artikel auf",
    ),
    "offerName": MessageLookupByLibrary.simpleMessage("Angebotsname"),
    "offerNameHint": MessageLookupByLibrary.simpleMessage(
      "z. B. Big-Meal-Kombi",
    ),
    "offerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Angebot erfolgreich aktualisiert",
    ),
    "offerViewsLabel": MessageLookupByLibrary.simpleMessage("Angebotsaufrufe"),
    "offers": MessageLookupByLibrary.simpleMessage("Angebote"),
    "offlineProMutationBlocked": MessageLookupByLibrary.simpleMessage(
      "Bitte verbinden Sie sich wieder mit dem Internet, um Ihr Pro-Abonnement vor dieser Änderung zu bestätigen.",
    ),
    "open": MessageLookupByLibrary.simpleMessage("Öffnen"),
    "openQrCodeInBrowserError": MessageLookupByLibrary.simpleMessage(
      "Beim Versuch, den QR-Code im Browser zu öffnen, ist ein Fehler aufgetreten.",
    ),
    "openTime": MessageLookupByLibrary.simpleMessage("Öffnungszeit"),
    "openTimeRequired": MessageLookupByLibrary.simpleMessage(
      "Öffnungszeit ist erforderlich",
    ),
    "openingHours": MessageLookupByLibrary.simpleMessage("Öffnungszeiten"),
    "operationTimeout": MessageLookupByLibrary.simpleMessage(
      "Zeitüberschreitung beim Vorgang. Bitte versuchen Sie es erneut.",
    ),
    "optionalUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "Eine neue Version von RestoQR ist verfügbar. Möchten Sie jetzt aktualisieren?",
    ),
    "orderNow": MessageLookupByLibrary.simpleMessage("Jetzt bestellen"),
    "otpRequired": MessageLookupByLibrary.simpleMessage("OTP erforderlich"),
    "otpSendFailed": MessageLookupByLibrary.simpleMessage(
      "Bestätigungscode konnte nicht gesendet werden. Bitte versuchen Sie es erneut.",
    ),
    "otpSent": MessageLookupByLibrary.simpleMessage("OTP gesendet"),
    "otpSentToEmail": MessageLookupByLibrary.simpleMessage(
      "Ein OTP wurde an Ihre E-Mail-Adresse gesendet",
    ),
    "otpVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "Ungültiger oder abgelaufener Bestätigungscode. Bitte versuchen Sie es erneut.",
    ),
    "outOfFive": m28,
    "ownedByOtherAccount": MessageLookupByLibrary.simpleMessage(
      "Dieses Google Play-Abonnement ist bereits mit einem anderen RestoQR-Konto verknüpft.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Passwort"),
    "passwordChangeFailed": MessageLookupByLibrary.simpleMessage(
      "Ihr Passwort konnte derzeit nicht aktualisiert werden. Bitte versuchen Sie es erneut.",
    ),
    "passwordChanged": MessageLookupByLibrary.simpleMessage(
      "Passwort geändert",
    ),
    "passwordChangedDescription": MessageLookupByLibrary.simpleMessage(
      "Herzlichen Glückwunsch, Ihr Kontopasswort wurde geändert. Sie können sich jetzt mit Ihrem neuen Passwort anmelden",
    ),
    "passwordConfirmationRequired": MessageLookupByLibrary.simpleMessage(
      "Passwortbestätigung erforderlich",
    ),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Passwort erforderlich",
    ),
    "passwordRequirementsNotMet": MessageLookupByLibrary.simpleMessage(
      "Das Passwort muss alle unten stehenden Anforderungen erfüllen",
    ),
    "passwordTooShort": MessageLookupByLibrary.simpleMessage(
      "Ihr Passwort muss mindestens 6 Zeichen lang sein.",
    ),
    "passwordsNotIdentical": MessageLookupByLibrary.simpleMessage(
      "Die Passwörter stimmen nicht überein",
    ),
    "paymentIssueBannerGrace": MessageLookupByLibrary.simpleMessage(
      "Ihre Verlängerung konnte nicht verarbeitet werden. Aktualisieren Sie Ihre Zahlungsmethode in Google Play, um Pro zu behalten.",
    ),
    "paymentIssueBannerHold": MessageLookupByLibrary.simpleMessage(
      "Ihr Abonnement ist wegen eines Zahlungsproblems pausiert. Aktualisieren Sie Ihre Zahlungsmethode in Google Play, um Pro wiederherzustellen.",
    ),
    "paymentIssueBannerTitle": MessageLookupByLibrary.simpleMessage(
      "Aktion erforderlich: Zahlungsproblem",
    ),
    "paymentPendingDescription": MessageLookupByLibrary.simpleMessage(
      "Ihre Zahlung wird von Google Play verarbeitet. Der Zugang wird nach Bestätigung automatisch freigeschaltet.",
    ),
    "paymentPendingTitle": MessageLookupByLibrary.simpleMessage(
      "Zahlung ausstehend",
    ),
    "permissionDenied": MessageLookupByLibrary.simpleMessage(
      "Sie haben keine Berechtigung, diese Aktion auszuführen.",
    ),
    "personalizeMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Personalisieren Sie das Erscheinungsbild Ihres digitalen Menüs für Kunden",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Telefonnummer"),
    "phoneRequired": MessageLookupByLibrary.simpleMessage(
      "Telefonnummer erforderlich",
    ),
    "pickAColor": MessageLookupByLibrary.simpleMessage("Farbe auswählen"),
    "planBadgeExpired": MessageLookupByLibrary.simpleMessage("Abgelaufen"),
    "planBadgeFree": MessageLookupByLibrary.simpleMessage("Kostenloser Plan"),
    "planBadgeFreeLaunch": MessageLookupByLibrary.simpleMessage(
      "Kostenloser Startzugang",
    ),
    "planBadgePaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Zahlungsproblem",
    ),
    "planBadgePro": MessageLookupByLibrary.simpleMessage("Pro"),
    "planBadgeProTrial": MessageLookupByLibrary.simpleMessage("Pro-Testphase"),
    "planLimitReachedError": MessageLookupByLibrary.simpleMessage(
      "Sie haben das Limit Ihres aktuellen Plans erreicht. Upgraden Sie auf Pro, um mehr hinzuzufügen.",
    ),
    "platformUpdatesDescription": MessageLookupByLibrary.simpleMessage(
      "Plattformupdates und Leistungsverbesserungen",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie Ihren Namen ein",
    ),
    "preferedLanguage": MessageLookupByLibrary.simpleMessage(
      "Bevorzugte Sprache",
    ),
    "preferedLanguageDescription": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie die bevorzugte Sprache für Ihre App-Erfahrung",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Vorschau"),
    "previewBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Vorschau der Hintergrundfarbe",
    ),
    "price": MessageLookupByLibrary.simpleMessage("Preis"),
    "priceHint": MessageLookupByLibrary.simpleMessage("z. B. 12,99"),
    "priceTag": MessageLookupByLibrary.simpleMessage("Preisschild"),
    "primaryColorPreview": MessageLookupByLibrary.simpleMessage(
      "Vorschau der Primärfarbe",
    ),
    "primaryColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Sehen Sie, wie Ihre Markenfarbe auf wichtigen Elementen wirkt",
    ),
    "print": MessageLookupByLibrary.simpleMessage("Drucken"),
    "printFailed": MessageLookupByLibrary.simpleMessage(
      "Drucken fehlgeschlagen",
    ),
    "procedureError": MessageLookupByLibrary.simpleMessage("Prozedurfehler"),
    "procedureExecutionFailed": MessageLookupByLibrary.simpleMessage(
      "Beim Ausführen der angeforderten Prozedur ist ein Problem aufgetreten.",
    ),
    "procedurePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Ihnen fehlen die erforderlichen Berechtigungen, um diese Prozedur auszuführen.",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profileDetails": MessageLookupByLibrary.simpleMessage("Profildetails"),
    "profileDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Profilinformationen anzeigen und bearbeiten",
    ),
    "profileSettings": MessageLookupByLibrary.simpleMessage(
      "Profileinstellungen",
    ),
    "profileUpdated": MessageLookupByLibrary.simpleMessage(
      "Profil aktualisiert",
    ),
    "profileUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Ihre Profilinformationen wurden erfolgreich aktualisiert.",
    ),
    "promoClicks": MessageLookupByLibrary.simpleMessage(
      "Klicks auf Werbeaktionen",
    ),
    "promotionalBanners": MessageLookupByLibrary.simpleMessage("Werbebanner"),
    "purchaseCanceled": MessageLookupByLibrary.simpleMessage(
      "Der Kauf wurde abgebrochen.",
    ),
    "purchaseVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "Ihr Kauf konnte derzeit nicht bestätigt werden. Bitte versuchen Sie es gleich erneut.",
    ),
    "qrCode": MessageLookupByLibrary.simpleMessage("QR-Code"),
    "qrCodeActionsDescription": MessageLookupByLibrary.simpleMessage(
      "Teilen oder speichern Sie Ihren QR-Code, um Ihr Menü zu bewerben",
    ),
    "qrCodeInfo": MessageLookupByLibrary.simpleMessage(
      "Durch das Scannen gelangen Kunden direkt zum digitalen Menü Ihres Restaurants",
    ),
    "qrPrintErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Beim Drucken des QR-Codes ist ein Fehler aufgetreten. Bitte versuchen Sie es erneut.",
    ),
    "qrSaveErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Beim Speichern des QR-Codes in Ihrer Galerie ist ein Fehler aufgetreten. Bitte versuchen Sie es erneut.",
    ),
    "qrScanNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Erhalten Sie Benachrichtigungen, wenn jemand Ihren QR-Code scannt",
    ),
    "qrShareErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Beim Teilen der QR-Code-URL ist ein Fehler aufgetreten. Bitte versuchen Sie es erneut.",
    ),
    "quickBrownFox": MessageLookupByLibrary.simpleMessage(
      "Der schnelle braune Fuchs",
    ),
    "ratingsAndReviews": MessageLookupByLibrary.simpleMessage(
      "Bewertungen & Rezensionen",
    ),
    "ratingsAndReviewsDescription": MessageLookupByLibrary.simpleMessage(
      "Neueste Bewertungen und Feedback Ihrer Gäste",
    ),
    "recordAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Dieser Datensatz existiert bereits. Bitte verwenden Sie einen anderen.",
    ),
    "redirectToItemOptional": MessageLookupByLibrary.simpleMessage(
      "Zu Artikel weiterleiten (optional)",
    ),
    "reenterTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Geben Sie dasselbe Passwort erneut ein",
    ),
    "registerRestaurant": MessageLookupByLibrary.simpleMessage(
      "Restaurant registrieren",
    ),
    "registerRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Schließen Sie sich Tausenden von Gastronomiebetrieben an. Richten Sie Ihr Profil ein, laden Sie Ihr Logo hoch und machen Sie sich bereit für den digitalen Service.",
    ),
    "removeDiscount": MessageLookupByLibrary.simpleMessage("Rabatt entfernen"),
    "removeDiscountConfirmation": MessageLookupByLibrary.simpleMessage(
      "Möchten Sie den Rabatt wirklich von diesem Artikel entfernen?",
    ),
    "removeDiscountTitle": MessageLookupByLibrary.simpleMessage(
      "Rabatt entfernen",
    ),
    "renewPlan": MessageLookupByLibrary.simpleMessage("Plan verlängern"),
    "republishBanner": MessageLookupByLibrary.simpleMessage(
      "Banner erneut veröffentlichen",
    ),
    "requestProcessingFailed": MessageLookupByLibrary.simpleMessage(
      "Bei der Verarbeitung Ihrer Anfrage ist ein Fehler aufgetreten.",
    ),
    "requestTimedOut": MessageLookupByLibrary.simpleMessage(
      "Zeitüberschreitung der Anfrage",
    ),
    "requestTooSlow": MessageLookupByLibrary.simpleMessage(
      "Der Vorgang hat zu lange gedauert. Bitte überprüfen Sie Ihre Verbindungsgeschwindigkeit oder versuchen Sie es später erneut.",
    ),
    "resendCode": MessageLookupByLibrary.simpleMessage("Code erneut senden"),
    "resendCodeIn": MessageLookupByLibrary.simpleMessage(
      "Code erneut senden in:",
    ),
    "restQrTagline": MessageLookupByLibrary.simpleMessage(
      "Ihr Restaurant, nur einen Scan entfernt.",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage("App neu starten"),
    "restaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Restaurantadresse",
    ),
    "restaurantAddressRequired": MessageLookupByLibrary.simpleMessage(
      "Restaurantadresse erforderlich",
    ),
    "restaurantFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Restaurant-Favoriten",
    ),
    "restaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Restaurantstandort",
    ),
    "restaurantLocationRequired": MessageLookupByLibrary.simpleMessage(
      "Restaurantstandort erforderlich",
    ),
    "restaurantName": MessageLookupByLibrary.simpleMessage("Restaurantname"),
    "restaurantNameHint": MessageLookupByLibrary.simpleMessage(
      "Geben Sie den Namen Ihres Restaurants ein",
    ),
    "restaurantNameRequired": MessageLookupByLibrary.simpleMessage(
      "Restaurantname erforderlich",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Käufe wiederherstellen",
    ),
    "restorePurchasesEmpty": MessageLookupByLibrary.simpleMessage(
      "Keine aktiven Abonnements für dieses Google Play-Konto gefunden",
    ),
    "restorePurchasesSuccess": MessageLookupByLibrary.simpleMessage(
      "Käufe wiederhergestellt",
    ),
    "salmonDescription": MessageLookupByLibrary.simpleMessage(
      "Frisches Atlantiklachsfilet mit Zitronenbuttersauce.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Speichern"),
    "saveCategory": MessageLookupByLibrary.simpleMessage("Kategorie speichern"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Änderungen speichern"),
    "saveDataFailed": MessageLookupByLibrary.simpleMessage(
      "Beim Speichern Ihrer Daten ist ein Problem aufgetreten.",
    ),
    "saveFailed": MessageLookupByLibrary.simpleMessage(
      "Speichern fehlgeschlagen",
    ),
    "saveItem": MessageLookupByLibrary.simpleMessage("Artikel speichern"),
    "saveOffer": MessageLookupByLibrary.simpleMessage("Angebot speichern"),
    "saveToGallery": MessageLookupByLibrary.simpleMessage(
      "In Galerie speichern",
    ),
    "savedToGalleryDescription": MessageLookupByLibrary.simpleMessage(
      "Das Bild Ihres QR-Codes wurde in der Galerie Ihres Geräts gespeichert.",
    ),
    "searchCountry": MessageLookupByLibrary.simpleMessage("Land suchen"),
    "secureAccountAccess": MessageLookupByLibrary.simpleMessage(
      "Sicherer Kontozugriff",
    ),
    "securityPlatformUpdates": MessageLookupByLibrary.simpleMessage(
      "Sicherheits- und Plattformupdates",
    ),
    "select": MessageLookupByLibrary.simpleMessage("Auswählen"),
    "selectCloseTime": MessageLookupByLibrary.simpleMessage(
      "Schließzeit wählen",
    ),
    "selectDateRange": MessageLookupByLibrary.simpleMessage(
      "Zeitraum auswählen",
    ),
    "selectDateTime": MessageLookupByLibrary.simpleMessage(
      "Datum und Uhrzeit auswählen",
    ),
    "selectFont": MessageLookupByLibrary.simpleMessage("Schrift auswählen"),
    "selectMenuItem": MessageLookupByLibrary.simpleMessage(
      "Menüpunkt auswählen",
    ),
    "selectOfferItems": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie die Artikel dieses Angebots aus",
    ),
    "selectOpenTime": MessageLookupByLibrary.simpleMessage(
      "Öffnungszeit wählen",
    ),
    "selectRestaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Tippen Sie, um den Restaurantstandort auszuwählen",
    ),
    "selectYourRestaurant": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie Ihr Restaurant",
    ),
    "serverFunctionNotFound": MessageLookupByLibrary.simpleMessage(
      "Die angeforderte Serverfunktion wurde nicht gefunden.",
    ),
    "serverTimeout": MessageLookupByLibrary.simpleMessage(
      "Der Server hat zu lange für eine Antwort gebraucht. Bitte versuchen Sie es erneut.",
    ),
    "serverTrouble": MessageLookupByLibrary.simpleMessage(
      "Unsere Server haben derzeit Probleme. Wir arbeiten daran.",
    ),
    "serverUnreachable": MessageLookupByLibrary.simpleMessage(
      "Der Server ist nicht erreichbar. Bitte überprüfen Sie Ihre Internetverbindung und versuchen Sie es erneut.",
    ),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Der gewünschte Dienst ist derzeit nicht verfügbar.",
    ),
    "setDateTimeForOffer": MessageLookupByLibrary.simpleMessage(
      "Legen Sie ein Start- und Enddatum für dieses Angebot fest",
    ),
    "share": MessageLookupByLibrary.simpleMessage("Teilen"),
    "shareFailed": MessageLookupByLibrary.simpleMessage(
      "Teilen fehlgeschlagen",
    ),
    "shareQrCodeImage": MessageLookupByLibrary.simpleMessage(
      "QR-Code-Bild teilen",
    ),
    "shareUrl": MessageLookupByLibrary.simpleMessage("URL teilen"),
    "showAll": MessageLookupByLibrary.simpleMessage("Alle anzeigen"),
    "signInFailed": MessageLookupByLibrary.simpleMessage(
      "Die Anmeldung ist fehlgeschlagen. Bitte versuchen Sie es später erneut.",
    ),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "Melden Sie sich an, um Ihr Restaurant weiter zu verwalten.",
    ),
    "signOut": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "signOutConfirmation": MessageLookupByLibrary.simpleMessage(
      "Möchten Sie sich wirklich abmelden?",
    ),
    "signUpFailed": MessageLookupByLibrary.simpleMessage(
      "Ihr Konto konnte derzeit nicht erstellt werden. Bitte versuchen Sie es erneut.",
    ),
    "signoutDescription": MessageLookupByLibrary.simpleMessage(
      "Sie müssen sich erneut anmelden, um auf Ihr Dashboard zuzugreifen.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("Startdatum"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("Abonnieren"),
    "subscriptionActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Ihre RestoQR Pro-Funktionen sind jetzt freigeschaltet!",
    ),
    "subscriptionActivatedTitle": MessageLookupByLibrary.simpleMessage(
      "Abonnement aktiviert",
    ),
    "subscriptionExpiredOn": m29,
    "subscriptionExpiresOn": m30,
    "subscriptionFreePromoActive": MessageLookupByLibrary.simpleMessage(
      "Kostenloser Pro-Zugang aktiv",
    ),
    "subscriptionFreePromoUntil": m31,
    "subscriptionPaymentOnHoldShort": MessageLookupByLibrary.simpleMessage(
      "Zahlungsproblem — Aktualisierung erforderlich",
    ),
    "subscriptionRenewsOn": m32,
    "subscriptionTrialEndsOn": m33,
    "subscriptionUpgradeToPro": MessageLookupByLibrary.simpleMessage(
      "Auf Pro upgraden",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Abonnements"),
    "success": MessageLookupByLibrary.simpleMessage("Erfolg"),
    "supportedImageFormats": MessageLookupByLibrary.simpleMessage(
      "Unterstützte Formate: JPG, PNG, JPEG",
    ),
    "switchPlan": MessageLookupByLibrary.simpleMessage("Plan wechseln"),
    "systemAndGrowth": MessageLookupByLibrary.simpleMessage(
      "System & Wachstum",
    ),
    "systemError": MessageLookupByLibrary.simpleMessage("Systemfehler"),
    "systemUpdates": MessageLookupByLibrary.simpleMessage("Systemupdates"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("Diesen Monat"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("Diese Woche"),
    "today": MessageLookupByLibrary.simpleMessage("Heute"),
    "tokenAccountMismatch": MessageLookupByLibrary.simpleMessage(
      "Dieses Abonnement gehört zu einem anderen Konto.",
    ),
    "topCategories": MessageLookupByLibrary.simpleMessage("Top-Kategorien"),
    "topCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Übersicht Ihrer Menükategorien",
    ),
    "topItems": MessageLookupByLibrary.simpleMessage("Top-Artikel"),
    "topItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Die meistaufgerufenen Artikel Ihres Menüs in dieser Woche",
    ),
    "topPerformingItems": MessageLookupByLibrary.simpleMessage("Top-Gerichte"),
    "topPerformingOffers": MessageLookupByLibrary.simpleMessage("Top-Angebote"),
    "totalClicks": m34,
    "totalEvents": MessageLookupByLibrary.simpleMessage("Ereignisse gesamt"),
    "totalMenuViews": MessageLookupByLibrary.simpleMessage(
      "Menüaufrufe insgesamt",
    ),
    "totalMenuVisits": MessageLookupByLibrary.simpleMessage(
      "Menübesuche insgesamt",
    ),
    "unexpectedError": MessageLookupByLibrary.simpleMessage(
      "Unerwarteter Fehler",
    ),
    "unexpectedErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Ein unerwarteter Fehler ist aufgetreten. Bitte versuchen Sie es später erneut.",
    ),
    "uniqueSessions": MessageLookupByLibrary.simpleMessage("Sitzungen"),
    "unsupportedFileFormat": MessageLookupByLibrary.simpleMessage(
      "Dieses Dateiformat wird nicht unterstützt.",
    ),
    "updateAvailable": MessageLookupByLibrary.simpleMessage("Update verfügbar"),
    "updateBanner": MessageLookupByLibrary.simpleMessage(
      "Banner aktualisieren",
    ),
    "updateDiscount": MessageLookupByLibrary.simpleMessage(
      "Rabatt aktualisieren",
    ),
    "updateLogo": MessageLookupByLibrary.simpleMessage("Logo aktualisieren"),
    "updateLogoDescription": MessageLookupByLibrary.simpleMessage(
      "Tippen Sie auf das Stiftsymbol, um Ihr Logo zu aktualisieren",
    ),
    "updateNow": MessageLookupByLibrary.simpleMessage("Jetzt aktualisieren"),
    "updatePaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Zahlungsmethode aktualisieren",
    ),
    "updating": MessageLookupByLibrary.simpleMessage("Wird aktualisiert..."),
    "uploadBannerImage": MessageLookupByLibrary.simpleMessage(
      "Bannerbild hochladen",
    ),
    "uploadCategoryImage": MessageLookupByLibrary.simpleMessage(
      "Kategoriebild hochladen",
    ),
    "uploadClearPhotos": MessageLookupByLibrary.simpleMessage(
      "Laden Sie klare Fotos hoch, um Kunden für diesen Artikel zu begeistern",
    ),
    "uploadError": MessageLookupByLibrary.simpleMessage("Uploadfehler"),
    "uploadFoodImages": MessageLookupByLibrary.simpleMessage(
      "Essensbilder hochladen",
    ),
    "uploadOfferImage": MessageLookupByLibrary.simpleMessage(
      "Angebotsbild hochladen",
    ),
    "uploadRestaurantLogo": MessageLookupByLibrary.simpleMessage(
      "Restaurantlogo hochladen",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("Benutzername"),
    "username": MessageLookupByLibrary.simpleMessage("Benutzername"),
    "usernameHint": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihren Benutzernamen ein",
    ),
    "usernameRequired": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie Ihren Benutzernamen ein",
    ),
    "verificationCodeIntro": MessageLookupByLibrary.simpleMessage(
      "Wir haben einen 4-stelligen Code gesendet an:\n",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Bestätigen"),
    "verifyEmail": MessageLookupByLibrary.simpleMessage("E-Mail bestätigen"),
    "version": m35,
    "versionLoading": MessageLookupByLibrary.simpleMessage(
      "RestoQR wird geladen...",
    ),
    "viewPlans": MessageLookupByLibrary.simpleMessage("Pläne ansehen"),
    "viewsShortLabel": m36,
    "visibleOfTotal": m37,
    "visibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Für Kunden sichtbar",
    ),
    "visibleToCustomersDescription": MessageLookupByLibrary.simpleMessage(
      "Sofort in Ihrem digitalen Menü veröffentlichen",
    ),
    "website": MessageLookupByLibrary.simpleMessage("Website"),
    "websiteChangesSaved": MessageLookupByLibrary.simpleMessage(
      "Ihre Änderungen wurden gespeichert und werden bald in Ihrem digitalen Menü angezeigt.",
    ),
    "websiteCustomization": MessageLookupByLibrary.simpleMessage(
      "Website-Anpassung",
    ),
    "websiteUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Website erfolgreich aktualisiert!",
    ),
    "weekly": MessageLookupByLibrary.simpleMessage("Diese Woche"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Willkommen zurück"),
    "welcomeBackHome": MessageLookupByLibrary.simpleMessage(
      "Willkommen zurück",
    ),
    "yesterday": MessageLookupByLibrary.simpleMessage("Gestern"),
  };
}
