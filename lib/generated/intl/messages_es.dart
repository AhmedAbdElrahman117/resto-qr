// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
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
  String get localeName => 'es';

  static String m0(active, total) => "${active} activos de ${total}";

  static String m1(count) => "Interacciones: ${count}";

  static String m2(count) => "Basado en ${count} reseñas";

  static String m3(count) => "${count} carrito";

  static String m4(count) => "${count} clics";

  static String m5(price) => "Precio actual: ${price}";

  static String m6(count) => "Hace ${count} días";

  static String m7(value) => "Porcentaje de descuento: ${value}%";

  static String m8(date) => "Finalizado: ${date}";

  static String m9(date) => "Caduca: ${date}";

  static String m10(message) =>
      "No se han podido cargar los artículos: ${message}";

  static String m11(count) => "${count} fav";

  static String m12(feature) =>
      "Tu suscripción Pro ha vencido. Renueva tu plan para desbloquear ${feature} de nuevo.";

  static String m13(date, feature) =>
      "Tu suscripción Pro venció el ${date}. Renueva tu plan para desbloquear ${feature} de nuevo.";

  static String m14(date, limit, feature) =>
      "Tu suscripción Pro venció el ${date} y tu restaurante supera el límite gratuito (${limit}). Renueva para añadir más ${feature}.";

  static String m15(limit, feature) =>
      "Alcanzaste el límite del plan gratuito (${limit}) para ${feature}. Mejora a Pro para límites mayores.";

  static String m16(feature) =>
      "Suscríbete a RestoQR Pro para desbloquear ${feature} y hacer crecer tu restaurante.";

  static String m17(feature) =>
      "Tu suscripción está en pausa por un fallo de pago. Actualiza tu método de pago en Google Play o renueva para restaurar ${feature}.";

  static String m18(feature) => "${feature} es una función Pro";

  static String m19(date) =>
      "¡Todas las funciones Pro son gratis durante el lanzamiento hasta el ${date}!";

  static String m20(count) => "Hace ${count} h";

  static String m21(count) => "${count} artículos";

  static String m22(index) => "Ingrediente ${index}";

  static String m23(count) => "${count} ingredientes";

  static String m24(count) => "${count} clics";

  static String m25(count) => "${count} visitas";

  static String m26(count) => "${count} artículos";

  static String m27(count) => "Hace ${count} min";

  static String m28(max) => "de ${max}";

  static String m29(date) => "Venció el ${date}";

  static String m30(date) => "Vence el ${date}";

  static String m31(date) => "Acceso Pro gratis hasta el ${date}";

  static String m32(date) => "Se renueva el ${date}";

  static String m33(date) => "La prueba termina el ${date}";

  static String m34(count) => "${count} clics en total";

  static String m35(version) => "RestoQR ${version}";

  static String m36(count) => "${count} vistas";

  static String m37(visible, total) => "${visible} visibles de ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "SelectDateAndTime": MessageLookupByLibrary.simpleMessage(
      "Seleccionar fecha y hora",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Cuenta"),
    "accountCreated": MessageLookupByLibrary.simpleMessage("¡Cuenta creada!"),
    "accountCreatedDescription": MessageLookupByLibrary.simpleMessage(
      "¡Te damos la bienvenida! Ya puedes crear y gestionar los menús digitales de tu restaurante.",
    ),
    "accountInfo": MessageLookupByLibrary.simpleMessage(
      "Información de la cuenta",
    ),
    "accountNotFound": MessageLookupByLibrary.simpleMessage(
      "No se ha encontrado ninguna cuenta con este correo electrónico.",
    ),
    "accountSecurity": MessageLookupByLibrary.simpleMessage(
      "Seguridad de la cuenta",
    ),
    "accountSettings": MessageLookupByLibrary.simpleMessage(
      "Configuración de la cuenta",
    ),
    "accountSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Gestiona tu perfil, tus notificaciones y tus preferencias",
    ),
    "actionButton": MessageLookupByLibrary.simpleMessage("Botón de acción"),
    "actions": MessageLookupByLibrary.simpleMessage("Acciones"),
    "active": MessageLookupByLibrary.simpleMessage("Activo"),
    "activeBanners": MessageLookupByLibrary.simpleMessage("Banners activos"),
    "activeBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Rendimiento de tus banners promocionales publicados",
    ),
    "activeOfTotal": m0,
    "activityNotifications": MessageLookupByLibrary.simpleMessage(
      "Notificaciones de actividad",
    ),
    "addAtLeastOneItem": MessageLookupByLibrary.simpleMessage(
      "Añade al menos un artículo",
    ),
    "addBanner": MessageLookupByLibrary.simpleMessage("Añadir banner"),
    "addCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Añade categorías para crear tu menú y organizar tus artículos",
    ),
    "addCategory": MessageLookupByLibrary.simpleMessage("Añadir categoría"),
    "addIngredient": MessageLookupByLibrary.simpleMessage("Añadir ingrediente"),
    "addIngredients": MessageLookupByLibrary.simpleMessage(
      "Añadir ingredientes",
    ),
    "addItem": MessageLookupByLibrary.simpleMessage("Añadir artículo"),
    "addItems": MessageLookupByLibrary.simpleMessage("Añadir artículos"),
    "addNewBanner": MessageLookupByLibrary.simpleMessage("Añadir nuevo banner"),
    "addNewItem": MessageLookupByLibrary.simpleMessage("Añadir nuevo artículo"),
    "addNewOffer": MessageLookupByLibrary.simpleMessage("Añadir nueva oferta"),
    "addOffersDescription": MessageLookupByLibrary.simpleMessage(
      "Añade ofertas a tu menú y promociónalas entre tus clientes",
    ),
    "addRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Añade una breve descripción de tu restaurante",
    ),
    "addRestaurantDetails": MessageLookupByLibrary.simpleMessage(
      "Añade los datos de tu restaurante para que los clientes puedan encontrarlo.",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("Añadidos al carrito"),
    "adjustCardCorners": MessageLookupByLibrary.simpleMessage(
      "Ajusta el redondeado de las esquinas de las tarjetas",
    ),
    "all": MessageLookupByLibrary.simpleMessage("Todas"),
    "allTime": MessageLookupByLibrary.simpleMessage("Todo"),
    "analyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Detalles de Analíticas",
    ),
    "analyticsOverview": MessageLookupByLibrary.simpleMessage(
      "Resumen de Analíticas",
    ),
    "analyticsOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Vista rápida de visitas al menú, eventos y conteos del catálogo",
    ),
    "anonymousCustomer": MessageLookupByLibrary.simpleMessage("Cliente"),
    "appCrashDescription": MessageLookupByLibrary.simpleMessage(
      "Tenemos problemas para mostrar esta página. Nuestro equipo de ingeniería ha sido notificado y está trabajando en ello.",
    ),
    "appCrashTitle": MessageLookupByLibrary.simpleMessage(
      "Lo sentimos, algo salió mal",
    ),
    "appUnderMaintenance": MessageLookupByLibrary.simpleMessage(
      "Aplicación en mantenimiento",
    ),
    "appUnderMaintenanceDescription": MessageLookupByLibrary.simpleMessage(
      "Actualmente estamos actualizando la aplicación para ofrecerte una experiencia más rápida y fluida. ¡Gracias por tu paciencia, volveremos muy pronto!",
    ),
    "applyDiscount": MessageLookupByLibrary.simpleMessage("Aplicar descuento"),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "Al menos 8 caracteres",
    ),
    "atLeastOneLowercase": MessageLookupByLibrary.simpleMessage(
      "Al menos una letra minúscula (a-z)",
    ),
    "atLeastOneNumber": MessageLookupByLibrary.simpleMessage(
      "Al menos un número",
    ),
    "atLeastOneSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "Al menos un carácter especial",
    ),
    "atLeastOneUppercase": MessageLookupByLibrary.simpleMessage(
      "Al menos una letra mayúscula (A-Z)",
    ),
    "authenticationError": MessageLookupByLibrary.simpleMessage(
      "Error de autenticación",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Disponibilidad"),
    "availablePlans": MessageLookupByLibrary.simpleMessage(
      "Planes disponibles",
    ),
    "backgroundColor": MessageLookupByLibrary.simpleMessage("Color de fondo"),
    "backgroundColorPreview": MessageLookupByLibrary.simpleMessage(
      "Vista previa del color de fondo",
    ),
    "backgroundColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Mira cómo queda el color elegido como fondo de página",
    ),
    "backgroundProcessTimeout": MessageLookupByLibrary.simpleMessage(
      "El proceso en segundo plano ha tardado demasiado. Vuelve a intentarlo.",
    ),
    "bannerAdded": MessageLookupByLibrary.simpleMessage("Banner añadido"),
    "bannerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Tu banner se ha añadido correctamente.",
    ),
    "bannerClicks": MessageLookupByLibrary.simpleMessage("Clics en banners"),
    "bannerDeleted": MessageLookupByLibrary.simpleMessage("Banner eliminado"),
    "bannerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Tu banner se ha eliminado correctamente.",
    ),
    "bannerExpirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Fecha de caducidad (opcional)",
    ),
    "bannerInteractions": m1,
    "bannerPerformance": MessageLookupByLibrary.simpleMessage(
      "Rendimiento de banners",
    ),
    "bannerToggled": MessageLookupByLibrary.simpleMessage(
      "Estado del banner cambiado",
    ),
    "bannerToggledDescription": MessageLookupByLibrary.simpleMessage(
      "El estado de tu banner se ha actualizado correctamente.",
    ),
    "bannerUpdated": MessageLookupByLibrary.simpleMessage("Banner actualizado"),
    "bannerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Tu banner se ha actualizado correctamente.",
    ),
    "basedOnReviews": m2,
    "bestValue": MessageLookupByLibrary.simpleMessage("Mejor valor"),
    "billingError": MessageLookupByLibrary.simpleMessage(
      "Error de facturación",
    ),
    "billingUnavailable": MessageLookupByLibrary.simpleMessage(
      "Google Play Billing no está disponible en este dispositivo ahora mismo.",
    ),
    "brandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Color principal de la marca",
    ),
    "buildYourMenu": MessageLookupByLibrary.simpleMessage("Crea tu menú"),
    "buildYourMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Convierte tu menú en una experiencia digital impresionante",
    ),
    "business": MessageLookupByLibrary.simpleMessage("Negocio"),
    "businessDetails": MessageLookupByLibrary.simpleMessage(
      "Datos del negocio",
    ),
    "businessDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Actualiza la información de tu restaurante",
    ),
    "businessEmail": MessageLookupByLibrary.simpleMessage(
      "Correo electrónico del negocio",
    ),
    "businessInfo": MessageLookupByLibrary.simpleMessage(
      "Información del negocio",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "cardElevation": MessageLookupByLibrary.simpleMessage(
      "Elevación de la tarjeta",
    ),
    "cardRadius": MessageLookupByLibrary.simpleMessage("Radio de las tarjetas"),
    "cardRadiusPreview": MessageLookupByLibrary.simpleMessage(
      "Vista previa del radio de las tarjetas",
    ),
    "cardRadiusPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Mira cómo quedan tus tarjetas con los ajustes seleccionados",
    ),
    "cardsRadius": MessageLookupByLibrary.simpleMessage(
      "Radio de las tarjetas",
    ),
    "cartShortLabel": m3,
    "catalogOverview": MessageLookupByLibrary.simpleMessage(
      "Restaurante y catálogo",
    ),
    "catalogOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Conteos actuales de categorías, platos, ofertas y banners",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Categorías"),
    "categoryAdded": MessageLookupByLibrary.simpleMessage("Categoría añadida"),
    "categoryAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Categoría añadida a tu menú",
    ),
    "categoryDeleted": MessageLookupByLibrary.simpleMessage(
      "Categoría eliminada",
    ),
    "categoryDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Categoría eliminada de tu menú",
    ),
    "categoryDetails": MessageLookupByLibrary.simpleMessage(
      "Detalles de la categoría",
    ),
    "categoryDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Mantén los nombres cortos y descriptivos, por ejemplo, Pizza, Ensaladas",
    ),
    "categoryFailed": MessageLookupByLibrary.simpleMessage(
      "Error en la categoría",
    ),
    "categoryHiddenStatusDescription": MessageLookupByLibrary.simpleMessage(
      "La categoría ahora está oculta de tu menú",
    ),
    "categoryImage": MessageLookupByLibrary.simpleMessage(
      "Imagen de la categoría",
    ),
    "categoryImageDescription": MessageLookupByLibrary.simpleMessage(
      "Una foto de alta calidad ayuda a los clientes a reconocer esta categoría",
    ),
    "categoryInfo": MessageLookupByLibrary.simpleMessage(
      "Las categorías ayudan a los clientes a navegar por tu menú. Recomendamos mantener los nombres cortos y usar fotos de alta calidad.",
    ),
    "categoryItems": MessageLookupByLibrary.simpleMessage(
      "Artículos de la categoría",
    ),
    "categoryLiveStatusDescription": MessageLookupByLibrary.simpleMessage(
      "La categoría ahora está visible en tu menú",
    ),
    "categoryName": MessageLookupByLibrary.simpleMessage(
      "Nombre de la categoría",
    ),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "p. ej., Pizza, Pasta, etc.",
    ),
    "categoryToggled": MessageLookupByLibrary.simpleMessage(
      "Estado de la categoría cambiado",
    ),
    "categoryUpdated": MessageLookupByLibrary.simpleMessage(
      "Categoría actualizada",
    ),
    "categoryUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Categoría actualizada en tu menú",
    ),
    "categoryVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Controla si esta categoría es visible para los clientes",
    ),
    "change": MessageLookupByLibrary.simpleMessage("Cambiar"),
    "changePassword": MessageLookupByLibrary.simpleMessage(
      "Cambiar contraseña",
    ),
    "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Introduce tu nueva contraseña siguiendo estas medidas de seguridad",
    ),
    "changePasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Verifica tu correo con un código para crear una nueva contraseña",
    ),
    "checkInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Comprueba tu conexión a Internet.",
    ),
    "chooseBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Elige el color de fondo para las páginas de tu sitio web",
    ),
    "choosePlanDescription": MessageLookupByLibrary.simpleMessage(
      "Desbloquea todas las herramientas de RestoQR Pro para tu restaurante",
    ),
    "choosePrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Elige el color principal de tu marca",
    ),
    "chooseTypography": MessageLookupByLibrary.simpleMessage(
      "Elige la tipografía que mejor encaje con el estilo de tu restaurante",
    ),
    "clicks": m4,
    "closeTime": MessageLookupByLibrary.simpleMessage("Hora de cierre"),
    "closeTimeRequired": MessageLookupByLibrary.simpleMessage(
      "La hora de cierre es obligatoria",
    ),
    "closeTimeSameAsOpen": MessageLookupByLibrary.simpleMessage(
      "La hora de cierre debe ser distinta a la de apertura",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Completado"),
    "components": MessageLookupByLibrary.simpleMessage("Componentes"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "Confirmar contraseña",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage(
      "Error de conexión",
    ),
    "controlShadowDepth": MessageLookupByLibrary.simpleMessage(
      "Controla la profundidad de la sombra bajo la tarjeta",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(
      " Crear una cuenta",
    ),
    "createLoginCredentials": MessageLookupByLibrary.simpleMessage(
      "Crea tus credenciales de acceso para gestionar el menú de tu restaurante.",
    ),
    "currentLocation": MessageLookupByLibrary.simpleMessage("Ubicación actual"),
    "currentPlan": MessageLookupByLibrary.simpleMessage("Plan actual"),
    "currentPlanBadge": MessageLookupByLibrary.simpleMessage("Actual"),
    "currentPrice": m5,
    "currentSelection": MessageLookupByLibrary.simpleMessage(
      "Selección actual",
    ),
    "customPeriod": MessageLookupByLibrary.simpleMessage("Personalizado"),
    "customerReviews": MessageLookupByLibrary.simpleMessage(
      "Reseñas de clientes",
    ),
    "customizeBrandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Personaliza el color principal de tu marca",
    ),
    "customizeCardRadius": MessageLookupByLibrary.simpleMessage(
      "Personaliza el redondeado de las tarjetas de artículos",
    ),
    "customizeWebsiteBackground": MessageLookupByLibrary.simpleMessage(
      "Personaliza el color de fondo de tu sitio web",
    ),
    "customizeWebsiteFont": MessageLookupByLibrary.simpleMessage(
      "Personaliza el estilo de fuente de tu sitio web",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("Modo oscuro"),
    "darkModeDescription": MessageLookupByLibrary.simpleMessage(
      "Activa el tema oscuro para una mejor visualización",
    ),
    "dataDrivenDecisions": MessageLookupByLibrary.simpleMessage(
      "Decisiones basadas en datos",
    ),
    "dataDrivenDecisionsDescription": MessageLookupByLibrary.simpleMessage(
      "Descubre qué les apetece a tus clientes. Controla las visitas al menú y los artículos populares para maximizar tus ingresos",
    ),
    "dataError": MessageLookupByLibrary.simpleMessage("Error de datos"),
    "daysAgo": m6,
    "defaultLanguage": MessageLookupByLibrary.simpleMessage("Predeterminado"),
    "delete": MessageLookupByLibrary.simpleMessage("Eliminar"),
    "deleteBanner": MessageLookupByLibrary.simpleMessage("Eliminar banner"),
    "deleteBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres eliminar este banner?",
    ),
    "deleteExpiredBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres eliminar permanentemente este banner caducado?",
    ),
    "deleteItem": MessageLookupByLibrary.simpleMessage("Eliminar artículo"),
    "deleteItemConfirmation": MessageLookupByLibrary.simpleMessage(
      "¿Estás seguro de que quieres eliminar este artículo? \nEsta acción no se puede deshacer.",
    ),
    "deleteOffer": MessageLookupByLibrary.simpleMessage("Eliminar oferta"),
    "deleteOfferConfirmation": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres eliminar esta oferta? \nEsta acción no se puede deshacer.",
    ),
    "deleteOfferConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "Eliminar oferta",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Descripción"),
    "descriptionHint": MessageLookupByLibrary.simpleMessage(
      "Describe los ingredientes, alérgenos o la preparación...",
    ),
    "descriptionOptional": MessageLookupByLibrary.simpleMessage(
      "Descripción (opcional)",
    ),
    "differentPrice": MessageLookupByLibrary.simpleMessage(
      "Introduce un precio diferente",
    ),
    "discountLessThanOriginal": MessageLookupByLibrary.simpleMessage(
      "El precio rebajado debe ser inferior al precio original",
    ),
    "discountPercentage": m7,
    "discountedPrice": MessageLookupByLibrary.simpleMessage("Precio rebajado"),
    "discountedPriceHint": MessageLookupByLibrary.simpleMessage(
      "Introduce el nuevo precio (p. ej., 19,99)",
    ),
    "displaySetting": MessageLookupByLibrary.simpleMessage(
      "Configuración de visualización",
    ),
    "dynamicContentDescription": MessageLookupByLibrary.simpleMessage(
      "Atrae a tus clientes con contenido dinámico",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Editar"),
    "editBanner": MessageLookupByLibrary.simpleMessage("Editar banner"),
    "editCategory": MessageLookupByLibrary.simpleMessage("Editar categoría"),
    "editItem": MessageLookupByLibrary.simpleMessage("Editar artículo"),
    "editItemDetails": MessageLookupByLibrary.simpleMessage(
      "Editar detalles del artículo",
    ),
    "editOffer": MessageLookupByLibrary.simpleMessage("Editar oferta"),
    "editOfferTitle": MessageLookupByLibrary.simpleMessage("Editar oferta"),
    "email": MessageLookupByLibrary.simpleMessage("Correo electrónico"),
    "emailAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "Ya existe una cuenta con este correo electrónico.",
    ),
    "emailNotConfirmed": MessageLookupByLibrary.simpleMessage(
      "Verifica tu dirección de correo electrónico antes de iniciar sesión.",
    ),
    "emailNotFound": MessageLookupByLibrary.simpleMessage(
      "Correo electrónico no encontrado",
    ),
    "emailNotFoundDescription": MessageLookupByLibrary.simpleMessage(
      "No hemos encontrado tu correo electrónico",
    ),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "Correo electrónico obligatorio",
    ),
    "enableShadow": MessageLookupByLibrary.simpleMessage("Activar sombra"),
    "endDate": MessageLookupByLibrary.simpleMessage("Fecha de finalización"),
    "ended": m8,
    "enterCategoryName": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre de la categoría",
    ),
    "enterCountryNameOrCode": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre o código del país",
    ),
    "enterDescription": MessageLookupByLibrary.simpleMessage(
      "Introduce la descripción",
    ),
    "enterDiscountedPrice": MessageLookupByLibrary.simpleMessage(
      "Introduce un precio rebajado",
    ),
    "enterItemName": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre del artículo",
    ),
    "enterOfferName": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre de la oferta",
    ),
    "enterPrice": MessageLookupByLibrary.simpleMessage("Introduce el precio"),
    "enterRestaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Introduce la dirección de tu restaurante",
    ),
    "enterRestaurantName": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre de tu restaurante",
    ),
    "enterVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Introduce el código de verificación",
    ),
    "enterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Introduce tu correo electrónico",
    ),
    "enterYourFullName": MessageLookupByLibrary.simpleMessage(
      "Introduce tu nombre completo",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Introduce tu contraseña",
    ),
    "enterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Introduce tu número de teléfono",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorLoadingBanners": MessageLookupByLibrary.simpleMessage(
      "Error al cargar los banners",
    ),
    "errorLoadingTopItems": MessageLookupByLibrary.simpleMessage(
      "No se han podido cargar los artículos destacados",
    ),
    "eventsBreakdown": MessageLookupByLibrary.simpleMessage(
      "Desglose de eventos",
    ),
    "eventsBreakdownDescription": MessageLookupByLibrary.simpleMessage(
      "Interacciones de clientes registradas en el período seleccionado",
    ),
    "expirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Fecha y hora de caducidad (opcional)",
    ),
    "expired": MessageLookupByLibrary.simpleMessage("Caducado"),
    "expires": m9,
    "failedToLoadAnalytics": MessageLookupByLibrary.simpleMessage(
      "Error al cargar las analíticas",
    ),
    "failedToLoadBanners": MessageLookupByLibrary.simpleMessage(
      "No se han podido cargar los banners",
    ),
    "failedToLoadCategories": MessageLookupByLibrary.simpleMessage(
      "No se han podido cargar las categorías",
    ),
    "failedToLoadCustomizations": MessageLookupByLibrary.simpleMessage(
      "No se han podido cargar las personalizaciones",
    ),
    "failedToLoadItems": m10,
    "failedToLoadReviews": MessageLookupByLibrary.simpleMessage(
      "Error al cargar las reseñas",
    ),
    "failedToOpenInBrowser": MessageLookupByLibrary.simpleMessage(
      "No se pudo abrir en el navegador",
    ),
    "favoritesCount": MessageLookupByLibrary.simpleMessage("Favoritos"),
    "favoritesShortLabel": m11,
    "featureAnalyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Analíticas completas y filtros",
    ),
    "featureBundleOffers": MessageLookupByLibrary.simpleMessage(
      "Ofertas en paquete",
    ),
    "featureCustomerReviews": MessageLookupByLibrary.simpleMessage(
      "Reseñas de clientes",
    ),
    "featureItemDiscounts": MessageLookupByLibrary.simpleMessage(
      "Descuentos en platos",
    ),
    "featureLockedError": MessageLookupByLibrary.simpleMessage(
      "Esta función requiere una suscripción activa a RestoQR Pro.",
    ),
    "featureLockedExpired": m12,
    "featureLockedExpiredWithDate": m13,
    "featureLockedLimitExpired": m14,
    "featureLockedLimitReached": m15,
    "featureLockedNotSubscribed": m16,
    "featureLockedOnHold": m17,
    "featureLockedTitle": m18,
    "featureMenuCategories": MessageLookupByLibrary.simpleMessage(
      "Categorías del menú",
    ),
    "featureMenuItems": MessageLookupByLibrary.simpleMessage("Platos del menú"),
    "featurePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Banners promocionales",
    ),
    "featureQrPrintPdf": MessageLookupByLibrary.simpleMessage(
      "Impresión QR y exportación PDF",
    ),
    "featureWebsiteTheme": MessageLookupByLibrary.simpleMessage(
      "Personalización del sitio web",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage(
      "No se ha encontrado el archivo solicitado.",
    ),
    "fileTooLarge": MessageLookupByLibrary.simpleMessage(
      "El archivo es demasiado grande. Sube uno más pequeño.",
    ),
    "fileUploadFailed": MessageLookupByLibrary.simpleMessage(
      "No se ha podido subir el archivo. Comprueba tu conexión.",
    ),
    "fillItemDetails": MessageLookupByLibrary.simpleMessage(
      "Indica el nombre, el precio y una breve descripción",
    ),
    "fontClean": MessageLookupByLibrary.simpleMessage("Limpia"),
    "fontElegant": MessageLookupByLibrary.simpleMessage("Elegante"),
    "fontModern": MessageLookupByLibrary.simpleMessage("Moderna"),
    "fontStyle": MessageLookupByLibrary.simpleMessage("Estilo de fuente"),
    "fontStylePreview": MessageLookupByLibrary.simpleMessage(
      "Vista previa del estilo de fuente",
    ),
    "fontStylePreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Mira cómo queda la fuente seleccionada en tu menú",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "¿Has olvidado tu contraseña?",
    ),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Introduce tu correo electrónico y te enviaremos un código OTP para restablecer tu contraseña.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Contraseña olvidada",
    ),
    "freePromoBannerMessage": m19,
    "freeTrialAvailable": MessageLookupByLibrary.simpleMessage(
      "Incluye prueba gratuita",
    ),
    "generateQrCodes": MessageLookupByLibrary.simpleMessage(
      "Genera códigos QR",
    ),
    "generateQrCodesDescription": MessageLookupByLibrary.simpleMessage(
      "Crea códigos QR únicos para que tus clientes puedan escanearlos y acceder al instante a tus menús",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("Empezar"),
    "goToDashboard": MessageLookupByLibrary.simpleMessage("Ir al panel"),
    "goToLogin": MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
    "grilledSalmon": MessageLookupByLibrary.simpleMessage(
      "Salmón a la parrilla — 18,99 \$",
    ),
    "hidden": MessageLookupByLibrary.simpleMessage("Oculto"),
    "home": MessageLookupByLibrary.simpleMessage("Inicio"),
    "hoursAgo": m20,
    "imageCompressionFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo procesar la imagen seleccionada. Intenta con otra foto.",
    ),
    "imageMustBeLessThanFiveMb": MessageLookupByLibrary.simpleMessage(
      "La imagen debe ocupar menos de 5 MB",
    ),
    "imagesRequired": MessageLookupByLibrary.simpleMessage(
      "Imágenes obligatorias",
    ),
    "incorrectCredentials": MessageLookupByLibrary.simpleMessage(
      "El correo electrónico o la contraseña no son correctos. Vuelve a intentarlo.",
    ),
    "ingredientCount": m21,
    "ingredientHint": MessageLookupByLibrary.simpleMessage(
      "p. ej., pollo, arroz, verduras",
    ),
    "ingredientLabel": m22,
    "ingredientPerLine": MessageLookupByLibrary.simpleMessage(
      "Un ingrediente por línea para crear menús ordenados.",
    ),
    "ingredientsCount": m23,
    "ingredientsDescription": MessageLookupByLibrary.simpleMessage(
      "Indica los ingredientes principales para ayudar a los clientes con sus preferencias alimentarias o alergias",
    ),
    "ingredientsOptional": MessageLookupByLibrary.simpleMessage(
      "Ingredientes (opcional)",
    ),
    "ingredientsTip": MessageLookupByLibrary.simpleMessage(
      "Consejo: deja un campo vacío para omitirlo.",
    ),
    "insufficientFunds": MessageLookupByLibrary.simpleMessage(
      "No tienes fondos suficientes para completar esta acción.",
    ),
    "interactionsLabel": m24,
    "invalidEmail": MessageLookupByLibrary.simpleMessage(
      "Correo electrónico no válido",
    ),
    "invalidNumber": MessageLookupByLibrary.simpleMessage("Número no válido"),
    "invalidOperationState": MessageLookupByLibrary.simpleMessage(
      "La operación no puede continuar debido a un estado no válido.",
    ),
    "itemAdded": MessageLookupByLibrary.simpleMessage("Artículo añadido"),
    "itemAddedDescription": MessageLookupByLibrary.simpleMessage(
      "El artículo se ha añadido correctamente a tu menú.",
    ),
    "itemCartLabel": MessageLookupByLibrary.simpleMessage("Platos en carrito"),
    "itemDeleted": MessageLookupByLibrary.simpleMessage("Artículo eliminado"),
    "itemDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "El artículo se ha eliminado correctamente de tu menú.",
    ),
    "itemDetails": MessageLookupByLibrary.simpleMessage(
      "Detalles del artículo",
    ),
    "itemFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Platos favoritos",
    ),
    "itemImages": MessageLookupByLibrary.simpleMessage("Imágenes del artículo"),
    "itemInstructions": MessageLookupByLibrary.simpleMessage(
      "Toca un artículo para ver los detalles o realizar cambios",
    ),
    "itemName": MessageLookupByLibrary.simpleMessage("Nombre del artículo"),
    "itemNameHint": MessageLookupByLibrary.simpleMessage(
      "p. ej., pasta Alfredo con pollo",
    ),
    "itemUpdated": MessageLookupByLibrary.simpleMessage("Artículo actualizado"),
    "itemUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "El artículo se ha actualizado correctamente en tu menú.",
    ),
    "itemViews": MessageLookupByLibrary.simpleMessage("Visitas a artículos"),
    "itemViewsCount": m25,
    "itemVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Controla si este artículo es visible para los clientes",
    ),
    "itemVisibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Artículo visible para los clientes",
    ),
    "items": MessageLookupByLibrary.simpleMessage("Artículos"),
    "itemsCount": m26,
    "justNow": MessageLookupByLibrary.simpleMessage("Justo ahora"),
    "language": MessageLookupByLibrary.simpleMessage("Idioma"),
    "last30Days": MessageLookupByLibrary.simpleMessage("30 días"),
    "last7Days": MessageLookupByLibrary.simpleMessage("7 días"),
    "later": MessageLookupByLibrary.simpleMessage("Más tarde"),
    "leaderboard": MessageLookupByLibrary.simpleMessage("Clasificación"),
    "leaderboardDescription": MessageLookupByLibrary.simpleMessage(
      "Artículos clasificados por el total de visitas en tu menú",
    ),
    "limitedTimeOffer": MessageLookupByLibrary.simpleMessage(
      "Oferta por tiempo limitado (opcional)",
    ),
    "live": MessageLookupByLibrary.simpleMessage("Publicado"),
    "login": MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
    "loginFailed": MessageLookupByLibrary.simpleMessage(
      "Error al iniciar sesión",
    ),
    "logoRequired": MessageLookupByLibrary.simpleMessage(
      "Logotipo obligatorio",
    ),
    "makeBannerLive": MessageLookupByLibrary.simpleMessage(
      "¿Publicar el banner ahora?",
    ),
    "manageInGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Administrar en Google Play",
    ),
    "manageItem": MessageLookupByLibrary.simpleMessage("Gestionar artículo"),
    "manageMultipleBranches": MessageLookupByLibrary.simpleMessage(
      "Gestiona varias sucursales",
    ),
    "manageMultipleBranchesDescription": MessageLookupByLibrary.simpleMessage(
      "Controla los menús, precios y códigos QR de todas tus ubicaciones desde un único panel.",
    ),
    "manageNotificationPreferences": MessageLookupByLibrary.simpleMessage(
      "Gestionar las preferencias de notificaciones",
    ),
    "manageOffer": MessageLookupByLibrary.simpleMessage("Gestionar oferta"),
    "managePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Gestiona banners promocionales y anuncios",
    ),
    "mandatoryUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "Hay una nueva versión de RestoQR disponible. Actualiza la aplicación para seguir utilizándola.",
    ),
    "marketingAndPromotions": MessageLookupByLibrary.simpleMessage(
      "Marketing y promociones",
    ),
    "menuCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Gestiona las categorías de tu menú y sus artículos",
    ),
    "menuInteractionsDescription": MessageLookupByLibrary.simpleMessage(
      "Mantente al tanto de las interacciones con tu menú",
    ),
    "menuUrlCopied": MessageLookupByLibrary.simpleMessage(
      "URL del menú copiada al portapapeles",
    ),
    "menuVisits": MessageLookupByLibrary.simpleMessage("Visitas al menú"),
    "minutesAgo": m27,
    "missingRelatedData": MessageLookupByLibrary.simpleMessage(
      "La operación ha fallado porque faltan datos relacionados.",
    ),
    "moreComponentsInfo": MessageLookupByLibrary.simpleMessage(
      "¡Añadiremos más componentes en futuras actualizaciones!",
    ),
    "myMenu": MessageLookupByLibrary.simpleMessage("Mi menú"),
    "newMenuVisits": MessageLookupByLibrary.simpleMessage(
      "Nuevas visitas al menú",
    ),
    "newToRestoQr": MessageLookupByLibrary.simpleMessage("¿Nuevo en RestoQR?"),
    "next": MessageLookupByLibrary.simpleMessage("Siguiente"),
    "noActiveBanners": MessageLookupByLibrary.simpleMessage(
      "No hay banners activos",
    ),
    "noActiveBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Actualmente no tienes banners activos.",
    ),
    "noActiveBannersTitle": MessageLookupByLibrary.simpleMessage(
      "No hay banners activos",
    ),
    "noAnalyticsActivity": MessageLookupByLibrary.simpleMessage(
      "Aún no hay actividad registrada en este período",
    ),
    "noBanners": MessageLookupByLibrary.simpleMessage("No hay banners"),
    "noBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Actualmente no tienes banners. ¡Añade algunos para promocionar tus artículos!",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "No se han encontrado categorías",
    ),
    "noCategoriesYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay categorías",
    ),
    "noCompletedBanners": MessageLookupByLibrary.simpleMessage(
      "No hay banners completados",
    ),
    "noCompletedBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Aquí aparecerán los banners que hayan caducado.",
    ),
    "noDiscount": MessageLookupByLibrary.simpleMessage("Sin descuento"),
    "noExpiration": MessageLookupByLibrary.simpleMessage("Sin caducidad"),
    "noExpirationDate": MessageLookupByLibrary.simpleMessage(
      "Sin fecha de caducidad",
    ),
    "noItems": MessageLookupByLibrary.simpleMessage("No hay artículos"),
    "noItemsAvailable": MessageLookupByLibrary.simpleMessage(
      "No hay artículos disponibles para añadir a esta oferta.",
    ),
    "noItemsFound": MessageLookupByLibrary.simpleMessage(
      "No se han encontrado artículos",
    ),
    "noItemsInCategory": MessageLookupByLibrary.simpleMessage(
      "No se han encontrado artículos en esta categoría",
    ),
    "noItemsToDisplay": MessageLookupByLibrary.simpleMessage(
      "No hay artículos que mostrar.",
    ),
    "noOffersYet": MessageLookupByLibrary.simpleMessage("Aún no hay ofertas"),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "No hay planes de suscripción disponibles actualmente.",
    ),
    "noRedirect": MessageLookupByLibrary.simpleMessage("Sin redirección"),
    "noRedirectLink": MessageLookupByLibrary.simpleMessage(
      "Sin enlace de redirección",
    ),
    "noReviewsForFilter": MessageLookupByLibrary.simpleMessage(
      "Aún no hay reseñas con esta calificación",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage("Aún no hay reseñas"),
    "notNow": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "notificationSettings": MessageLookupByLibrary.simpleMessage(
      "Configuración de notificaciones",
    ),
    "notificationSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Los cambios realizados aquí solo afectan a las notificaciones de este dispositivo.",
    ),
    "offerActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Oferta activada correctamente",
    ),
    "offerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Oferta añadida correctamente",
    ),
    "offerCartLabel": MessageLookupByLibrary.simpleMessage(
      "Ofertas en carrito",
    ),
    "offerDeactivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Oferta desactivada correctamente",
    ),
    "offerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Oferta eliminada correctamente",
    ),
    "offerDetails": MessageLookupByLibrary.simpleMessage(
      "Detalles de la oferta",
    ),
    "offerDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Añade los detalles que los clientes deben conocer sobre esta oferta",
    ),
    "offerInstructions": MessageLookupByLibrary.simpleMessage(
      "Toca una oferta para ver los detalles o realizar cambios",
    ),
    "offerItems": MessageLookupByLibrary.simpleMessage(
      "Artículos de la oferta",
    ),
    "offerItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Indica los artículos incluidos en la oferta",
    ),
    "offerName": MessageLookupByLibrary.simpleMessage("Nombre de la oferta"),
    "offerNameHint": MessageLookupByLibrary.simpleMessage(
      "p. ej., combo de comida grande",
    ),
    "offerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Oferta actualizada correctamente",
    ),
    "offerViewsLabel": MessageLookupByLibrary.simpleMessage(
      "Vistas de ofertas",
    ),
    "offers": MessageLookupByLibrary.simpleMessage("Ofertas"),
    "offlineProMutationBlocked": MessageLookupByLibrary.simpleMessage(
      "Vuelve a conectarte a Internet para verificar tu suscripción Pro antes de realizar este cambio.",
    ),
    "open": MessageLookupByLibrary.simpleMessage("Abrir"),
    "openQrCodeInBrowserError": MessageLookupByLibrary.simpleMessage(
      "Se produjo un error al intentar abrir el código QR en el navegador.",
    ),
    "openTime": MessageLookupByLibrary.simpleMessage("Hora de apertura"),
    "openTimeRequired": MessageLookupByLibrary.simpleMessage(
      "La hora de apertura es obligatoria",
    ),
    "openingHours": MessageLookupByLibrary.simpleMessage("Horario de apertura"),
    "operationTimeout": MessageLookupByLibrary.simpleMessage(
      "La operación ha agotado el tiempo de espera. Vuelve a intentarlo.",
    ),
    "optionalUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "Hay una nueva versión de RestoQR disponible. ¿Quieres actualizarla?",
    ),
    "orderNow": MessageLookupByLibrary.simpleMessage("Pedir ahora"),
    "otpRequired": MessageLookupByLibrary.simpleMessage("OTP obligatorio"),
    "otpSendFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo enviar el código de verificación. Inténtalo de nuevo.",
    ),
    "otpSent": MessageLookupByLibrary.simpleMessage("OTP enviado"),
    "otpSentToEmail": MessageLookupByLibrary.simpleMessage(
      "Se ha enviado un OTP a tu correo electrónico",
    ),
    "otpVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "Código de verificación inválido o expirado. Inténtalo de nuevo.",
    ),
    "outOfFive": m28,
    "ownedByOtherAccount": MessageLookupByLibrary.simpleMessage(
      "Esta suscripción de Google Play ya está vinculada a otra cuenta de RestoQR.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Contraseña"),
    "passwordChangeFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo actualizar tu contraseña en este momento. Inténtalo de nuevo.",
    ),
    "passwordChanged": MessageLookupByLibrary.simpleMessage(
      "Contraseña cambiada",
    ),
    "passwordChangedDescription": MessageLookupByLibrary.simpleMessage(
      "Enhorabuena, se ha cambiado la contraseña de tu cuenta. Ahora puedes acceder con tu nueva contraseña",
    ),
    "passwordConfirmationRequired": MessageLookupByLibrary.simpleMessage(
      "Confirmación de contraseña obligatoria",
    ),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Contraseña obligatoria",
    ),
    "passwordRequirementsNotMet": MessageLookupByLibrary.simpleMessage(
      "La contraseña debe cumplir todos los requisitos siguientes",
    ),
    "passwordTooShort": MessageLookupByLibrary.simpleMessage(
      "Tu contraseña debe tener al menos 6 caracteres.",
    ),
    "passwordsNotIdentical": MessageLookupByLibrary.simpleMessage(
      "Las contraseñas no coinciden",
    ),
    "paymentIssueBannerGrace": MessageLookupByLibrary.simpleMessage(
      "No pudimos procesar tu renovación. Actualiza tu método de pago en Google Play para mantener Pro.",
    ),
    "paymentIssueBannerHold": MessageLookupByLibrary.simpleMessage(
      "Tu suscripción está en pausa por un problema de pago. Actualiza tu método de pago en Google Play para restaurar Pro.",
    ),
    "paymentIssueBannerTitle": MessageLookupByLibrary.simpleMessage(
      "Acción requerida: problema de pago",
    ),
    "paymentPendingDescription": MessageLookupByLibrary.simpleMessage(
      "Google Play está procesando tu pago. El acceso se desbloqueará automáticamente al confirmarse.",
    ),
    "paymentPendingTitle": MessageLookupByLibrary.simpleMessage(
      "Pago pendiente",
    ),
    "permissionDenied": MessageLookupByLibrary.simpleMessage(
      "No tienes permiso para realizar esta acción.",
    ),
    "personalizeMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Personaliza el aspecto de tu menú digital para tus clientes",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Número de teléfono"),
    "phoneRequired": MessageLookupByLibrary.simpleMessage(
      "Número de teléfono obligatorio",
    ),
    "pickAColor": MessageLookupByLibrary.simpleMessage("Elegir un color"),
    "planBadgeExpired": MessageLookupByLibrary.simpleMessage("Vencido"),
    "planBadgeFree": MessageLookupByLibrary.simpleMessage("Plan gratuito"),
    "planBadgeFreeLaunch": MessageLookupByLibrary.simpleMessage(
      "Acceso gratis de lanzamiento",
    ),
    "planBadgePaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Problema de pago",
    ),
    "planBadgePro": MessageLookupByLibrary.simpleMessage("Pro"),
    "planBadgeProTrial": MessageLookupByLibrary.simpleMessage("Prueba Pro"),
    "planLimitReachedError": MessageLookupByLibrary.simpleMessage(
      "Has alcanzado el límite de tu plan actual. Mejora a Pro para añadir más.",
    ),
    "platformUpdatesDescription": MessageLookupByLibrary.simpleMessage(
      "Actualizaciones de la plataforma y mejoras de rendimiento",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Introduce tu nombre",
    ),
    "preferedLanguage": MessageLookupByLibrary.simpleMessage(
      "Idioma preferido",
    ),
    "preferedLanguageDescription": MessageLookupByLibrary.simpleMessage(
      "Elige el idioma preferido para tu experiencia en la aplicación",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Vista previa"),
    "previewBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Vista previa del color de fondo",
    ),
    "price": MessageLookupByLibrary.simpleMessage("Precio"),
    "priceHint": MessageLookupByLibrary.simpleMessage("p. ej., 12,99"),
    "priceTag": MessageLookupByLibrary.simpleMessage("Etiqueta de precio"),
    "primaryColorPreview": MessageLookupByLibrary.simpleMessage(
      "Vista previa del color principal",
    ),
    "primaryColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "Mira cómo queda el color de tu marca en elementos clave",
    ),
    "print": MessageLookupByLibrary.simpleMessage("Imprimir"),
    "printFailed": MessageLookupByLibrary.simpleMessage("Error al imprimir"),
    "procedureError": MessageLookupByLibrary.simpleMessage(
      "Error del procedimiento",
    ),
    "procedureExecutionFailed": MessageLookupByLibrary.simpleMessage(
      "Se ha producido un problema al ejecutar el procedimiento solicitado.",
    ),
    "procedurePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "No tienes los permisos necesarios para ejecutar este procedimiento.",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
    "profileDetails": MessageLookupByLibrary.simpleMessage(
      "Detalles del perfil",
    ),
    "profileDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Consulta y edita la información de tu perfil",
    ),
    "profileSettings": MessageLookupByLibrary.simpleMessage(
      "Configuración del perfil",
    ),
    "profileUpdated": MessageLookupByLibrary.simpleMessage(
      "Perfil actualizado",
    ),
    "profileUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "La información de tu perfil se ha actualizado correctamente.",
    ),
    "promoClicks": MessageLookupByLibrary.simpleMessage("Clics en promociones"),
    "promotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Banners promocionales",
    ),
    "purchaseCanceled": MessageLookupByLibrary.simpleMessage(
      "La compra fue cancelada.",
    ),
    "purchaseVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "No pudimos verificar tu compra en este momento. Inténtalo de nuevo en unos instantes.",
    ),
    "qrCode": MessageLookupByLibrary.simpleMessage("Código QR"),
    "qrCodeActionsDescription": MessageLookupByLibrary.simpleMessage(
      "Comparte o guarda tu código QR para promocionar tu menú",
    ),
    "qrCodeInfo": MessageLookupByLibrary.simpleMessage(
      "Al escanearlo, los clientes acceden directamente al menú digital de tu restaurante",
    ),
    "qrPrintErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Se ha producido un error al intentar imprimir el código QR. Vuelve a intentarlo.",
    ),
    "qrSaveErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Se produjo un error al intentar guardar el código QR en tu galería. Inténtalo de nuevo.",
    ),
    "qrScanNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Recibe notificaciones cuando alguien escanee tu código QR",
    ),
    "qrShareErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Se ha producido un error al intentar compartir la URL del código QR. Vuelve a intentarlo.",
    ),
    "quickBrownFox": MessageLookupByLibrary.simpleMessage(
      "El veloz zorro marrón",
    ),
    "ratingsAndReviews": MessageLookupByLibrary.simpleMessage(
      "Calificaciones y Reseñas",
    ),
    "ratingsAndReviewsDescription": MessageLookupByLibrary.simpleMessage(
      "Últimas valoraciones y comentarios de tus clientes",
    ),
    "recordAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Este registro ya existe. Utiliza otro diferente.",
    ),
    "redirectToItemOptional": MessageLookupByLibrary.simpleMessage(
      "Redirigir a un artículo (opcional)",
    ),
    "reenterTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Vuelve a introducir la misma contraseña",
    ),
    "registerRestaurant": MessageLookupByLibrary.simpleMessage(
      "Registrar restaurante",
    ),
    "registerRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Únete a miles de establecimientos. Configura tu perfil, sube tu logotipo y prepárate para ofrecer un servicio digital.",
    ),
    "removeDiscount": MessageLookupByLibrary.simpleMessage(
      "Eliminar descuento",
    ),
    "removeDiscountConfirmation": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres eliminar el descuento de este artículo?",
    ),
    "removeDiscountTitle": MessageLookupByLibrary.simpleMessage(
      "Eliminar descuento",
    ),
    "renewPlan": MessageLookupByLibrary.simpleMessage("Renovar plan"),
    "republishBanner": MessageLookupByLibrary.simpleMessage(
      "Volver a publicar el banner",
    ),
    "requestProcessingFailed": MessageLookupByLibrary.simpleMessage(
      "Se ha producido un error al procesar tu solicitud.",
    ),
    "requestTimedOut": MessageLookupByLibrary.simpleMessage(
      "La solicitud ha agotado el tiempo de espera",
    ),
    "requestTooSlow": MessageLookupByLibrary.simpleMessage(
      "La operación ha tardado demasiado. Comprueba la velocidad de tu conexión o vuelve a intentarlo más tarde.",
    ),
    "resendCode": MessageLookupByLibrary.simpleMessage(
      "Volver a enviar el código",
    ),
    "resendCodeIn": MessageLookupByLibrary.simpleMessage(
      "Volver a enviar el código en:",
    ),
    "restQrTagline": MessageLookupByLibrary.simpleMessage(
      "Tu restaurante, a un solo escaneo.",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage("Reiniciar aplicación"),
    "restaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Dirección del restaurante",
    ),
    "restaurantAddressRequired": MessageLookupByLibrary.simpleMessage(
      "Dirección del restaurante obligatoria",
    ),
    "restaurantFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Favoritos del restaurante",
    ),
    "restaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Ubicación del restaurante",
    ),
    "restaurantLocationRequired": MessageLookupByLibrary.simpleMessage(
      "Ubicación del restaurante obligatoria",
    ),
    "restaurantName": MessageLookupByLibrary.simpleMessage(
      "Nombre del restaurante",
    ),
    "restaurantNameHint": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre de tu restaurante",
    ),
    "restaurantNameRequired": MessageLookupByLibrary.simpleMessage(
      "Nombre del restaurante obligatorio",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Restaurar compras",
    ),
    "restorePurchasesEmpty": MessageLookupByLibrary.simpleMessage(
      "No se encontraron suscripciones activas en esta cuenta de Google Play",
    ),
    "restorePurchasesSuccess": MessageLookupByLibrary.simpleMessage(
      "Compras restauradas",
    ),
    "salmonDescription": MessageLookupByLibrary.simpleMessage(
      "Filete fresco de salmón del Atlántico con salsa de mantequilla y limón.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Guardar"),
    "saveCategory": MessageLookupByLibrary.simpleMessage("Guardar categoría"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Guardar cambios"),
    "saveDataFailed": MessageLookupByLibrary.simpleMessage(
      "Se ha producido un problema al guardar tus datos.",
    ),
    "saveFailed": MessageLookupByLibrary.simpleMessage("Error al guardar"),
    "saveItem": MessageLookupByLibrary.simpleMessage("Guardar artículo"),
    "saveOffer": MessageLookupByLibrary.simpleMessage("Guardar oferta"),
    "saveToGallery": MessageLookupByLibrary.simpleMessage(
      "Guardar en la galería",
    ),
    "savedToGalleryDescription": MessageLookupByLibrary.simpleMessage(
      "La imagen de tu código QR se ha guardado en la galería de tu dispositivo.",
    ),
    "searchCountry": MessageLookupByLibrary.simpleMessage("Buscar país"),
    "secureAccountAccess": MessageLookupByLibrary.simpleMessage(
      "Acceso seguro a la cuenta",
    ),
    "securityPlatformUpdates": MessageLookupByLibrary.simpleMessage(
      "Actualizaciones de seguridad y de la plataforma",
    ),
    "select": MessageLookupByLibrary.simpleMessage("Seleccionar"),
    "selectCloseTime": MessageLookupByLibrary.simpleMessage(
      "Seleccionar cierre",
    ),
    "selectDateRange": MessageLookupByLibrary.simpleMessage(
      "Seleccionar rango de fechas",
    ),
    "selectDateTime": MessageLookupByLibrary.simpleMessage(
      "Seleccionar fecha y hora",
    ),
    "selectFont": MessageLookupByLibrary.simpleMessage("Seleccionar fuente"),
    "selectMenuItem": MessageLookupByLibrary.simpleMessage(
      "Seleccionar un artículo del menú",
    ),
    "selectOfferItems": MessageLookupByLibrary.simpleMessage(
      "Selecciona los artículos de esta oferta",
    ),
    "selectOpenTime": MessageLookupByLibrary.simpleMessage(
      "Seleccionar apertura",
    ),
    "selectRestaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Toca para seleccionar la ubicación de tu restaurante",
    ),
    "selectYourRestaurant": MessageLookupByLibrary.simpleMessage(
      "Selecciona tu restaurante",
    ),
    "serverFunctionNotFound": MessageLookupByLibrary.simpleMessage(
      "No se ha encontrado la función del servidor solicitada.",
    ),
    "serverTimeout": MessageLookupByLibrary.simpleMessage(
      "El servidor ha tardado demasiado en responder. Vuelve a intentarlo.",
    ),
    "serverTrouble": MessageLookupByLibrary.simpleMessage(
      "Nuestros servidores tienen problemas en este momento. Estamos trabajando para solucionarlo.",
    ),
    "serverUnreachable": MessageLookupByLibrary.simpleMessage(
      "No podemos conectar con el servidor. Comprueba tu conexión a Internet y vuelve a intentarlo.",
    ),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "El servicio que buscas no está disponible en este momento.",
    ),
    "setDateTimeForOffer": MessageLookupByLibrary.simpleMessage(
      "Establece una fecha de inicio y de fin para esta oferta",
    ),
    "share": MessageLookupByLibrary.simpleMessage("Compartir"),
    "shareFailed": MessageLookupByLibrary.simpleMessage("Error al compartir"),
    "shareQrCodeImage": MessageLookupByLibrary.simpleMessage(
      "Compartir imagen del código QR",
    ),
    "shareUrl": MessageLookupByLibrary.simpleMessage("Compartir URL"),
    "showAll": MessageLookupByLibrary.simpleMessage("Mostrar todo"),
    "signInFailed": MessageLookupByLibrary.simpleMessage(
      "No hemos podido iniciar tu sesión. Vuelve a intentarlo más tarde.",
    ),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "Inicia sesión para seguir gestionando tu restaurante.",
    ),
    "signOut": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "signOutConfirmation": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres cerrar sesión?",
    ),
    "signUpFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo crear tu cuenta en este momento. Inténtalo de nuevo.",
    ),
    "signoutDescription": MessageLookupByLibrary.simpleMessage(
      "Tendrás que iniciar sesión de nuevo para acceder a tu panel.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("Fecha de inicio"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("Suscribirse"),
    "subscriptionActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "¡Tus funciones de RestoQR Pro ya están desbloqueadas!",
    ),
    "subscriptionActivatedTitle": MessageLookupByLibrary.simpleMessage(
      "Suscripción activada",
    ),
    "subscriptionExpiredOn": m29,
    "subscriptionExpiresOn": m30,
    "subscriptionFreePromoActive": MessageLookupByLibrary.simpleMessage(
      "Acceso Pro gratis activo",
    ),
    "subscriptionFreePromoUntil": m31,
    "subscriptionPaymentOnHoldShort": MessageLookupByLibrary.simpleMessage(
      "Problema de pago — actualización necesaria",
    ),
    "subscriptionRenewsOn": m32,
    "subscriptionTrialEndsOn": m33,
    "subscriptionUpgradeToPro": MessageLookupByLibrary.simpleMessage(
      "Mejorar a Pro",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Suscripciones"),
    "success": MessageLookupByLibrary.simpleMessage("Éxito"),
    "supportedImageFormats": MessageLookupByLibrary.simpleMessage(
      "Formatos compatibles: JPG, PNG, JPEG",
    ),
    "switchPlan": MessageLookupByLibrary.simpleMessage("Cambiar plan"),
    "systemAndGrowth": MessageLookupByLibrary.simpleMessage(
      "Sistema y crecimiento",
    ),
    "systemError": MessageLookupByLibrary.simpleMessage("Error del sistema"),
    "systemUpdates": MessageLookupByLibrary.simpleMessage(
      "Actualizaciones del sistema",
    ),
    "thisMonth": MessageLookupByLibrary.simpleMessage("Este mes"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("Esta semana"),
    "today": MessageLookupByLibrary.simpleMessage("Hoy"),
    "tokenAccountMismatch": MessageLookupByLibrary.simpleMessage(
      "Esta suscripción pertenece a otra cuenta.",
    ),
    "topCategories": MessageLookupByLibrary.simpleMessage(
      "Categorías destacadas",
    ),
    "topCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Resumen de las categorías de tu menú",
    ),
    "topItems": MessageLookupByLibrary.simpleMessage("Artículos destacados"),
    "topItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Los artículos más visitados de tu menú esta semana",
    ),
    "topPerformingItems": MessageLookupByLibrary.simpleMessage(
      "Platos destacados",
    ),
    "topPerformingOffers": MessageLookupByLibrary.simpleMessage(
      "Ofertas destacadas",
    ),
    "totalClicks": m34,
    "totalEvents": MessageLookupByLibrary.simpleMessage("Eventos totales"),
    "totalMenuViews": MessageLookupByLibrary.simpleMessage(
      "Visualizaciones totales del menú",
    ),
    "totalMenuVisits": MessageLookupByLibrary.simpleMessage(
      "Visitas totales al menú",
    ),
    "unexpectedError": MessageLookupByLibrary.simpleMessage("Error inesperado"),
    "unexpectedErrorDescription": MessageLookupByLibrary.simpleMessage(
      "Se ha producido un error inesperado. Vuelve a intentarlo más tarde.",
    ),
    "uniqueSessions": MessageLookupByLibrary.simpleMessage("Sesiones únicas"),
    "unsupportedFileFormat": MessageLookupByLibrary.simpleMessage(
      "Este formato de archivo no es compatible.",
    ),
    "updateAvailable": MessageLookupByLibrary.simpleMessage(
      "Actualización disponible",
    ),
    "updateBanner": MessageLookupByLibrary.simpleMessage("Actualizar banner"),
    "updateDiscount": MessageLookupByLibrary.simpleMessage(
      "Actualizar descuento",
    ),
    "updateLogo": MessageLookupByLibrary.simpleMessage("Actualizar logotipo"),
    "updateLogoDescription": MessageLookupByLibrary.simpleMessage(
      "Toca el icono del lápiz para actualizar tu logotipo",
    ),
    "updateNow": MessageLookupByLibrary.simpleMessage("Actualizar ahora"),
    "updatePaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Actualizar método de pago",
    ),
    "updating": MessageLookupByLibrary.simpleMessage("Actualizando..."),
    "uploadBannerImage": MessageLookupByLibrary.simpleMessage(
      "Subir imagen del banner",
    ),
    "uploadCategoryImage": MessageLookupByLibrary.simpleMessage(
      "Subir imagen de la categoría",
    ),
    "uploadClearPhotos": MessageLookupByLibrary.simpleMessage(
      "Sube fotos nítidas para atraer a los clientes a este artículo",
    ),
    "uploadError": MessageLookupByLibrary.simpleMessage("Error de carga"),
    "uploadFoodImages": MessageLookupByLibrary.simpleMessage(
      "Subir imágenes de comida",
    ),
    "uploadOfferImage": MessageLookupByLibrary.simpleMessage(
      "Subir imagen de la oferta",
    ),
    "uploadRestaurantLogo": MessageLookupByLibrary.simpleMessage(
      "Subir el logotipo del restaurante",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("Nombre de usuario"),
    "username": MessageLookupByLibrary.simpleMessage("Nombre de usuario"),
    "usernameHint": MessageLookupByLibrary.simpleMessage(
      "Introduce tu nombre de usuario",
    ),
    "usernameRequired": MessageLookupByLibrary.simpleMessage(
      "Por favor ingresa tu nombre de usuario",
    ),
    "verificationCodeIntro": MessageLookupByLibrary.simpleMessage(
      "Hemos enviado un código de 4 dígitos a:\n",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Verificar"),
    "verifyEmail": MessageLookupByLibrary.simpleMessage(
      "Verificar correo electrónico",
    ),
    "version": m35,
    "versionLoading": MessageLookupByLibrary.simpleMessage(
      "Cargando RestoQR...",
    ),
    "viewPlans": MessageLookupByLibrary.simpleMessage("Ver planes"),
    "viewsShortLabel": m36,
    "visibleOfTotal": m37,
    "visibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Visible para los clientes",
    ),
    "visibleToCustomersDescription": MessageLookupByLibrary.simpleMessage(
      "Publicar inmediatamente en tu menú digital",
    ),
    "website": MessageLookupByLibrary.simpleMessage("Sitio web"),
    "websiteChangesSaved": MessageLookupByLibrary.simpleMessage(
      "Tus cambios se han guardado y se reflejarán pronto en tu menú digital.",
    ),
    "websiteCustomization": MessageLookupByLibrary.simpleMessage(
      "Personalización del sitio web",
    ),
    "websiteUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "¡Sitio web actualizado correctamente!",
    ),
    "weekly": MessageLookupByLibrary.simpleMessage("Esta semana"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage(
      "Te damos de nuevo la bienvenida",
    ),
    "welcomeBackHome": MessageLookupByLibrary.simpleMessage(
      "Te damos de nuevo la bienvenida",
    ),
    "yesterday": MessageLookupByLibrary.simpleMessage("Ayer"),
  };
}
