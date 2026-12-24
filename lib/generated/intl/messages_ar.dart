// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(active, total) => "${active} نشط من ${total}";

  static String m1(count) => "التفاعلات: ${count}";

  static String m2(count) => "بناءً على ${count} تقييم";

  static String m3(count) => "${count} سلة";

  static String m4(count) => "${count} نقرات";

  static String m5(price) => "السعر الحالي: ${price}";

  static String m6(count) => "منذ ${count} أيام";

  static String m7(value) => "نسبة الخصم: ${value}%";

  static String m8(date) => "انتهت: ${date}";

  static String m9(date) => "تنتهي: ${date}";

  static String m10(message) => "فشل تحميل الأصناف: ${message}";

  static String m11(count) => "${count} مفضلة";

  static String m12(feature) =>
      "انتهى اشتراك برو الخاص بك. جدّد خطتك لفتح ${feature} مجددًا.";

  static String m13(date, feature) =>
      "انتهى اشتراك برو الخاص بك في ${date}. جدّد خطتك لفتح ${feature} مجددًا.";

  static String m14(date, limit, feature) =>
      "انتهى اشتراك برو في ${date} ويتجاوز مطعمك الحد المجاني (${limit}). جدّد لإضافة المزيد من ${feature}.";

  static String m15(limit, feature) =>
      "لقد وصلت إلى الحد الأقصى للخطة المجانية (${limit}) لـ ${feature}. قم بالترقية إلى برو لحدود أعلى.";

  static String m16(feature) =>
      "اشترك في RestoQR Pro لفتح ${feature} وتنمية مطعمك.";

  static String m17(feature) =>
      "اشتراكك معلّق بسبب فشل الدفع. حدّث وسيلة الدفع في Google Play أو جدّد لاستعادة ${feature}.";

  static String m18(feature) => "${feature} ميزة لخطة برو";

  static String m19(date) =>
      "جميع ميزات برو مجانية خلال فترة الإطلاق حتى ${date}!";

  static String m20(count) => "منذ ${count} ساعة";

  static String m21(count) => "${count} عناصر";

  static String m22(index) => "المكوّن ${index}";

  static String m23(count) => "${count} مكونات";

  static String m24(count) => "${count} نقرة";

  static String m25(count) => "${count} مشاهدة";

  static String m26(count) => "${count} أصناف";

  static String m27(count) => "منذ ${count} دقيقة";

  static String m28(max) => "من ${max}";

  static String m29(date) => "انتهى في ${date}";

  static String m30(date) => "ينتهي في ${date}";

  static String m31(date) => "ميزات برو مجانًا حتى ${date}";

  static String m32(date) => "يتجدد في ${date}";

  static String m33(date) => "تنتهي التجربة في ${date}";

  static String m34(count) => "${count} نقرة إجمالية";

  static String m35(version) => "RestoQR ${version}";

  static String m36(count) => "${count} مشاهدة";

  static String m37(visible, total) => "${visible} مرئي من ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "SelectDateAndTime": MessageLookupByLibrary.simpleMessage(
      "اختر التاريخ والوقت",
    ),
    "account": MessageLookupByLibrary.simpleMessage("الحساب"),
    "accountCreated": MessageLookupByLibrary.simpleMessage("تم إنشاء الحساب!"),
    "accountCreatedDescription": MessageLookupByLibrary.simpleMessage(
      "مرحبًا بك! أنت الآن جاهز لإنشاء وإدارة قوائم مطعمك الرقمية.",
    ),
    "accountInfo": MessageLookupByLibrary.simpleMessage("معلومات الحساب"),
    "accountNotFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على حساب بهذا البريد الإلكتروني.",
    ),
    "accountSecurity": MessageLookupByLibrary.simpleMessage("أمان الحساب"),
    "accountSettings": MessageLookupByLibrary.simpleMessage("إعدادات الحساب"),
    "accountSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "إدارة ملفك الشخصي وإشعاراتك وتفضيلاتك",
    ),
    "actionButton": MessageLookupByLibrary.simpleMessage("زر الإجراء"),
    "actions": MessageLookupByLibrary.simpleMessage("الإجراءات"),
    "active": MessageLookupByLibrary.simpleMessage("نشط"),
    "activeBanners": MessageLookupByLibrary.simpleMessage("اللافتات النشطة"),
    "activeBannersDescription": MessageLookupByLibrary.simpleMessage(
      "أداء لافتاتك الترويجية المباشرة",
    ),
    "activeOfTotal": m0,
    "activityNotifications": MessageLookupByLibrary.simpleMessage(
      "إشعارات النشاط",
    ),
    "addAtLeastOneItem": MessageLookupByLibrary.simpleMessage(
      "يرجى إضافة صنف واحد على الأقل",
    ),
    "addBanner": MessageLookupByLibrary.simpleMessage("إضافة لافتة"),
    "addCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "أضف فئات لإنشاء قائمتك وتنظيم أصنافك",
    ),
    "addCategory": MessageLookupByLibrary.simpleMessage("إضافة فئة"),
    "addIngredient": MessageLookupByLibrary.simpleMessage("إضافة مكوّن"),
    "addIngredients": MessageLookupByLibrary.simpleMessage("إضافة مكونات"),
    "addItem": MessageLookupByLibrary.simpleMessage("إضافة صنف"),
    "addItems": MessageLookupByLibrary.simpleMessage("إضافة أصناف"),
    "addNewBanner": MessageLookupByLibrary.simpleMessage("إضافة لافتة جديدة"),
    "addNewItem": MessageLookupByLibrary.simpleMessage("إضافة صنف جديد"),
    "addNewOffer": MessageLookupByLibrary.simpleMessage("إضافة عرض جديد"),
    "addOffersDescription": MessageLookupByLibrary.simpleMessage(
      "أضف عروضًا إلى قائمتك وروّج لها لعملائك",
    ),
    "addRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "أضف وصفًا موجزًا عن مطعمك",
    ),
    "addRestaurantDetails": MessageLookupByLibrary.simpleMessage(
      "أضف تفاصيل مطعمك ليتمكن العملاء من العثور عليه.",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("إضافات السلة"),
    "adjustCardCorners": MessageLookupByLibrary.simpleMessage(
      "اضبط استدارة زوايا بطاقات الأصناف",
    ),
    "all": MessageLookupByLibrary.simpleMessage("الكل"),
    "allTime": MessageLookupByLibrary.simpleMessage("كل الوقت"),
    "analyticsDetails": MessageLookupByLibrary.simpleMessage(
      "تفاصيل التحليلات",
    ),
    "analyticsOverview": MessageLookupByLibrary.simpleMessage(
      "نظرة عامة على التحليلات",
    ),
    "analyticsOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "ملخص مباشر لزيارات القائمة وتفاعلات العملاء وإحصاءات الكتالوج",
    ),
    "anonymousCustomer": MessageLookupByLibrary.simpleMessage("عميل"),
    "appCrashDescription": MessageLookupByLibrary.simpleMessage(
      "نواجه مشكلة في عرض هذه الصفحة. تم إبلاغ فريقنا الهندسي وهو يعمل على حلها.",
    ),
    "appCrashTitle": MessageLookupByLibrary.simpleMessage("عذرًا، حدث خطأ ما"),
    "appUnderMaintenance": MessageLookupByLibrary.simpleMessage(
      "التطبيق قيد الصيانة",
    ),
    "appUnderMaintenanceDescription": MessageLookupByLibrary.simpleMessage(
      "نقوم حاليًا بتحديث التطبيق لنقدم لك تجربة أسرع وأكثر سلاسة. شكرًا لصبرك — سنعود للعمل قريبًا جدًا!",
    ),
    "applyDiscount": MessageLookupByLibrary.simpleMessage("تطبيق الخصم"),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "8 أحرف على الأقل",
    ),
    "atLeastOneLowercase": MessageLookupByLibrary.simpleMessage(
      "حرف صغير واحد على الأقل (a-z)",
    ),
    "atLeastOneNumber": MessageLookupByLibrary.simpleMessage(
      "رقم واحد على الأقل",
    ),
    "atLeastOneSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "حرف خاص واحد على الأقل",
    ),
    "atLeastOneUppercase": MessageLookupByLibrary.simpleMessage(
      "حرف كبير واحد على الأقل (A-Z)",
    ),
    "authenticationError": MessageLookupByLibrary.simpleMessage(
      "خطأ في المصادقة",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("التوفر"),
    "availablePlans": MessageLookupByLibrary.simpleMessage("الخطط المتاحة"),
    "backgroundColor": MessageLookupByLibrary.simpleMessage("لون الخلفية"),
    "backgroundColorPreview": MessageLookupByLibrary.simpleMessage(
      "معاينة لون الخلفية",
    ),
    "backgroundColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "شاهد مظهر اللون الذي اخترته كخلفية للصفحة",
    ),
    "backgroundProcessTimeout": MessageLookupByLibrary.simpleMessage(
      "استغرقت العملية في الخلفية وقتًا طويلًا. يرجى المحاولة مرة أخرى.",
    ),
    "bannerAdded": MessageLookupByLibrary.simpleMessage("تمت إضافة اللافتة"),
    "bannerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة لافتتك بنجاح.",
    ),
    "bannerClicks": MessageLookupByLibrary.simpleMessage("نقرات البنرات"),
    "bannerDeleted": MessageLookupByLibrary.simpleMessage("تم حذف اللافتة"),
    "bannerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "تم حذف لافتتك بنجاح.",
    ),
    "bannerExpirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "تاريخ انتهاء الصلاحية (اختياري)",
    ),
    "bannerInteractions": m1,
    "bannerPerformance": MessageLookupByLibrary.simpleMessage("أداء البنرات"),
    "bannerToggled": MessageLookupByLibrary.simpleMessage(
      "تم تغيير حالة اللافتة",
    ),
    "bannerToggledDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث حالة لافتتك بنجاح.",
    ),
    "bannerUpdated": MessageLookupByLibrary.simpleMessage("تم تحديث اللافتة"),
    "bannerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث لافتتك بنجاح.",
    ),
    "basedOnReviews": m2,
    "bestValue": MessageLookupByLibrary.simpleMessage("أفضل قيمة"),
    "billingError": MessageLookupByLibrary.simpleMessage("خطأ في الفوترة"),
    "billingUnavailable": MessageLookupByLibrary.simpleMessage(
      "خدمة الدفع عبر Google Play غير متاحة حاليًا على هذا الجهاز.",
    ),
    "brandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "اللون الأساسي للعلامة التجارية",
    ),
    "buildYourMenu": MessageLookupByLibrary.simpleMessage("أنشئ قائمتك"),
    "buildYourMenuDescription": MessageLookupByLibrary.simpleMessage(
      "حوّل قائمتك إلى تجربة رقمية رائعة",
    ),
    "business": MessageLookupByLibrary.simpleMessage("النشاط التجاري"),
    "businessDetails": MessageLookupByLibrary.simpleMessage(
      "تفاصيل النشاط التجاري",
    ),
    "businessDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "حدّث معلومات مطعمك",
    ),
    "businessEmail": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني للنشاط التجاري",
    ),
    "businessInfo": MessageLookupByLibrary.simpleMessage(
      "معلومات النشاط التجاري",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "cardElevation": MessageLookupByLibrary.simpleMessage("ارتفاع البطاقة"),
    "cardRadius": MessageLookupByLibrary.simpleMessage("استدارة البطاقة"),
    "cardRadiusPreview": MessageLookupByLibrary.simpleMessage(
      "معاينة استدارة البطاقة",
    ),
    "cardRadiusPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "شاهد مظهر بطاقات أصنافك بالإعدادات المحددة",
    ),
    "cardsRadius": MessageLookupByLibrary.simpleMessage("استدارة البطاقات"),
    "cartShortLabel": m3,
    "catalogOverview": MessageLookupByLibrary.simpleMessage("المطعم والكتالوج"),
    "catalogOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "إحصاءات الأقسام والأطباق والعروض والبنرات النشطة",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("الفئات"),
    "categoryAdded": MessageLookupByLibrary.simpleMessage("تمت إضافة الفئة"),
    "categoryAddedDescription": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة الفئة إلى قائمتك",
    ),
    "categoryDeleted": MessageLookupByLibrary.simpleMessage("تم حذف الفئة"),
    "categoryDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "تم حذف الفئة من قائمتك",
    ),
    "categoryDetails": MessageLookupByLibrary.simpleMessage("تفاصيل الفئة"),
    "categoryDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "اجعل الأسماء قصيرة وواضحة، مثل البيتزا والسلطات",
    ),
    "categoryFailed": MessageLookupByLibrary.simpleMessage("فشلت معالجة الفئة"),
    "categoryHiddenStatusDescription": MessageLookupByLibrary.simpleMessage(
      "القسم أصبح مخفيًا الآن من قائمتك",
    ),
    "categoryImage": MessageLookupByLibrary.simpleMessage("صورة الفئة"),
    "categoryImageDescription": MessageLookupByLibrary.simpleMessage(
      "تساعد الصورة عالية الجودة العملاء على التعرف على هذه الفئة",
    ),
    "categoryInfo": MessageLookupByLibrary.simpleMessage(
      "تساعد الفئات العملاء على التنقل في قائمتك. نوصي بإبقاء أسماء الفئات قصيرة واستخدام صور عالية الجودة.",
    ),
    "categoryItems": MessageLookupByLibrary.simpleMessage("أصناف الفئة"),
    "categoryLiveStatusDescription": MessageLookupByLibrary.simpleMessage(
      "القسم أصبح مرئيًا الآن في قائمتك",
    ),
    "categoryName": MessageLookupByLibrary.simpleMessage("اسم الفئة"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "مثال: بيتزا، معكرونة، إلخ.",
    ),
    "categoryToggled": MessageLookupByLibrary.simpleMessage(
      "تم تغيير حالة الفئة",
    ),
    "categoryUpdated": MessageLookupByLibrary.simpleMessage("تم تحديث الفئة"),
    "categoryUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الفئة في قائمتك",
    ),
    "categoryVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "تحكم في ظهور هذه الفئة للعملاء",
    ),
    "change": MessageLookupByLibrary.simpleMessage("تغيير"),
    "changePassword": MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
    "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور الجديدة وفقًا للمتطلبات التالية لأمان حسابك",
    ),
    "changePasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "تحقق من بريدك الإلكتروني برمز لتعيين كلمة مرور جديدة",
    ),
    "checkInternetConnection": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصالك بالإنترنت.",
    ),
    "chooseBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "اختر لون خلفية صفحات موقعك",
    ),
    "choosePlanDescription": MessageLookupByLibrary.simpleMessage(
      "افتح جميع أدوات RestoQR Pro لمطعمك",
    ),
    "choosePrimaryColor": MessageLookupByLibrary.simpleMessage(
      "اختر اللون الأساسي لعلامتك التجارية",
    ),
    "chooseTypography": MessageLookupByLibrary.simpleMessage(
      "اختر نمط الطباعة الذي يناسب أسلوب مطعمك",
    ),
    "clicks": m4,
    "closeTime": MessageLookupByLibrary.simpleMessage("وقت الإغلاق"),
    "closeTimeRequired": MessageLookupByLibrary.simpleMessage(
      "وقت الإغلاق مطلوب",
    ),
    "closeTimeSameAsOpen": MessageLookupByLibrary.simpleMessage(
      "يجب أن يختلف وقت الإغلاق عن وقت الفتح",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("مكتمل"),
    "components": MessageLookupByLibrary.simpleMessage("المكونات"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "connectionError": MessageLookupByLibrary.simpleMessage("خطأ في الاتصال"),
    "controlShadowDepth": MessageLookupByLibrary.simpleMessage(
      "تحكم في عمق الظل أسفل البطاقة",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(" إنشاء حساب"),
    "createLoginCredentials": MessageLookupByLibrary.simpleMessage(
      "أنشئ بيانات تسجيل الدخول لإدارة قائمة مطعمك.",
    ),
    "currentLocation": MessageLookupByLibrary.simpleMessage("الموقع الحالي"),
    "currentPlan": MessageLookupByLibrary.simpleMessage("الخطة الحالية"),
    "currentPlanBadge": MessageLookupByLibrary.simpleMessage("الحالية"),
    "currentPrice": m5,
    "currentSelection": MessageLookupByLibrary.simpleMessage("الاختيار الحالي"),
    "customPeriod": MessageLookupByLibrary.simpleMessage("فترة مخصصة"),
    "customerReviews": MessageLookupByLibrary.simpleMessage("مراجعات العملاء"),
    "customizeBrandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "خصص اللون الأساسي لعلامتك التجارية",
    ),
    "customizeCardRadius": MessageLookupByLibrary.simpleMessage(
      "خصص استدارة بطاقات الأصناف",
    ),
    "customizeWebsiteBackground": MessageLookupByLibrary.simpleMessage(
      "خصص لون خلفية موقعك",
    ),
    "customizeWebsiteFont": MessageLookupByLibrary.simpleMessage(
      "خصص نمط الخط في موقعك",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("الوضع الداكن"),
    "darkModeDescription": MessageLookupByLibrary.simpleMessage(
      "فعّل السمة الداكنة لتحسين المظهر",
    ),
    "dataDrivenDecisions": MessageLookupByLibrary.simpleMessage(
      "قرارات مبنية على البيانات",
    ),
    "dataDrivenDecisionsDescription": MessageLookupByLibrary.simpleMessage(
      "افهم ما يفضله عملاؤك. تتبع مشاهدات القائمة والأصناف الشائعة لتعظيم إيراداتك",
    ),
    "dataError": MessageLookupByLibrary.simpleMessage("خطأ في البيانات"),
    "daysAgo": m6,
    "defaultLanguage": MessageLookupByLibrary.simpleMessage("افتراضي"),
    "delete": MessageLookupByLibrary.simpleMessage("حذف"),
    "deleteBanner": MessageLookupByLibrary.simpleMessage("حذف اللافتة"),
    "deleteBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في حذف هذه اللافتة؟",
    ),
    "deleteExpiredBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في حذف هذه اللافتة المنتهية نهائيًا؟",
    ),
    "deleteItem": MessageLookupByLibrary.simpleMessage("حذف الصنف"),
    "deleteItemConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في حذف هذا الصنف؟ \nلا يمكن التراجع عن هذا الإجراء.",
    ),
    "deleteOffer": MessageLookupByLibrary.simpleMessage("حذف العرض"),
    "deleteOfferConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في حذف هذا العرض؟ \nلا يمكن التراجع عن هذا الإجراء.",
    ),
    "deleteOfferConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "حذف العرض",
    ),
    "description": MessageLookupByLibrary.simpleMessage("الوصف"),
    "descriptionHint": MessageLookupByLibrary.simpleMessage(
      "صف المكونات أو مسببات الحساسية أو طريقة التحضير...",
    ),
    "descriptionOptional": MessageLookupByLibrary.simpleMessage(
      "الوصف (اختياري)",
    ),
    "differentPrice": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال سعر مختلف",
    ),
    "discountLessThanOriginal": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون السعر بعد الخصم أقل من السعر الأصلي",
    ),
    "discountPercentage": m7,
    "discountedPrice": MessageLookupByLibrary.simpleMessage("السعر بعد الخصم"),
    "discountedPriceHint": MessageLookupByLibrary.simpleMessage(
      "أدخل السعر الجديد (مثال: 19.99)",
    ),
    "displaySetting": MessageLookupByLibrary.simpleMessage("إعداد العرض"),
    "dynamicContentDescription": MessageLookupByLibrary.simpleMessage(
      "تفاعل مع عملائك من خلال محتوى ديناميكي",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("تعديل"),
    "editBanner": MessageLookupByLibrary.simpleMessage("تعديل اللافتة"),
    "editCategory": MessageLookupByLibrary.simpleMessage("تعديل الفئة"),
    "editItem": MessageLookupByLibrary.simpleMessage("تعديل الصنف"),
    "editItemDetails": MessageLookupByLibrary.simpleMessage(
      "تعديل تفاصيل الصنف",
    ),
    "editOffer": MessageLookupByLibrary.simpleMessage("تعديل العرض"),
    "editOfferTitle": MessageLookupByLibrary.simpleMessage("تعديل العرض"),
    "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "emailAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "يوجد حساب بهذا البريد الإلكتروني بالفعل.",
    ),
    "emailNotConfirmed": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد عنوان بريدك الإلكتروني قبل تسجيل الدخول.",
    ),
    "emailNotFound": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني غير موجود",
    ),
    "emailNotFoundDescription": MessageLookupByLibrary.simpleMessage(
      "لم نعثر على بريدك الإلكتروني",
    ),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني مطلوب",
    ),
    "enableShadow": MessageLookupByLibrary.simpleMessage("تفعيل الظل"),
    "endDate": MessageLookupByLibrary.simpleMessage("تاريخ الانتهاء"),
    "ended": m8,
    "enterCategoryName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم الفئة",
    ),
    "enterCountryNameOrCode": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم الدولة أو رمزها",
    ),
    "enterDescription": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال الوصف",
    ),
    "enterDiscountedPrice": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال السعر بعد الخصم",
    ),
    "enterItemName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم الصنف",
    ),
    "enterOfferName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم العرض",
    ),
    "enterPrice": MessageLookupByLibrary.simpleMessage("يرجى إدخال السعر"),
    "enterRestaurantAddress": MessageLookupByLibrary.simpleMessage(
      "أدخل عنوان مطعمك",
    ),
    "enterRestaurantName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم مطعمك",
    ),
    "enterVerificationCode": MessageLookupByLibrary.simpleMessage(
      "أدخل رمز التحقق",
    ),
    "enterYourEmail": MessageLookupByLibrary.simpleMessage(
      "أدخل بريدك الإلكتروني",
    ),
    "enterYourFullName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسمك الكامل",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور",
    ),
    "enterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "أدخل رقم هاتفك",
    ),
    "error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "errorLoadingBanners": MessageLookupByLibrary.simpleMessage(
      "خطأ أثناء تحميل اللافتات",
    ),
    "errorLoadingTopItems": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل الأصناف الأكثر مشاهدة",
    ),
    "eventsBreakdown": MessageLookupByLibrary.simpleMessage("تفصيل التفاعلات"),
    "eventsBreakdownDescription": MessageLookupByLibrary.simpleMessage(
      "تفاعلات العملاء المسجلة خلال الفترة المحددة",
    ),
    "expirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "تاريخ ووقت انتهاء الصلاحية (اختياري)",
    ),
    "expired": MessageLookupByLibrary.simpleMessage("منتهية الصلاحية"),
    "expires": m9,
    "failedToLoadAnalytics": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل التحليلات",
    ),
    "failedToLoadBanners": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل اللافتات",
    ),
    "failedToLoadCategories": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل الفئات",
    ),
    "failedToLoadCustomizations": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل التخصيصات",
    ),
    "failedToLoadItems": m10,
    "failedToLoadReviews": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل المراجعات",
    ),
    "failedToOpenInBrowser": MessageLookupByLibrary.simpleMessage(
      "فشل الفتح في المتصفح",
    ),
    "favoritesCount": MessageLookupByLibrary.simpleMessage("المفضلة"),
    "favoritesShortLabel": m11,
    "featureAnalyticsDetails": MessageLookupByLibrary.simpleMessage(
      "التحليلات التفصيلية والفلاتر",
    ),
    "featureBundleOffers": MessageLookupByLibrary.simpleMessage("باقات العروض"),
    "featureCustomerReviews": MessageLookupByLibrary.simpleMessage(
      "تقييمات العملاء",
    ),
    "featureItemDiscounts": MessageLookupByLibrary.simpleMessage(
      "خصومات الأصناف",
    ),
    "featureLockedError": MessageLookupByLibrary.simpleMessage(
      "تتطلب هذه الميزة اشتراكًا نشطًا في RestoQR Pro.",
    ),
    "featureLockedExpired": m12,
    "featureLockedExpiredWithDate": m13,
    "featureLockedLimitExpired": m14,
    "featureLockedLimitReached": m15,
    "featureLockedNotSubscribed": m16,
    "featureLockedOnHold": m17,
    "featureLockedTitle": m18,
    "featureMenuCategories": MessageLookupByLibrary.simpleMessage(
      "أقسام القائمة",
    ),
    "featureMenuItems": MessageLookupByLibrary.simpleMessage("أصناف القائمة"),
    "featurePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "البانرات الترويجية",
    ),
    "featureQrPrintPdf": MessageLookupByLibrary.simpleMessage(
      "طباعة وتصدير رمز QR",
    ),
    "featureWebsiteTheme": MessageLookupByLibrary.simpleMessage(
      "تخصيص مظهر الموقع",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage(
      "تعذر العثور على الملف المطلوب.",
    ),
    "fileTooLarge": MessageLookupByLibrary.simpleMessage(
      "الملف كبير جدًا. يرجى رفع ملف أصغر.",
    ),
    "fileUploadFailed": MessageLookupByLibrary.simpleMessage(
      "فشل رفع الملف. يرجى التحقق من اتصالك.",
    ),
    "fillItemDetails": MessageLookupByLibrary.simpleMessage(
      "أدخل الاسم والسعر ووصفًا موجزًا",
    ),
    "fontClean": MessageLookupByLibrary.simpleMessage("بسيط"),
    "fontElegant": MessageLookupByLibrary.simpleMessage("أنيق"),
    "fontModern": MessageLookupByLibrary.simpleMessage("عصري"),
    "fontStyle": MessageLookupByLibrary.simpleMessage("نمط الخط"),
    "fontStylePreview": MessageLookupByLibrary.simpleMessage("معاينة نمط الخط"),
    "fontStylePreviewDescription": MessageLookupByLibrary.simpleMessage(
      "شاهد مظهر الخط المحدد في قائمتك",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "هل نسيت كلمة المرور؟",
    ),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "أدخل بريدك الإلكتروني وسنرسل إليك رمز تحقق لإعادة تعيين كلمة المرور.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور",
    ),
    "freePromoBannerMessage": m19,
    "freeTrialAvailable": MessageLookupByLibrary.simpleMessage(
      "يشمل فترة تجريبية مجانية",
    ),
    "generateQrCodes": MessageLookupByLibrary.simpleMessage("إنشاء رموز QR"),
    "generateQrCodesDescription": MessageLookupByLibrary.simpleMessage(
      "أنشئ رموز QR فريدة لقوائمك ليتمكن العملاء من مسحها والوصول إليها فورًا",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("ابدأ الآن"),
    "goToDashboard": MessageLookupByLibrary.simpleMessage(
      "الانتقال إلى لوحة التحكم",
    ),
    "goToLogin": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "grilledSalmon": MessageLookupByLibrary.simpleMessage(
      "سلمون مشوي — \$18.99",
    ),
    "hidden": MessageLookupByLibrary.simpleMessage("مخفي"),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "hoursAgo": m20,
    "imageCompressionFailed": MessageLookupByLibrary.simpleMessage(
      "فشل معالجة الصورة المحددة. يرجى تجربة صورة أخرى.",
    ),
    "imageMustBeLessThanFiveMb": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون حجم الصورة أقل من 5 ميجابايت",
    ),
    "imagesRequired": MessageLookupByLibrary.simpleMessage("الصور مطلوبة"),
    "incorrectCredentials": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني أو كلمة المرور غير صحيحة. يرجى المحاولة مرة أخرى.",
    ),
    "ingredientCount": m21,
    "ingredientHint": MessageLookupByLibrary.simpleMessage(
      "مثال: دجاج، أرز، خضروات",
    ),
    "ingredientLabel": m22,
    "ingredientPerLine": MessageLookupByLibrary.simpleMessage(
      "مكوّن واحد في كل سطر لقوائم واضحة.",
    ),
    "ingredientsCount": m23,
    "ingredientsDescription": MessageLookupByLibrary.simpleMessage(
      "أدرج المكونات الرئيسية لمساعدة العملاء ذوي التفضيلات الغذائية أو الحساسية",
    ),
    "ingredientsOptional": MessageLookupByLibrary.simpleMessage(
      "المكونات (اختياري)",
    ),
    "ingredientsTip": MessageLookupByLibrary.simpleMessage(
      "نصيحة: اترك الحقل فارغًا لتخطيه.",
    ),
    "insufficientFunds": MessageLookupByLibrary.simpleMessage(
      "لا تملك أموالًا كافية لإكمال هذا الإجراء.",
    ),
    "interactionsLabel": m24,
    "invalidEmail": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني غير صالح",
    ),
    "invalidNumber": MessageLookupByLibrary.simpleMessage("الرقم غير صالح"),
    "invalidOperationState": MessageLookupByLibrary.simpleMessage(
      "لا يمكن متابعة العملية بسبب حالة غير صالحة.",
    ),
    "itemAdded": MessageLookupByLibrary.simpleMessage("تمت إضافة الصنف"),
    "itemAddedDescription": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة الصنف إلى قائمتك بنجاح.",
    ),
    "itemCartLabel": MessageLookupByLibrary.simpleMessage(
      "إضافات الأطباق للسلة",
    ),
    "itemDeleted": MessageLookupByLibrary.simpleMessage("تم حذف الصنف"),
    "itemDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "تم حذف الصنف من قائمتك بنجاح.",
    ),
    "itemDetails": MessageLookupByLibrary.simpleMessage("تفاصيل الصنف"),
    "itemFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "مفضلات الأطباق",
    ),
    "itemImages": MessageLookupByLibrary.simpleMessage("صور الصنف"),
    "itemInstructions": MessageLookupByLibrary.simpleMessage(
      "اضغط على صنف لعرض التفاصيل أو إجراء تغييرات",
    ),
    "itemName": MessageLookupByLibrary.simpleMessage("اسم الصنف"),
    "itemNameHint": MessageLookupByLibrary.simpleMessage(
      "مثال: معكرونة دجاج ألفريدو",
    ),
    "itemUpdated": MessageLookupByLibrary.simpleMessage("تم تحديث الصنف"),
    "itemUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الصنف في قائمتك بنجاح.",
    ),
    "itemViews": MessageLookupByLibrary.simpleMessage("مشاهدات الأصناف"),
    "itemViewsCount": m25,
    "itemVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "تحكم في ظهور هذا الصنف للعملاء",
    ),
    "itemVisibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "الصنف مرئي للعملاء",
    ),
    "items": MessageLookupByLibrary.simpleMessage("الأصناف"),
    "itemsCount": m26,
    "justNow": MessageLookupByLibrary.simpleMessage("الآن"),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "last30Days": MessageLookupByLibrary.simpleMessage("٣٠ يوماً"),
    "last7Days": MessageLookupByLibrary.simpleMessage("٧ أيام"),
    "later": MessageLookupByLibrary.simpleMessage("لاحقًا"),
    "leaderboard": MessageLookupByLibrary.simpleMessage("لوحة المتصدرين"),
    "leaderboardDescription": MessageLookupByLibrary.simpleMessage(
      "الأصناف مرتبة حسب إجمالي المشاهدات في قائمتك",
    ),
    "limitedTimeOffer": MessageLookupByLibrary.simpleMessage(
      "عرض لفترة محدودة (اختياري)",
    ),
    "live": MessageLookupByLibrary.simpleMessage("مباشر"),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "loginFailed": MessageLookupByLibrary.simpleMessage("فشل تسجيل الدخول"),
    "logoRequired": MessageLookupByLibrary.simpleMessage("الشعار مطلوب"),
    "makeBannerLive": MessageLookupByLibrary.simpleMessage(
      "هل تريد تفعيل اللافتة الآن؟",
    ),
    "manageInGooglePlay": MessageLookupByLibrary.simpleMessage(
      "الإدارة عبر Google Play",
    ),
    "manageItem": MessageLookupByLibrary.simpleMessage("إدارة الصنف"),
    "manageMultipleBranches": MessageLookupByLibrary.simpleMessage(
      "إدارة فروع متعددة",
    ),
    "manageMultipleBranchesDescription": MessageLookupByLibrary.simpleMessage(
      "تحكم في القوائم والأسعار ورموز QR لجميع مواقعك من لوحة تحكم واحدة.",
    ),
    "manageNotificationPreferences": MessageLookupByLibrary.simpleMessage(
      "إدارة تفضيلات الإشعارات",
    ),
    "manageOffer": MessageLookupByLibrary.simpleMessage("إدارة العرض"),
    "managePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "إدارة اللافتات والإعلانات الترويجية",
    ),
    "mandatoryUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "يتوفر إصدار جديد من RestoQR. يرجى التحديث لمواصلة استخدام التطبيق.",
    ),
    "marketingAndPromotions": MessageLookupByLibrary.simpleMessage(
      "التسويق والعروض الترويجية",
    ),
    "menuCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "إدارة فئات قائمتك وأصنافها",
    ),
    "menuInteractionsDescription": MessageLookupByLibrary.simpleMessage(
      "ابقَ على اطلاع بتفاعلات العملاء مع قائمتك",
    ),
    "menuUrlCopied": MessageLookupByLibrary.simpleMessage(
      "تم نسخ رابط القائمة إلى الحافظة",
    ),
    "menuVisits": MessageLookupByLibrary.simpleMessage("زيارات القائمة"),
    "minutesAgo": m27,
    "missingRelatedData": MessageLookupByLibrary.simpleMessage(
      "فشلت العملية لأنها تعتمد على بيانات مفقودة.",
    ),
    "moreComponentsInfo": MessageLookupByLibrary.simpleMessage(
      "ستتم إضافة المزيد من المكونات في التحديثات المستقبلية!",
    ),
    "myMenu": MessageLookupByLibrary.simpleMessage("قائمتي"),
    "newMenuVisits": MessageLookupByLibrary.simpleMessage(
      "زيارات جديدة للقائمة",
    ),
    "newToRestoQr": MessageLookupByLibrary.simpleMessage(
      "هل أنت جديد على RestoQR؟",
    ),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "noActiveBanners": MessageLookupByLibrary.simpleMessage(
      "لا توجد لافتات نشطة",
    ),
    "noActiveBannersDescription": MessageLookupByLibrary.simpleMessage(
      "لا توجد لديك لافتات نشطة حاليًا.",
    ),
    "noActiveBannersTitle": MessageLookupByLibrary.simpleMessage(
      "لا توجد لافتات نشطة",
    ),
    "noAnalyticsActivity": MessageLookupByLibrary.simpleMessage(
      "لا توجد تفاعلات مسجلة لهذه الفترة بعد",
    ),
    "noBanners": MessageLookupByLibrary.simpleMessage("لا توجد لافتات"),
    "noBannersDescription": MessageLookupByLibrary.simpleMessage(
      "لا توجد لديك لافتات حاليًا. أضف بعضها للترويج لأصناف قائمتك!",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على فئات",
    ),
    "noCategoriesYet": MessageLookupByLibrary.simpleMessage("لا توجد فئات بعد"),
    "noCompletedBanners": MessageLookupByLibrary.simpleMessage(
      "لا توجد لافتات مكتملة",
    ),
    "noCompletedBannersDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا اللافتات التي انتهت صلاحيتها.",
    ),
    "noDiscount": MessageLookupByLibrary.simpleMessage("لا يوجد خصم"),
    "noExpiration": MessageLookupByLibrary.simpleMessage("بلا انتهاء صلاحية"),
    "noExpirationDate": MessageLookupByLibrary.simpleMessage(
      "لا يوجد تاريخ انتهاء صلاحية",
    ),
    "noItems": MessageLookupByLibrary.simpleMessage("لا توجد أصناف"),
    "noItemsAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد أصناف متاحة لإضافتها إلى هذا العرض.",
    ),
    "noItemsFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على أصناف",
    ),
    "noItemsInCategory": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على أصناف في هذه الفئة",
    ),
    "noItemsToDisplay": MessageLookupByLibrary.simpleMessage(
      "لا توجد أصناف لعرضها.",
    ),
    "noOffersYet": MessageLookupByLibrary.simpleMessage("لا توجد عروض بعد"),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد خطط اشتراك متاحة حاليًا.",
    ),
    "noRedirect": MessageLookupByLibrary.simpleMessage("لا توجد إعادة توجيه"),
    "noRedirectLink": MessageLookupByLibrary.simpleMessage(
      "لا يوجد رابط إعادة توجيه",
    ),
    "noReviewsForFilter": MessageLookupByLibrary.simpleMessage(
      "لا توجد مراجعات بهذا التقييم بعد",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage("لا توجد مراجعات بعد"),
    "notNow": MessageLookupByLibrary.simpleMessage("ليس الآن"),
    "notificationSettings": MessageLookupByLibrary.simpleMessage(
      "إعدادات الإشعارات",
    ),
    "notificationSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "التغييرات التي تُجرى هنا تؤثر فقط في إشعارات هذا الجهاز.",
    ),
    "offerActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تفعيل العرض بنجاح",
    ),
    "offerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة العرض بنجاح",
    ),
    "offerCartLabel": MessageLookupByLibrary.simpleMessage(
      "إضافات العروض للسلة",
    ),
    "offerDeactivatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء تفعيل العرض بنجاح",
    ),
    "offerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "تم حذف العرض بنجاح",
    ),
    "offerDetails": MessageLookupByLibrary.simpleMessage("تفاصيل العرض"),
    "offerDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "أضف التفاصيل التي يحتاج العملاء إلى معرفتها عن هذا العرض",
    ),
    "offerInstructions": MessageLookupByLibrary.simpleMessage(
      "اضغط على عرض لعرض التفاصيل أو إجراء تغييرات",
    ),
    "offerItems": MessageLookupByLibrary.simpleMessage("أصناف العرض"),
    "offerItemsDescription": MessageLookupByLibrary.simpleMessage(
      "أدرج الأصناف المشمولة في العرض",
    ),
    "offerName": MessageLookupByLibrary.simpleMessage("اسم العرض"),
    "offerNameHint": MessageLookupByLibrary.simpleMessage(
      "مثال: وجبة كبيرة متنوعة",
    ),
    "offerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث العرض بنجاح",
    ),
    "offerViewsLabel": MessageLookupByLibrary.simpleMessage("مشاهدات العروض"),
    "offers": MessageLookupByLibrary.simpleMessage("العروض"),
    "offlineProMutationBlocked": MessageLookupByLibrary.simpleMessage(
      "يرجى إعادة الاتصال بالإنترنت للتحقق من اشتراك برو قبل إجراء هذا التعديل.",
    ),
    "open": MessageLookupByLibrary.simpleMessage("فتح"),
    "openQrCodeInBrowserError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ أثناء محاولة فتح رمز QR في المتصفح.",
    ),
    "openTime": MessageLookupByLibrary.simpleMessage("وقت الفتح"),
    "openTimeRequired": MessageLookupByLibrary.simpleMessage("وقت الفتح مطلوب"),
    "openingHours": MessageLookupByLibrary.simpleMessage("ساعات العمل"),
    "operationTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة العملية. يرجى المحاولة مرة أخرى.",
    ),
    "optionalUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "يتوفر إصدار جديد من RestoQR. هل تريد التحديث؟",
    ),
    "orderNow": MessageLookupByLibrary.simpleMessage("اطلب الآن"),
    "otpRequired": MessageLookupByLibrary.simpleMessage("رمز التحقق مطلوب"),
    "otpSendFailed": MessageLookupByLibrary.simpleMessage(
      "فشل إرسال رمز التحقق. يرجى المحاولة مرة أخرى.",
    ),
    "otpSent": MessageLookupByLibrary.simpleMessage("تم إرسال رمز التحقق"),
    "otpSentToEmail": MessageLookupByLibrary.simpleMessage(
      "تم إرسال رمز التحقق إلى بريدك الإلكتروني",
    ),
    "otpVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "رمز التحقق غير صالح أو منتهي الصلاحية. يرجى المحاولة مرة أخرى.",
    ),
    "outOfFive": m28,
    "ownedByOtherAccount": MessageLookupByLibrary.simpleMessage(
      "اشتراك Google Play هذا مرتبط بالفعل بحساب RestoQR آخر.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordChangeFailed": MessageLookupByLibrary.simpleMessage(
      "تعذر تحديث كلمة المرور حاليًا. يرجى المحاولة مرة أخرى.",
    ),
    "passwordChanged": MessageLookupByLibrary.simpleMessage(
      "تم تغيير كلمة المرور",
    ),
    "passwordChangedDescription": MessageLookupByLibrary.simpleMessage(
      "تهانينا، تم تغيير كلمة مرور حسابك. يمكنك الآن الوصول إلى حسابك باستخدام كلمة المرور الجديدة",
    ),
    "passwordConfirmationRequired": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور مطلوب",
    ),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور مطلوبة",
    ),
    "passwordRequirementsNotMet": MessageLookupByLibrary.simpleMessage(
      "يجب أن تستوفي كلمة المرور جميع المتطلبات أدناه",
    ),
    "passwordTooShort": MessageLookupByLibrary.simpleMessage(
      "يجب أن تتكون كلمة المرور من 6 أحرف على الأقل.",
    ),
    "passwordsNotIdentical": MessageLookupByLibrary.simpleMessage(
      "كلمتا المرور غير متطابقتين",
    ),
    "paymentIssueBannerGrace": MessageLookupByLibrary.simpleMessage(
      "تعذر تجديد اشتراكك. يرجى تحديث وسيلة الدفع في Google Play للاحتفاظ بميزات برو.",
    ),
    "paymentIssueBannerHold": MessageLookupByLibrary.simpleMessage(
      "تم تعليق اشتراكك بسبب مشكلة في الدفع. يرجى تحديث وسيلة الدفع في Google Play لاستعادة الوصول.",
    ),
    "paymentIssueBannerTitle": MessageLookupByLibrary.simpleMessage(
      "إجراء مطلوب: مشكلة في الدفع",
    ),
    "paymentPendingDescription": MessageLookupByLibrary.simpleMessage(
      "يتم معالجة دفعتك عبر Google Play. سيتم فتح الميزات تلقائيًا فور التأكيد.",
    ),
    "paymentPendingTitle": MessageLookupByLibrary.simpleMessage(
      "الدفع قيد المعالجة",
    ),
    "permissionDenied": MessageLookupByLibrary.simpleMessage(
      "ليس لديك صلاحية لتنفيذ هذا الإجراء.",
    ),
    "personalizeMenuDescription": MessageLookupByLibrary.simpleMessage(
      "خصص مظهر قائمتك الرقمية للعملاء",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "phoneRequired": MessageLookupByLibrary.simpleMessage("رقم الهاتف مطلوب"),
    "pickAColor": MessageLookupByLibrary.simpleMessage("اختر لونًا"),
    "planBadgeExpired": MessageLookupByLibrary.simpleMessage("منتهي الصلاحية"),
    "planBadgeFree": MessageLookupByLibrary.simpleMessage("الخطة المجانية"),
    "planBadgeFreeLaunch": MessageLookupByLibrary.simpleMessage("إطلاق مجاني"),
    "planBadgePaymentIssue": MessageLookupByLibrary.simpleMessage("مشكلة دفع"),
    "planBadgePro": MessageLookupByLibrary.simpleMessage("برو"),
    "planBadgeProTrial": MessageLookupByLibrary.simpleMessage("تجربة برو"),
    "planLimitReachedError": MessageLookupByLibrary.simpleMessage(
      "لقد وصلت إلى الحد الأقصى لخطتك الحالية. قم بالترقية إلى برو لإضافة المزيد.",
    ),
    "platformUpdatesDescription": MessageLookupByLibrary.simpleMessage(
      "تحديثات المنصة وتحسينات الأداء",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسمك",
    ),
    "preferedLanguage": MessageLookupByLibrary.simpleMessage("اللغة المفضلة"),
    "preferedLanguageDescription": MessageLookupByLibrary.simpleMessage(
      "اختر اللغة المفضلة لتجربة التطبيق",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("معاينة"),
    "previewBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "معاينة لون الخلفية",
    ),
    "price": MessageLookupByLibrary.simpleMessage("السعر"),
    "priceHint": MessageLookupByLibrary.simpleMessage("مثال: 12.99"),
    "priceTag": MessageLookupByLibrary.simpleMessage("بطاقة السعر"),
    "primaryColorPreview": MessageLookupByLibrary.simpleMessage(
      "معاينة اللون الأساسي",
    ),
    "primaryColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "شاهد مظهر لون علامتك التجارية على العناصر الأساسية",
    ),
    "print": MessageLookupByLibrary.simpleMessage("طباعة"),
    "printFailed": MessageLookupByLibrary.simpleMessage("فشلت الطباعة"),
    "procedureError": MessageLookupByLibrary.simpleMessage("خطأ في الإجراء"),
    "procedureExecutionFailed": MessageLookupByLibrary.simpleMessage(
      "حدثت مشكلة أثناء تنفيذ الإجراء المطلوب.",
    ),
    "procedurePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "لا تملك الصلاحيات اللازمة لتشغيل هذا الإجراء.",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "profileDetails": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الملف الشخصي",
    ),
    "profileDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "عرض وتعديل معلومات ملفك الشخصي",
    ),
    "profileSettings": MessageLookupByLibrary.simpleMessage(
      "إعدادات الملف الشخصي",
    ),
    "profileUpdated": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الملف الشخصي",
    ),
    "profileUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "تم تحديث معلومات ملفك الشخصي بنجاح.",
    ),
    "promoClicks": MessageLookupByLibrary.simpleMessage(
      "نقرات العروض الترويجية",
    ),
    "promotionalBanners": MessageLookupByLibrary.simpleMessage(
      "لافتات ترويجية",
    ),
    "purchaseCanceled": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء عملية الشراء.",
    ),
    "purchaseVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "تعذر التحقق من عملية الشراء حاليًا. يرجى المحاولة مرة أخرى بعد قليل.",
    ),
    "qrCode": MessageLookupByLibrary.simpleMessage("رمز QR"),
    "qrCodeActionsDescription": MessageLookupByLibrary.simpleMessage(
      "شارك رمز QR الخاص بك أو احفظه للترويج لقائمتك",
    ),
    "qrCodeInfo": MessageLookupByLibrary.simpleMessage(
      "يؤدي مسح هذا الرمز إلى توجيه العملاء مباشرةً إلى قائمة مطعمك الرقمية",
    ),
    "qrPrintErrorDescription": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ أثناء محاولة طباعة رمز QR. يرجى المحاولة مرة أخرى.",
    ),
    "qrSaveErrorDescription": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ أثناء محاولة حفظ رمز QR في المعرض. يرجى المحاولة مرة أخرى.",
    ),
    "qrScanNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "استقبل إشعارات عند قيام شخص بمسح رمز QR الخاص بك",
    ),
    "qrShareErrorDescription": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ أثناء محاولة مشاركة رابط رمز QR. يرجى المحاولة مرة أخرى.",
    ),
    "quickBrownFox": MessageLookupByLibrary.simpleMessage(
      "الثعلب البني السريع",
    ),
    "ratingsAndReviews": MessageLookupByLibrary.simpleMessage(
      "التقييمات والمراجعات",
    ),
    "ratingsAndReviewsDescription": MessageLookupByLibrary.simpleMessage(
      "أحدث التقييمات وآراء عملائك",
    ),
    "recordAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "هذا السجل موجود بالفعل. يرجى استخدام سجل مختلف.",
    ),
    "redirectToItemOptional": MessageLookupByLibrary.simpleMessage(
      "إعادة التوجيه إلى صنف (اختياري)",
    ),
    "reenterTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "أعد إدخال كلمة المرور نفسها",
    ),
    "registerRestaurant": MessageLookupByLibrary.simpleMessage("تسجيل المطعم"),
    "registerRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "انضم إلى آلاف الأماكن. أنشئ ملفك، وارفع شعارك، واستعد لتقديم خدماتك رقميًا.",
    ),
    "removeDiscount": MessageLookupByLibrary.simpleMessage("إزالة الخصم"),
    "removeDiscountConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في إزالة الخصم من هذا الصنف؟",
    ),
    "removeDiscountTitle": MessageLookupByLibrary.simpleMessage("إزالة الخصم"),
    "renewPlan": MessageLookupByLibrary.simpleMessage("تجديد الخطة"),
    "republishBanner": MessageLookupByLibrary.simpleMessage(
      "إعادة نشر اللافتة",
    ),
    "requestProcessingFailed": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ أثناء معالجة طلبك.",
    ),
    "requestTimedOut": MessageLookupByLibrary.simpleMessage("انتهت مهلة الطلب"),
    "requestTooSlow": MessageLookupByLibrary.simpleMessage(
      "استغرقت العملية وقتًا طويلًا جدًا. يرجى التحقق من سرعة اتصالك أو المحاولة لاحقًا.",
    ),
    "resendCode": MessageLookupByLibrary.simpleMessage("إعادة إرسال الرمز"),
    "resendCodeIn": MessageLookupByLibrary.simpleMessage(
      "إعادة إرسال الرمز خلال:",
    ),
    "restQrTagline": MessageLookupByLibrary.simpleMessage(
      "مطعمك، على بُعد عملية مسح واحدة.",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage("إعادة تشغيل التطبيق"),
    "restaurantAddress": MessageLookupByLibrary.simpleMessage("عنوان المطعم"),
    "restaurantAddressRequired": MessageLookupByLibrary.simpleMessage(
      "عنوان المطعم مطلوب",
    ),
    "restaurantFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "مفضلات المطعم",
    ),
    "restaurantLocation": MessageLookupByLibrary.simpleMessage("موقع المطعم"),
    "restaurantLocationRequired": MessageLookupByLibrary.simpleMessage(
      "موقع المطعم مطلوب",
    ),
    "restaurantName": MessageLookupByLibrary.simpleMessage("اسم المطعم"),
    "restaurantNameHint": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم مطعمك",
    ),
    "restaurantNameRequired": MessageLookupByLibrary.simpleMessage(
      "اسم المطعم مطلوب",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "استعادة المشتريات",
    ),
    "restorePurchasesEmpty": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على اشتراكات نشطة في حساب Google Play هذا",
    ),
    "restorePurchasesSuccess": MessageLookupByLibrary.simpleMessage(
      "تمت استعادة المشتريات",
    ),
    "salmonDescription": MessageLookupByLibrary.simpleMessage(
      "شرائح سلمون أطلسي طازجة مع صلصة زبدة الليمون.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("حفظ"),
    "saveCategory": MessageLookupByLibrary.simpleMessage("حفظ الفئة"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("حفظ التغييرات"),
    "saveDataFailed": MessageLookupByLibrary.simpleMessage(
      "حدثت مشكلة أثناء حفظ بياناتك.",
    ),
    "saveFailed": MessageLookupByLibrary.simpleMessage("فشل الحفظ"),
    "saveItem": MessageLookupByLibrary.simpleMessage("حفظ الصنف"),
    "saveOffer": MessageLookupByLibrary.simpleMessage("حفظ العرض"),
    "saveToGallery": MessageLookupByLibrary.simpleMessage("حفظ في المعرض"),
    "savedToGalleryDescription": MessageLookupByLibrary.simpleMessage(
      "تم حفظ صورة رمز QR في معرض جهازك.",
    ),
    "searchCountry": MessageLookupByLibrary.simpleMessage("البحث عن دولة"),
    "secureAccountAccess": MessageLookupByLibrary.simpleMessage(
      "وصول آمن إلى الحساب",
    ),
    "securityPlatformUpdates": MessageLookupByLibrary.simpleMessage(
      "تحديثات الأمان والمنصة",
    ),
    "select": MessageLookupByLibrary.simpleMessage("اختيار"),
    "selectCloseTime": MessageLookupByLibrary.simpleMessage("اختر وقت الإغلاق"),
    "selectDateRange": MessageLookupByLibrary.simpleMessage(
      "اختر الفترة الزمنية",
    ),
    "selectDateTime": MessageLookupByLibrary.simpleMessage(
      "اختر التاريخ والوقت",
    ),
    "selectFont": MessageLookupByLibrary.simpleMessage("اختر الخط"),
    "selectMenuItem": MessageLookupByLibrary.simpleMessage(
      "اختر صنفًا من القائمة",
    ),
    "selectOfferItems": MessageLookupByLibrary.simpleMessage(
      "اختر أصناف هذا العرض",
    ),
    "selectOpenTime": MessageLookupByLibrary.simpleMessage("اختر وقت الفتح"),
    "selectRestaurantLocation": MessageLookupByLibrary.simpleMessage(
      "اضغط لاختيار موقع مطعمك",
    ),
    "selectYourRestaurant": MessageLookupByLibrary.simpleMessage("اختر مطعمك"),
    "serverFunctionNotFound": MessageLookupByLibrary.simpleMessage(
      "تعذر العثور على وظيفة الخادم المطلوبة.",
    ),
    "serverTimeout": MessageLookupByLibrary.simpleMessage(
      "استغرق الخادم وقتًا طويلًا للرد. يرجى المحاولة مرة أخرى.",
    ),
    "serverTrouble": MessageLookupByLibrary.simpleMessage(
      "تواجه خوادمنا مشكلة حاليًا. نحن نعمل على حلها.",
    ),
    "serverUnreachable": MessageLookupByLibrary.simpleMessage(
      "لا يمكننا الوصول إلى الخادم. يرجى التحقق من اتصالك بالإنترنت والمحاولة مرة أخرى.",
    ),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الخدمة التي تبحث عنها غير متاحة حاليًا.",
    ),
    "setDateTimeForOffer": MessageLookupByLibrary.simpleMessage(
      "حدد تاريخ بداية ونهاية لهذا العرض",
    ),
    "share": MessageLookupByLibrary.simpleMessage("مشاركة"),
    "shareFailed": MessageLookupByLibrary.simpleMessage("فشلت المشاركة"),
    "shareQrCodeImage": MessageLookupByLibrary.simpleMessage(
      "مشاركة صورة رمز QR",
    ),
    "shareUrl": MessageLookupByLibrary.simpleMessage("مشاركة الرابط"),
    "showAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "signInFailed": MessageLookupByLibrary.simpleMessage(
      "تعذر تسجيل دخولك. يرجى المحاولة لاحقًا.",
    ),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول لمواصلة إدارة مطعمك.",
    ),
    "signOut": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "signOutConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في تسجيل الخروج؟",
    ),
    "signUpFailed": MessageLookupByLibrary.simpleMessage(
      "تعذر إنشاء حسابك حاليًا. يرجى المحاولة مرة أخرى.",
    ),
    "signoutDescription": MessageLookupByLibrary.simpleMessage(
      "سيكون عليك تسجيل الدخول مرة أخرى للوصول إلى لوحة التحكم الخاصة بك.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("تاريخ البدء"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("اشترك الآن"),
    "subscriptionActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "أصبحت ميزات RestoQR Pro متاحة الآن!",
    ),
    "subscriptionActivatedTitle": MessageLookupByLibrary.simpleMessage(
      "تم تفعيل الاشتراك",
    ),
    "subscriptionExpiredOn": m29,
    "subscriptionExpiresOn": m30,
    "subscriptionFreePromoActive": MessageLookupByLibrary.simpleMessage(
      "ميزات برو مفعّلة مجانًا",
    ),
    "subscriptionFreePromoUntil": m31,
    "subscriptionPaymentOnHoldShort": MessageLookupByLibrary.simpleMessage(
      "مشكلة في الدفع — يلزم التحديث",
    ),
    "subscriptionRenewsOn": m32,
    "subscriptionTrialEndsOn": m33,
    "subscriptionUpgradeToPro": MessageLookupByLibrary.simpleMessage(
      "الترقية إلى برو",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("الاشتراكات"),
    "success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "supportedImageFormats": MessageLookupByLibrary.simpleMessage(
      "الصيغ المدعومة: JPG، PNG، JPEG",
    ),
    "switchPlan": MessageLookupByLibrary.simpleMessage("تغيير الخطة"),
    "systemAndGrowth": MessageLookupByLibrary.simpleMessage("النظام والنمو"),
    "systemError": MessageLookupByLibrary.simpleMessage("خطأ في النظام"),
    "systemUpdates": MessageLookupByLibrary.simpleMessage("تحديثات النظام"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("هذا الشهر"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("هذا الأسبوع"),
    "today": MessageLookupByLibrary.simpleMessage("اليوم"),
    "tokenAccountMismatch": MessageLookupByLibrary.simpleMessage(
      "هذا الاشتراك يخص حسابًا مختلفًا.",
    ),
    "topCategories": MessageLookupByLibrary.simpleMessage(
      "الفئات الأكثر مشاهدة",
    ),
    "topCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "نظرة عامة على فئات قائمتك",
    ),
    "topItems": MessageLookupByLibrary.simpleMessage("الأصناف الأكثر مشاهدة"),
    "topItemsDescription": MessageLookupByLibrary.simpleMessage(
      "الأصناف الأكثر مشاهدة في قائمتك هذا الأسبوع",
    ),
    "topPerformingItems": MessageLookupByLibrary.simpleMessage(
      "الأطباق الأعلى أداءً",
    ),
    "topPerformingOffers": MessageLookupByLibrary.simpleMessage(
      "العروض الأعلى أداءً",
    ),
    "totalClicks": m34,
    "totalEvents": MessageLookupByLibrary.simpleMessage("إجمالي الأحداث"),
    "totalMenuViews": MessageLookupByLibrary.simpleMessage(
      "إجمالي مشاهدات القائمة",
    ),
    "totalMenuVisits": MessageLookupByLibrary.simpleMessage(
      "إجمالي زيارات القائمة",
    ),
    "unexpectedError": MessageLookupByLibrary.simpleMessage("خطأ غير متوقع"),
    "unexpectedErrorDescription": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير متوقع. يرجى المحاولة لاحقًا.",
    ),
    "uniqueSessions": MessageLookupByLibrary.simpleMessage("الجلسات الفريدة"),
    "unsupportedFileFormat": MessageLookupByLibrary.simpleMessage(
      "تنسيق الملف غير مدعوم.",
    ),
    "updateAvailable": MessageLookupByLibrary.simpleMessage("يتوفر تحديث"),
    "updateBanner": MessageLookupByLibrary.simpleMessage("تحديث اللافتة"),
    "updateDiscount": MessageLookupByLibrary.simpleMessage("تحديث الخصم"),
    "updateLogo": MessageLookupByLibrary.simpleMessage("تحديث الشعار"),
    "updateLogoDescription": MessageLookupByLibrary.simpleMessage(
      "اضغط على رمز القلم لتحديث شعارك",
    ),
    "updateNow": MessageLookupByLibrary.simpleMessage("التحديث الآن"),
    "updatePaymentMethod": MessageLookupByLibrary.simpleMessage(
      "تحديث وسيلة الدفع",
    ),
    "updating": MessageLookupByLibrary.simpleMessage("جارٍ التحديث..."),
    "uploadBannerImage": MessageLookupByLibrary.simpleMessage(
      "رفع صورة اللافتة",
    ),
    "uploadCategoryImage": MessageLookupByLibrary.simpleMessage(
      "رفع صورة الفئة",
    ),
    "uploadClearPhotos": MessageLookupByLibrary.simpleMessage(
      "ارفع صورًا واضحة لجذب العملاء إلى هذا الصنف",
    ),
    "uploadError": MessageLookupByLibrary.simpleMessage("خطأ في الرفع"),
    "uploadFoodImages": MessageLookupByLibrary.simpleMessage("رفع صور الطعام"),
    "uploadOfferImage": MessageLookupByLibrary.simpleMessage("رفع صورة العرض"),
    "uploadRestaurantLogo": MessageLookupByLibrary.simpleMessage(
      "رفع شعار المطعم",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("اسم المستخدم"),
    "username": MessageLookupByLibrary.simpleMessage("اسم المستخدم"),
    "usernameHint": MessageLookupByLibrary.simpleMessage("أدخل اسم المستخدم"),
    "usernameRequired": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم المستخدم",
    ),
    "verificationCodeIntro": MessageLookupByLibrary.simpleMessage(
      "لقد أرسلنا رمزًا مكونًا من 4 أرقام إلى:\n",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("تحقق"),
    "verifyEmail": MessageLookupByLibrary.simpleMessage(
      "تأكيد البريد الإلكتروني",
    ),
    "version": m35,
    "versionLoading": MessageLookupByLibrary.simpleMessage(
      "جارٍ تحميل RestoQR...",
    ),
    "viewPlans": MessageLookupByLibrary.simpleMessage("عرض الخطط"),
    "viewsShortLabel": m36,
    "visibleOfTotal": m37,
    "visibleToCustomers": MessageLookupByLibrary.simpleMessage("مرئي للعملاء"),
    "visibleToCustomersDescription": MessageLookupByLibrary.simpleMessage(
      "انشر فورًا في قائمتك الرقمية",
    ),
    "website": MessageLookupByLibrary.simpleMessage("الموقع"),
    "websiteChangesSaved": MessageLookupByLibrary.simpleMessage(
      "تم حفظ تغييراتك وستظهر في قائمتك الرقمية قريبًا.",
    ),
    "websiteCustomization": MessageLookupByLibrary.simpleMessage(
      "تخصيص الموقع",
    ),
    "websiteUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الموقع بنجاح!",
    ),
    "weekly": MessageLookupByLibrary.simpleMessage("هذا الأسبوع"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("مرحبًا بعودتك"),
    "welcomeBackHome": MessageLookupByLibrary.simpleMessage("مرحبًا بعودتك"),
    "yesterday": MessageLookupByLibrary.simpleMessage("أمس"),
  };
}
