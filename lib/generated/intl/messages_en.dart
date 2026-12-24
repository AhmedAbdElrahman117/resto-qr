// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(active, total) => "${active} active of ${total}";

  static String m1(count) => "Interactions: ${count}";

  static String m2(count) => "Based on ${count} reviews";

  static String m3(count) => "${count} cart";

  static String m4(count) => "${count} Clicks";

  static String m5(price) => "Current Price: ${price}";

  static String m6(count) => "${count} days ago";

  static String m7(value) => "Discount Percentage: ${value}%";

  static String m8(date) => "Ended: ${date}";

  static String m9(date) => "Expires: ${date}";

  static String m10(message) => "Failed to load items: ${message}";

  static String m11(count) => "${count} fav";

  static String m12(feature) =>
      "Your Pro subscription has expired. Renew your plan to unlock ${feature} again.";

  static String m13(date, feature) =>
      "Your Pro subscription expired on ${date}. Renew your plan to unlock ${feature} again.";

  static String m14(date, limit, feature) =>
      "Your Pro subscription expired on ${date} and your restaurant exceeds the Free limit (${limit}). Renew to add more ${feature}.";

  static String m15(limit, feature) =>
      "You have reached the Free plan limit (${limit}) for ${feature}. Upgrade to Pro for higher limits.";

  static String m16(feature) =>
      "Subscribe to RestoQR Pro to unlock ${feature} and grow your restaurant.";

  static String m17(feature) =>
      "Your subscription is on hold due to a failed payment. Update your payment method in Google Play or renew to restore ${feature}.";

  static String m18(feature) => "${feature} is a Pro Feature";

  static String m19(date) =>
      "All Pro features are free during our launch period until ${date}!";

  static String m20(count) => "${count} hours ago";

  static String m21(count) => "${count} items";

  static String m22(index) => "Ingredient ${index}";

  static String m23(count) => "${count} Ingredients";

  static String m24(count) => "${count} clicks";

  static String m25(count) => "${count} views";

  static String m26(count) => "${count} Items";

  static String m27(count) => "${count} min ago";

  static String m28(max) => "out of ${max}";

  static String m29(date) => "Expired on ${date}";

  static String m30(date) => "Expires on ${date}";

  static String m31(date) => "Free Pro access until ${date}";

  static String m32(date) => "Renews on ${date}";

  static String m33(date) => "Trial ends on ${date}";

  static String m34(count) => "${count} Total Clicks";

  static String m35(version) => "RestoQR ${version}";

  static String m36(count) => "${count} views";

  static String m37(visible, total) => "${visible} visible of ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "SelectDateAndTime": MessageLookupByLibrary.simpleMessage(
      "Select Date and Time",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Account"),
    "accountCreated": MessageLookupByLibrary.simpleMessage("Account Created!"),
    "accountCreatedDescription": MessageLookupByLibrary.simpleMessage(
      "Welcome aboard! You are now ready to create and manage your restaurant\'s digital menus.",
    ),
    "accountInfo": MessageLookupByLibrary.simpleMessage("Account Info"),
    "accountNotFound": MessageLookupByLibrary.simpleMessage(
      "No account found with this email.",
    ),
    "accountSecurity": MessageLookupByLibrary.simpleMessage("Account Security"),
    "accountSettings": MessageLookupByLibrary.simpleMessage("Account Settings"),
    "accountSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Manage your profile, notifications and preferences",
    ),
    "actionButton": MessageLookupByLibrary.simpleMessage("Action button"),
    "actions": MessageLookupByLibrary.simpleMessage("Actions"),
    "active": MessageLookupByLibrary.simpleMessage("Active"),
    "activeBanners": MessageLookupByLibrary.simpleMessage("Active Banners"),
    "activeBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Performance of your live promotional banners",
    ),
    "activeOfTotal": m0,
    "activityNotifications": MessageLookupByLibrary.simpleMessage(
      "Activity Notifications",
    ),
    "addAtLeastOneItem": MessageLookupByLibrary.simpleMessage(
      "Please add at least one item",
    ),
    "addBanner": MessageLookupByLibrary.simpleMessage("Add Banner"),
    "addCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Add categories to build your menu and organize your items",
    ),
    "addCategory": MessageLookupByLibrary.simpleMessage("Add Category"),
    "addIngredient": MessageLookupByLibrary.simpleMessage("Add Ingredient"),
    "addIngredients": MessageLookupByLibrary.simpleMessage("Add Ingredients"),
    "addItem": MessageLookupByLibrary.simpleMessage("Add Item"),
    "addItems": MessageLookupByLibrary.simpleMessage("Add Items"),
    "addNewBanner": MessageLookupByLibrary.simpleMessage("Add New Banner"),
    "addNewItem": MessageLookupByLibrary.simpleMessage("Add New Item"),
    "addNewOffer": MessageLookupByLibrary.simpleMessage("Add New Offer"),
    "addOffersDescription": MessageLookupByLibrary.simpleMessage(
      "Add offers to your menu and promote them to your customers",
    ),
    "addRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Add a brief Description about your Restaurant",
    ),
    "addRestaurantDetails": MessageLookupByLibrary.simpleMessage(
      "Add your restaurant details so customers can find you.",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("Add to Cart"),
    "adjustCardCorners": MessageLookupByLibrary.simpleMessage(
      "Adjust the corner rounding of item cards",
    ),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allTime": MessageLookupByLibrary.simpleMessage("All Time"),
    "analyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Analytics Details",
    ),
    "analyticsOverview": MessageLookupByLibrary.simpleMessage(
      "Analytics Overview",
    ),
    "analyticsOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Live snapshot of menu visits, customer events, and catalog counts",
    ),
    "anonymousCustomer": MessageLookupByLibrary.simpleMessage("Customer"),
    "appCrashDescription": MessageLookupByLibrary.simpleMessage(
      "We are having trouble displaying this page. Our engineering team has been notified and is working on it.",
    ),
    "appCrashTitle": MessageLookupByLibrary.simpleMessage(
      "We\'re sorry, something went wrong",
    ),
    "appUnderMaintenance": MessageLookupByLibrary.simpleMessage(
      "App Under Maintenance",
    ),
    "appUnderMaintenanceDescription": MessageLookupByLibrary.simpleMessage(
      "We are currently upgrading the app to bring you a faster and smoother experience. Thanks for your patience—we will be back up and running very soon!",
    ),
    "applyDiscount": MessageLookupByLibrary.simpleMessage("Apply Discount"),
    "atLeastEightCharacters": MessageLookupByLibrary.simpleMessage(
      "8 Characters at least",
    ),
    "atLeastOneLowercase": MessageLookupByLibrary.simpleMessage(
      "At least one lowercase letter (a-z)",
    ),
    "atLeastOneNumber": MessageLookupByLibrary.simpleMessage(
      "One Number at least",
    ),
    "atLeastOneSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "One Special Char at least",
    ),
    "atLeastOneUppercase": MessageLookupByLibrary.simpleMessage(
      "At least one uppercase letter (A-Z)",
    ),
    "authenticationError": MessageLookupByLibrary.simpleMessage(
      "Authentication Error",
    ),
    "availability": MessageLookupByLibrary.simpleMessage("Availability"),
    "availablePlans": MessageLookupByLibrary.simpleMessage("Available Plans"),
    "backgroundColor": MessageLookupByLibrary.simpleMessage("Background Color"),
    "backgroundColorPreview": MessageLookupByLibrary.simpleMessage(
      "Background Color Preview",
    ),
    "backgroundColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "See how your chosen color looks as a page background",
    ),
    "backgroundProcessTimeout": MessageLookupByLibrary.simpleMessage(
      "The background process took too long. Please try again.",
    ),
    "bannerAdded": MessageLookupByLibrary.simpleMessage("Banner Added"),
    "bannerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Your banner has been added successfully.",
    ),
    "bannerClicks": MessageLookupByLibrary.simpleMessage("Banner Clicks"),
    "bannerDeleted": MessageLookupByLibrary.simpleMessage("Banner Deleted"),
    "bannerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Your banner has been deleted successfully.",
    ),
    "bannerExpirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Expiration Date (Optional)",
    ),
    "bannerInteractions": m1,
    "bannerPerformance": MessageLookupByLibrary.simpleMessage(
      "Banner Performance",
    ),
    "bannerToggled": MessageLookupByLibrary.simpleMessage("Banner Toggled"),
    "bannerToggledDescription": MessageLookupByLibrary.simpleMessage(
      "Your banner status has been updated successfully.",
    ),
    "bannerUpdated": MessageLookupByLibrary.simpleMessage("Banner Updated"),
    "bannerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Your banner has been updated successfully.",
    ),
    "basedOnReviews": m2,
    "bestValue": MessageLookupByLibrary.simpleMessage("Best Value"),
    "billingError": MessageLookupByLibrary.simpleMessage("Billing Error"),
    "billingUnavailable": MessageLookupByLibrary.simpleMessage(
      "Google Play Billing is unavailable on this device right now.",
    ),
    "brandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Brand Primary Color",
    ),
    "buildYourMenu": MessageLookupByLibrary.simpleMessage("Build Your Menu"),
    "buildYourMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Transform your menu into a stunning digital experience",
    ),
    "business": MessageLookupByLibrary.simpleMessage("Business"),
    "businessDetails": MessageLookupByLibrary.simpleMessage("Business Details"),
    "businessDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Update your restaurant information",
    ),
    "businessEmail": MessageLookupByLibrary.simpleMessage("Business Email"),
    "businessInfo": MessageLookupByLibrary.simpleMessage("Business Info"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cardElevation": MessageLookupByLibrary.simpleMessage("Card Elevation"),
    "cardRadius": MessageLookupByLibrary.simpleMessage("Card Radius"),
    "cardRadiusPreview": MessageLookupByLibrary.simpleMessage(
      "Card Radius Preview",
    ),
    "cardRadiusPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "See how your item cards look with the selected settings",
    ),
    "cardsRadius": MessageLookupByLibrary.simpleMessage("Cards Radius"),
    "cartShortLabel": m3,
    "catalogOverview": MessageLookupByLibrary.simpleMessage(
      "Restaurant & Catalog",
    ),
    "catalogOverviewDescription": MessageLookupByLibrary.simpleMessage(
      "Live counts across categories, dishes, offers, and banners",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("Categories"),
    "categoryAdded": MessageLookupByLibrary.simpleMessage("Category Added"),
    "categoryAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Category Added to your menu",
    ),
    "categoryDeleted": MessageLookupByLibrary.simpleMessage("Category Deleted"),
    "categoryDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Category Deleted from your menu",
    ),
    "categoryDetails": MessageLookupByLibrary.simpleMessage("Category Details"),
    "categoryDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Keep names short and descriptive, e.g. Pizza, Salads",
    ),
    "categoryFailed": MessageLookupByLibrary.simpleMessage("Category Failed"),
    "categoryHiddenStatusDescription": MessageLookupByLibrary.simpleMessage(
      "Category is now hidden from your menu",
    ),
    "categoryImage": MessageLookupByLibrary.simpleMessage("Category Image"),
    "categoryImageDescription": MessageLookupByLibrary.simpleMessage(
      "A high-quality photo helps customers recognise this category",
    ),
    "categoryInfo": MessageLookupByLibrary.simpleMessage(
      "Categories help customers navigate your menu. We recommend keeping category names short and using high-quality photos.",
    ),
    "categoryItems": MessageLookupByLibrary.simpleMessage("Category Items"),
    "categoryLiveStatusDescription": MessageLookupByLibrary.simpleMessage(
      "Category is now live on your menu",
    ),
    "categoryName": MessageLookupByLibrary.simpleMessage("Category Name"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Pizza, Pasta, etc.",
    ),
    "categoryToggled": MessageLookupByLibrary.simpleMessage("Category Toggled"),
    "categoryUpdated": MessageLookupByLibrary.simpleMessage("Category Updated"),
    "categoryUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Category Updated in your menu",
    ),
    "categoryVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Control whether this category is visible to customers",
    ),
    "change": MessageLookupByLibrary.simpleMessage("Change"),
    "changePassword": MessageLookupByLibrary.simpleMessage("Change Password"),
    "changePasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Enter your new password with the following measures for security",
    ),
    "changePasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Verify your email with a code to set a new password",
    ),
    "checkInternetConnection": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection.",
    ),
    "chooseBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Choose the background color for your website pages",
    ),
    "choosePlanDescription": MessageLookupByLibrary.simpleMessage(
      "Unlock all RestoQR Pro tools for your restaurant",
    ),
    "choosePrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Choose the primary color for your brand",
    ),
    "chooseTypography": MessageLookupByLibrary.simpleMessage(
      "Choose the typography that matches your restaurant style",
    ),
    "clicks": m4,
    "closeTime": MessageLookupByLibrary.simpleMessage("Close Time"),
    "closeTimeRequired": MessageLookupByLibrary.simpleMessage(
      "Close time is required",
    ),
    "closeTimeSameAsOpen": MessageLookupByLibrary.simpleMessage(
      "Close time must differ from open time",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Completed"),
    "components": MessageLookupByLibrary.simpleMessage("Components"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("Confirm Password"),
    "connectionError": MessageLookupByLibrary.simpleMessage("Connection Error"),
    "controlShadowDepth": MessageLookupByLibrary.simpleMessage(
      "Control the shadow depth beneath the card",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(
      " Create an account",
    ),
    "createLoginCredentials": MessageLookupByLibrary.simpleMessage(
      "Create your login credentials to manage your restaurant menu.",
    ),
    "currentLocation": MessageLookupByLibrary.simpleMessage("Current Location"),
    "currentPlan": MessageLookupByLibrary.simpleMessage("Current Plan"),
    "currentPlanBadge": MessageLookupByLibrary.simpleMessage("Current"),
    "currentPrice": m5,
    "currentSelection": MessageLookupByLibrary.simpleMessage(
      "Current Selection",
    ),
    "customPeriod": MessageLookupByLibrary.simpleMessage("Custom"),
    "customerReviews": MessageLookupByLibrary.simpleMessage("Customer Reviews"),
    "customizeBrandPrimaryColor": MessageLookupByLibrary.simpleMessage(
      "Customize the primary color of your brand",
    ),
    "customizeCardRadius": MessageLookupByLibrary.simpleMessage(
      "Customize the radius of your item cards",
    ),
    "customizeWebsiteBackground": MessageLookupByLibrary.simpleMessage(
      "Customize the background color of your website",
    ),
    "customizeWebsiteFont": MessageLookupByLibrary.simpleMessage(
      "Customize the font style in your website",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
    "darkModeDescription": MessageLookupByLibrary.simpleMessage(
      "Enable dark theme for better visuals",
    ),
    "dataDrivenDecisions": MessageLookupByLibrary.simpleMessage(
      "Data Driven Decisions",
    ),
    "dataDrivenDecisionsDescription": MessageLookupByLibrary.simpleMessage(
      "Understand what your Customers are craving. Track menu views and popular items to maxmize your revenue",
    ),
    "dataError": MessageLookupByLibrary.simpleMessage("Data Error"),
    "daysAgo": m6,
    "defaultLanguage": MessageLookupByLibrary.simpleMessage("Default"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteBanner": MessageLookupByLibrary.simpleMessage("Delete Banner"),
    "deleteBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this banner?",
    ),
    "deleteExpiredBannerConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to permanently delete this expired banner?",
    ),
    "deleteItem": MessageLookupByLibrary.simpleMessage("Delete Item"),
    "deleteItemConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this item? \nThis action cannot be undone.",
    ),
    "deleteOffer": MessageLookupByLibrary.simpleMessage("Delete Offer"),
    "deleteOfferConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this offer? \nThis action cannot be undone.",
    ),
    "deleteOfferConfirmationTitle": MessageLookupByLibrary.simpleMessage(
      "Delete Offer",
    ),
    "description": MessageLookupByLibrary.simpleMessage("Description"),
    "descriptionHint": MessageLookupByLibrary.simpleMessage(
      "Describe the ingredients, allergens, or preparation...",
    ),
    "descriptionOptional": MessageLookupByLibrary.simpleMessage(
      "Description (Optional)",
    ),
    "differentPrice": MessageLookupByLibrary.simpleMessage(
      "Please enter a different price",
    ),
    "discountLessThanOriginal": MessageLookupByLibrary.simpleMessage(
      "Discounted price must be less than original price",
    ),
    "discountPercentage": m7,
    "discountedPrice": MessageLookupByLibrary.simpleMessage("Discounted Price"),
    "discountedPriceHint": MessageLookupByLibrary.simpleMessage(
      "Enter new price (e.g. 19.99)",
    ),
    "displaySetting": MessageLookupByLibrary.simpleMessage("Display Setting"),
    "dynamicContentDescription": MessageLookupByLibrary.simpleMessage(
      "Engage your customers with dynamic content",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "editBanner": MessageLookupByLibrary.simpleMessage("Edit Banner"),
    "editCategory": MessageLookupByLibrary.simpleMessage("Edit Category"),
    "editItem": MessageLookupByLibrary.simpleMessage("Edit Item"),
    "editItemDetails": MessageLookupByLibrary.simpleMessage(
      "Edit Item Details",
    ),
    "editOffer": MessageLookupByLibrary.simpleMessage("Edit Offer"),
    "editOfferTitle": MessageLookupByLibrary.simpleMessage("Edit Offer"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "An account with this email already exists.",
    ),
    "emailNotConfirmed": MessageLookupByLibrary.simpleMessage(
      "Please verify your email address before logging in.",
    ),
    "emailNotFound": MessageLookupByLibrary.simpleMessage("Email Not Found"),
    "emailNotFoundDescription": MessageLookupByLibrary.simpleMessage(
      "We didn\'t find you email",
    ),
    "emailRequired": MessageLookupByLibrary.simpleMessage("Email Required"),
    "enableShadow": MessageLookupByLibrary.simpleMessage("Enable Shadow"),
    "endDate": MessageLookupByLibrary.simpleMessage("End Date"),
    "ended": m8,
    "enterCategoryName": MessageLookupByLibrary.simpleMessage(
      "Please enter a category name",
    ),
    "enterCountryNameOrCode": MessageLookupByLibrary.simpleMessage(
      "Enter Country Name Or Code",
    ),
    "enterDescription": MessageLookupByLibrary.simpleMessage(
      "Please enter the description",
    ),
    "enterDiscountedPrice": MessageLookupByLibrary.simpleMessage(
      "Please enter a discounted price",
    ),
    "enterItemName": MessageLookupByLibrary.simpleMessage(
      "Please enter the item name",
    ),
    "enterOfferName": MessageLookupByLibrary.simpleMessage(
      "Please enter the offer name",
    ),
    "enterPrice": MessageLookupByLibrary.simpleMessage(
      "Please enter the price",
    ),
    "enterRestaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Enter your Restaurant Address",
    ),
    "enterRestaurantName": MessageLookupByLibrary.simpleMessage(
      "Enter your Restaurant Name",
    ),
    "enterVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Enter Verification Code",
    ),
    "enterYourEmail": MessageLookupByLibrary.simpleMessage("Enter your Email"),
    "enterYourFullName": MessageLookupByLibrary.simpleMessage(
      "Enter your full name",
    ),
    "enterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Enter your Password",
    ),
    "enterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Enter your Phone Number",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorLoadingBanners": MessageLookupByLibrary.simpleMessage(
      "Error loading banners",
    ),
    "errorLoadingTopItems": MessageLookupByLibrary.simpleMessage(
      "Failed to load top items",
    ),
    "eventsBreakdown": MessageLookupByLibrary.simpleMessage("Events Breakdown"),
    "eventsBreakdownDescription": MessageLookupByLibrary.simpleMessage(
      "Customer interactions recorded during the selected period",
    ),
    "expirationDateOptional": MessageLookupByLibrary.simpleMessage(
      "Expiration Date & Time (Optional)",
    ),
    "expired": MessageLookupByLibrary.simpleMessage("Expired"),
    "expires": m9,
    "failedToLoadAnalytics": MessageLookupByLibrary.simpleMessage(
      "Failed to load analytics",
    ),
    "failedToLoadBanners": MessageLookupByLibrary.simpleMessage(
      "Failed to load banners",
    ),
    "failedToLoadCategories": MessageLookupByLibrary.simpleMessage(
      "Failed to load categories",
    ),
    "failedToLoadCustomizations": MessageLookupByLibrary.simpleMessage(
      "Failed to Load Customizations",
    ),
    "failedToLoadItems": m10,
    "failedToLoadReviews": MessageLookupByLibrary.simpleMessage(
      "Failed to load reviews",
    ),
    "failedToOpenInBrowser": MessageLookupByLibrary.simpleMessage(
      "Failed to open in browser",
    ),
    "favoritesCount": MessageLookupByLibrary.simpleMessage("Favorites"),
    "favoritesShortLabel": m11,
    "featureAnalyticsDetails": MessageLookupByLibrary.simpleMessage(
      "Full Analytics & Filters",
    ),
    "featureBundleOffers": MessageLookupByLibrary.simpleMessage(
      "Bundle Offers",
    ),
    "featureCustomerReviews": MessageLookupByLibrary.simpleMessage(
      "Customer Reviews",
    ),
    "featureItemDiscounts": MessageLookupByLibrary.simpleMessage(
      "Item Discounts",
    ),
    "featureLockedError": MessageLookupByLibrary.simpleMessage(
      "This feature requires an active RestoQR Pro subscription.",
    ),
    "featureLockedExpired": m12,
    "featureLockedExpiredWithDate": m13,
    "featureLockedLimitExpired": m14,
    "featureLockedLimitReached": m15,
    "featureLockedNotSubscribed": m16,
    "featureLockedOnHold": m17,
    "featureLockedTitle": m18,
    "featureMenuCategories": MessageLookupByLibrary.simpleMessage(
      "Menu Categories",
    ),
    "featureMenuItems": MessageLookupByLibrary.simpleMessage("Menu Items"),
    "featurePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Promotional Banners",
    ),
    "featureQrPrintPdf": MessageLookupByLibrary.simpleMessage(
      "QR Print & PDF Export",
    ),
    "featureWebsiteTheme": MessageLookupByLibrary.simpleMessage(
      "Website Theme Customization",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage(
      "The requested file could not be found.",
    ),
    "fileTooLarge": MessageLookupByLibrary.simpleMessage(
      "The file is too large. Please upload a smaller file.",
    ),
    "fileUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Failed to upload the file. Please check your connection.",
    ),
    "fillItemDetails": MessageLookupByLibrary.simpleMessage(
      "Fill in the name, price and a short description",
    ),
    "fontClean": MessageLookupByLibrary.simpleMessage("Clean"),
    "fontElegant": MessageLookupByLibrary.simpleMessage("Elegant"),
    "fontModern": MessageLookupByLibrary.simpleMessage("Modern"),
    "fontStyle": MessageLookupByLibrary.simpleMessage("Font Style"),
    "fontStylePreview": MessageLookupByLibrary.simpleMessage(
      "Font Style Preview",
    ),
    "fontStylePreviewDescription": MessageLookupByLibrary.simpleMessage(
      "See how the selected font looks on your menu",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgotPasswordDescription": MessageLookupByLibrary.simpleMessage(
      "Enter your email and we\'ll send you an OTP Code to reset your password.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Forgot Password",
    ),
    "freePromoBannerMessage": m19,
    "freeTrialAvailable": MessageLookupByLibrary.simpleMessage(
      "Includes free trial",
    ),
    "generateQrCodes": MessageLookupByLibrary.simpleMessage(
      "Generate QR Codes",
    ),
    "generateQrCodesDescription": MessageLookupByLibrary.simpleMessage(
      "Create unique QR codes for your menus that customers can scan to access instantly",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("Get Started"),
    "goToDashboard": MessageLookupByLibrary.simpleMessage("Go to Dashboard"),
    "goToLogin": MessageLookupByLibrary.simpleMessage("Login"),
    "grilledSalmon": MessageLookupByLibrary.simpleMessage(
      "Grilled Salmon — \$18.99",
    ),
    "hidden": MessageLookupByLibrary.simpleMessage("Hidden"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "hoursAgo": m20,
    "imageCompressionFailed": MessageLookupByLibrary.simpleMessage(
      "Failed to process the selected image. Please try another photo.",
    ),
    "imageMustBeLessThanFiveMb": MessageLookupByLibrary.simpleMessage(
      "Image must be less than 5 MB",
    ),
    "imagesRequired": MessageLookupByLibrary.simpleMessage("Images Required"),
    "incorrectCredentials": MessageLookupByLibrary.simpleMessage(
      "Incorrect email or password. Please try again.",
    ),
    "ingredientCount": m21,
    "ingredientHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Chicken, Rice, Vegetables",
    ),
    "ingredientLabel": m22,
    "ingredientPerLine": MessageLookupByLibrary.simpleMessage(
      "One ingredient per line for clean menus.",
    ),
    "ingredientsCount": m23,
    "ingredientsDescription": MessageLookupByLibrary.simpleMessage(
      "List the main ingredients to help customers with dietary preferences or allergies",
    ),
    "ingredientsOptional": MessageLookupByLibrary.simpleMessage(
      "Ingredients (Optional)",
    ),
    "ingredientsTip": MessageLookupByLibrary.simpleMessage(
      "Tip: Leave a field empty to skip it.",
    ),
    "insufficientFunds": MessageLookupByLibrary.simpleMessage(
      "You do not have enough funds to complete this action.",
    ),
    "interactionsLabel": m24,
    "invalidEmail": MessageLookupByLibrary.simpleMessage("Invalid Email"),
    "invalidNumber": MessageLookupByLibrary.simpleMessage("Invalid Number"),
    "invalidOperationState": MessageLookupByLibrary.simpleMessage(
      "The operation cannot proceed due to an invalid state.",
    ),
    "itemAdded": MessageLookupByLibrary.simpleMessage("Item Added"),
    "itemAddedDescription": MessageLookupByLibrary.simpleMessage(
      "The item has been added successfully to your menu.",
    ),
    "itemCartLabel": MessageLookupByLibrary.simpleMessage("Item Cart Adds"),
    "itemDeleted": MessageLookupByLibrary.simpleMessage("Item Deleted"),
    "itemDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "The item has been deleted successfully from your menu.",
    ),
    "itemDetails": MessageLookupByLibrary.simpleMessage("Item Details"),
    "itemFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Dish Favorites",
    ),
    "itemImages": MessageLookupByLibrary.simpleMessage("Item Images"),
    "itemInstructions": MessageLookupByLibrary.simpleMessage(
      "Tap an item to view details or make changes",
    ),
    "itemName": MessageLookupByLibrary.simpleMessage("Item Name"),
    "itemNameHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Chicken Alfredo Pasta",
    ),
    "itemUpdated": MessageLookupByLibrary.simpleMessage("Item Updated"),
    "itemUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "The item has been updated successfully on your menu.",
    ),
    "itemViews": MessageLookupByLibrary.simpleMessage("Item Views"),
    "itemViewsCount": m25,
    "itemVisibilityDescription": MessageLookupByLibrary.simpleMessage(
      "Control whether this item is visible to customers",
    ),
    "itemVisibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Item Visible to Customers",
    ),
    "items": MessageLookupByLibrary.simpleMessage("Items"),
    "itemsCount": m26,
    "justNow": MessageLookupByLibrary.simpleMessage("Just now"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "last30Days": MessageLookupByLibrary.simpleMessage("30 Days"),
    "last7Days": MessageLookupByLibrary.simpleMessage("7 Days"),
    "later": MessageLookupByLibrary.simpleMessage("Later"),
    "leaderboard": MessageLookupByLibrary.simpleMessage("Leaderboard"),
    "leaderboardDescription": MessageLookupByLibrary.simpleMessage(
      "Items ranked by total views across your menu",
    ),
    "limitedTimeOffer": MessageLookupByLibrary.simpleMessage(
      "Limited Time Offer (Optional)",
    ),
    "live": MessageLookupByLibrary.simpleMessage("Live"),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "loginFailed": MessageLookupByLibrary.simpleMessage("Login Failed"),
    "logoRequired": MessageLookupByLibrary.simpleMessage("Logo Required"),
    "makeBannerLive": MessageLookupByLibrary.simpleMessage(
      "Make banner live now?",
    ),
    "manageInGooglePlay": MessageLookupByLibrary.simpleMessage(
      "Manage in Google Play",
    ),
    "manageItem": MessageLookupByLibrary.simpleMessage("Manage Item"),
    "manageMultipleBranches": MessageLookupByLibrary.simpleMessage(
      "Manage Multiple Branches",
    ),
    "manageMultipleBranchesDescription": MessageLookupByLibrary.simpleMessage(
      "Control menus, pricing, and QR codes for all your locations from one single dashboard.",
    ),
    "manageNotificationPreferences": MessageLookupByLibrary.simpleMessage(
      "Manage notification preferences",
    ),
    "manageOffer": MessageLookupByLibrary.simpleMessage("Manage Offer"),
    "managePromotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Manage promotional banners and advertisements",
    ),
    "mandatoryUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "A new version of RestoQR is available. Please update to continue using the app.",
    ),
    "marketingAndPromotions": MessageLookupByLibrary.simpleMessage(
      "Marketing & Promotions",
    ),
    "menuCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Manage your menu categories and their items",
    ),
    "menuInteractionsDescription": MessageLookupByLibrary.simpleMessage(
      "Stay informed about interactions with your menu",
    ),
    "menuUrlCopied": MessageLookupByLibrary.simpleMessage(
      "Menu URL copied to clipboard",
    ),
    "menuVisits": MessageLookupByLibrary.simpleMessage("Menu Visits"),
    "minutesAgo": m27,
    "missingRelatedData": MessageLookupByLibrary.simpleMessage(
      "Operation failed because it relies on missing data.",
    ),
    "moreComponentsInfo": MessageLookupByLibrary.simpleMessage(
      "More components will be added in future updates!",
    ),
    "myMenu": MessageLookupByLibrary.simpleMessage("My Menu"),
    "newMenuVisits": MessageLookupByLibrary.simpleMessage("New Menu Visits"),
    "newToRestoQr": MessageLookupByLibrary.simpleMessage("New to RestoQR?"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "noActiveBanners": MessageLookupByLibrary.simpleMessage(
      "No active banners",
    ),
    "noActiveBannersDescription": MessageLookupByLibrary.simpleMessage(
      "You currently have no active banners.",
    ),
    "noActiveBannersTitle": MessageLookupByLibrary.simpleMessage(
      "No Active Banners",
    ),
    "noAnalyticsActivity": MessageLookupByLibrary.simpleMessage(
      "No activity recorded for this period yet",
    ),
    "noBanners": MessageLookupByLibrary.simpleMessage("No Banners"),
    "noBannersDescription": MessageLookupByLibrary.simpleMessage(
      "You currently have no banners. Add some to promote your menu items!",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "No categories found",
    ),
    "noCategoriesYet": MessageLookupByLibrary.simpleMessage(
      "No categories yet",
    ),
    "noCompletedBanners": MessageLookupByLibrary.simpleMessage(
      "No Completed Banners",
    ),
    "noCompletedBannersDescription": MessageLookupByLibrary.simpleMessage(
      "Banners that have expired will appear here.",
    ),
    "noDiscount": MessageLookupByLibrary.simpleMessage("No Discount"),
    "noExpiration": MessageLookupByLibrary.simpleMessage("No expiration"),
    "noExpirationDate": MessageLookupByLibrary.simpleMessage(
      "No expiration date",
    ),
    "noItems": MessageLookupByLibrary.simpleMessage("No Items"),
    "noItemsAvailable": MessageLookupByLibrary.simpleMessage(
      "No items available to add to this offer.",
    ),
    "noItemsFound": MessageLookupByLibrary.simpleMessage("No items found"),
    "noItemsInCategory": MessageLookupByLibrary.simpleMessage(
      "No items found in this category",
    ),
    "noItemsToDisplay": MessageLookupByLibrary.simpleMessage(
      "There are no items to display.",
    ),
    "noOffersYet": MessageLookupByLibrary.simpleMessage("No offers yet"),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "No subscription plans are currently available.",
    ),
    "noRedirect": MessageLookupByLibrary.simpleMessage("No Redirect"),
    "noRedirectLink": MessageLookupByLibrary.simpleMessage("No Redirect Link"),
    "noReviewsForFilter": MessageLookupByLibrary.simpleMessage(
      "No reviews with this rating yet",
    ),
    "noReviewsYet": MessageLookupByLibrary.simpleMessage("No reviews yet"),
    "notNow": MessageLookupByLibrary.simpleMessage("Not Now"),
    "notificationSettings": MessageLookupByLibrary.simpleMessage(
      "Notification Settings",
    ),
    "notificationSettingsDescription": MessageLookupByLibrary.simpleMessage(
      "Changes made here only affect this device\'s notifications.",
    ),
    "offerActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Offer activated successfully",
    ),
    "offerAddedDescription": MessageLookupByLibrary.simpleMessage(
      "Offer added successfully",
    ),
    "offerCartLabel": MessageLookupByLibrary.simpleMessage("Offer Cart Adds"),
    "offerDeactivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Offer deactivated successfully",
    ),
    "offerDeletedDescription": MessageLookupByLibrary.simpleMessage(
      "Offer deleted successfully",
    ),
    "offerDetails": MessageLookupByLibrary.simpleMessage("Offer Details"),
    "offerDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "Add the details customers need to know about this offer",
    ),
    "offerInstructions": MessageLookupByLibrary.simpleMessage(
      "Tap an Offer to view details or make changes",
    ),
    "offerItems": MessageLookupByLibrary.simpleMessage("Offer Items"),
    "offerItemsDescription": MessageLookupByLibrary.simpleMessage(
      "List the items included in the offer",
    ),
    "offerName": MessageLookupByLibrary.simpleMessage("Offer Name"),
    "offerNameHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Big Meal Combo",
    ),
    "offerUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Offer updated successfully",
    ),
    "offerViewsLabel": MessageLookupByLibrary.simpleMessage("Offer Views"),
    "offers": MessageLookupByLibrary.simpleMessage("Offers"),
    "offlineProMutationBlocked": MessageLookupByLibrary.simpleMessage(
      "Please reconnect to the internet to verify your Pro subscription before making this change.",
    ),
    "open": MessageLookupByLibrary.simpleMessage("Open"),
    "openQrCodeInBrowserError": MessageLookupByLibrary.simpleMessage(
      "An error occurred while trying to open the QR code in the browser.",
    ),
    "openTime": MessageLookupByLibrary.simpleMessage("Open Time"),
    "openTimeRequired": MessageLookupByLibrary.simpleMessage(
      "Open time is required",
    ),
    "openingHours": MessageLookupByLibrary.simpleMessage("Opening Hours"),
    "operationTimeout": MessageLookupByLibrary.simpleMessage(
      "The operation timed out. Please try again.",
    ),
    "optionalUpdateDescription": MessageLookupByLibrary.simpleMessage(
      "A new version of RestoQR is available. Would you like to update?",
    ),
    "orderNow": MessageLookupByLibrary.simpleMessage("Order Now"),
    "otpRequired": MessageLookupByLibrary.simpleMessage("OTP Required"),
    "otpSendFailed": MessageLookupByLibrary.simpleMessage(
      "Failed to send verification code. Please try again.",
    ),
    "otpSent": MessageLookupByLibrary.simpleMessage("OTP Sent"),
    "otpSentToEmail": MessageLookupByLibrary.simpleMessage(
      "OTP has been sent to your email",
    ),
    "otpVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "Invalid or expired verification code. Please try again.",
    ),
    "outOfFive": m28,
    "ownedByOtherAccount": MessageLookupByLibrary.simpleMessage(
      "This Google Play subscription is already linked to another RestoQR account.",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordChangeFailed": MessageLookupByLibrary.simpleMessage(
      "Unable to update your password right now. Please try again.",
    ),
    "passwordChanged": MessageLookupByLibrary.simpleMessage("Password Changed"),
    "passwordChangedDescription": MessageLookupByLibrary.simpleMessage(
      "Congratulations, your account password is changed. now you can access your account with your new password",
    ),
    "passwordConfirmationRequired": MessageLookupByLibrary.simpleMessage(
      "Password Confirmation Required",
    ),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Password Required",
    ),
    "passwordRequirementsNotMet": MessageLookupByLibrary.simpleMessage(
      "Password must meet all requirements below",
    ),
    "passwordTooShort": MessageLookupByLibrary.simpleMessage(
      "Your password must be at least 6 characters long.",
    ),
    "passwordsNotIdentical": MessageLookupByLibrary.simpleMessage(
      "Passwords is not Identical",
    ),
    "paymentIssueBannerGrace": MessageLookupByLibrary.simpleMessage(
      "We couldn\'t process your renewal. Update your payment method in Google Play to keep your Pro features.",
    ),
    "paymentIssueBannerHold": MessageLookupByLibrary.simpleMessage(
      "Your subscription is on hold due to a payment issue. Update your payment method in Google Play to restore Pro access.",
    ),
    "paymentIssueBannerTitle": MessageLookupByLibrary.simpleMessage(
      "Action Needed: Payment Issue",
    ),
    "paymentPendingDescription": MessageLookupByLibrary.simpleMessage(
      "Your payment is being processed by Google Play. Access will unlock automatically once confirmed.",
    ),
    "paymentPendingTitle": MessageLookupByLibrary.simpleMessage(
      "Payment Pending",
    ),
    "permissionDenied": MessageLookupByLibrary.simpleMessage(
      "You do not have permission to perform this action.",
    ),
    "personalizeMenuDescription": MessageLookupByLibrary.simpleMessage(
      "Personalize how your digital menu looks to customers",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "phoneRequired": MessageLookupByLibrary.simpleMessage("Phone Required"),
    "pickAColor": MessageLookupByLibrary.simpleMessage("Pick a Color"),
    "planBadgeExpired": MessageLookupByLibrary.simpleMessage("Expired"),
    "planBadgeFree": MessageLookupByLibrary.simpleMessage("Free Plan"),
    "planBadgeFreeLaunch": MessageLookupByLibrary.simpleMessage(
      "Free Launch Access",
    ),
    "planBadgePaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Payment Issue",
    ),
    "planBadgePro": MessageLookupByLibrary.simpleMessage("Pro"),
    "planBadgeProTrial": MessageLookupByLibrary.simpleMessage("Pro Trial"),
    "planLimitReachedError": MessageLookupByLibrary.simpleMessage(
      "You have reached your current plan\'s limit. Upgrade to Pro to add more.",
    ),
    "platformUpdatesDescription": MessageLookupByLibrary.simpleMessage(
      "Platform updates and performance improvements",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Please enter your name",
    ),
    "preferedLanguage": MessageLookupByLibrary.simpleMessage(
      "Preferred Language",
    ),
    "preferedLanguageDescription": MessageLookupByLibrary.simpleMessage(
      "Choose the preferred language for your app experience",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Preview"),
    "previewBackgroundColor": MessageLookupByLibrary.simpleMessage(
      "Preview of background color",
    ),
    "price": MessageLookupByLibrary.simpleMessage("Price"),
    "priceHint": MessageLookupByLibrary.simpleMessage("e.g. 12.99"),
    "priceTag": MessageLookupByLibrary.simpleMessage("Price tag"),
    "primaryColorPreview": MessageLookupByLibrary.simpleMessage(
      "Primary Color Preview",
    ),
    "primaryColorPreviewDescription": MessageLookupByLibrary.simpleMessage(
      "See how your brand color looks on key elements",
    ),
    "print": MessageLookupByLibrary.simpleMessage("Print"),
    "printFailed": MessageLookupByLibrary.simpleMessage("Print Failed"),
    "procedureError": MessageLookupByLibrary.simpleMessage("Procedure Error"),
    "procedureExecutionFailed": MessageLookupByLibrary.simpleMessage(
      "We encountered a problem while executing the requested procedure.",
    ),
    "procedurePermissionDenied": MessageLookupByLibrary.simpleMessage(
      "You lack the necessary permissions to run this procedure.",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileDetails": MessageLookupByLibrary.simpleMessage("Profile Details"),
    "profileDetailsDescription": MessageLookupByLibrary.simpleMessage(
      "View and edit your profile information",
    ),
    "profileSettings": MessageLookupByLibrary.simpleMessage("Profile Settings"),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Profile Updated"),
    "profileUpdatedDescription": MessageLookupByLibrary.simpleMessage(
      "Your profile information has been updated successfully.",
    ),
    "promoClicks": MessageLookupByLibrary.simpleMessage("Promo Clicks"),
    "promotionalBanners": MessageLookupByLibrary.simpleMessage(
      "Promotional Banners",
    ),
    "purchaseCanceled": MessageLookupByLibrary.simpleMessage(
      "Purchase was canceled.",
    ),
    "purchaseVerificationFailed": MessageLookupByLibrary.simpleMessage(
      "We couldn\'t verify your purchase right now. Please try again in a moment.",
    ),
    "qrCode": MessageLookupByLibrary.simpleMessage("QR Code"),
    "qrCodeActionsDescription": MessageLookupByLibrary.simpleMessage(
      "Share or save your QR code to promote your menu",
    ),
    "qrCodeInfo": MessageLookupByLibrary.simpleMessage(
      "Scanning this leads customers directly to your restaurant\'s digital menu",
    ),
    "qrPrintErrorDescription": MessageLookupByLibrary.simpleMessage(
      "An error occurred while trying to print the QR code. Please try again.",
    ),
    "qrSaveErrorDescription": MessageLookupByLibrary.simpleMessage(
      "An error occurred while trying to save the QR code to your gallery. Please try again.",
    ),
    "qrScanNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Receive notifications when someone scans your QR code",
    ),
    "qrShareErrorDescription": MessageLookupByLibrary.simpleMessage(
      "An error occurred while trying to share the QR code URL. Please try again.",
    ),
    "quickBrownFox": MessageLookupByLibrary.simpleMessage(
      "The quick brown fox",
    ),
    "ratingsAndReviews": MessageLookupByLibrary.simpleMessage(
      "Ratings & Reviews",
    ),
    "ratingsAndReviewsDescription": MessageLookupByLibrary.simpleMessage(
      "Latest ratings and feedback from your customers",
    ),
    "recordAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "This record already exists. Please use a different one.",
    ),
    "redirectToItemOptional": MessageLookupByLibrary.simpleMessage(
      "Redirect To Item (Optional)",
    ),
    "reenterTheSamePassword": MessageLookupByLibrary.simpleMessage(
      "Re enter the same Password",
    ),
    "registerRestaurant": MessageLookupByLibrary.simpleMessage(
      "Register Restaurant",
    ),
    "registerRestaurantDescription": MessageLookupByLibrary.simpleMessage(
      "Join thousands of venues. Set up your profile, upload your logo, and get ready to serve digitally.",
    ),
    "removeDiscount": MessageLookupByLibrary.simpleMessage("Remove Discount"),
    "removeDiscountConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to remove the discount from this item?",
    ),
    "removeDiscountTitle": MessageLookupByLibrary.simpleMessage(
      "Remove Discount",
    ),
    "renewPlan": MessageLookupByLibrary.simpleMessage("Renew Plan"),
    "republishBanner": MessageLookupByLibrary.simpleMessage("Republish Banner"),
    "requestProcessingFailed": MessageLookupByLibrary.simpleMessage(
      "Something went wrong while processing your request.",
    ),
    "requestTimedOut": MessageLookupByLibrary.simpleMessage(
      "Request Timed Out",
    ),
    "requestTooSlow": MessageLookupByLibrary.simpleMessage(
      "The operation took too long to complete. Please check your connection speed or try again later.",
    ),
    "resendCode": MessageLookupByLibrary.simpleMessage("Resend Code"),
    "resendCodeIn": MessageLookupByLibrary.simpleMessage("Resend code in:"),
    "restQrTagline": MessageLookupByLibrary.simpleMessage(
      "Your Restaurant, one scan away.",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage("Restart App"),
    "restaurantAddress": MessageLookupByLibrary.simpleMessage(
      "Restaurant Address",
    ),
    "restaurantAddressRequired": MessageLookupByLibrary.simpleMessage(
      "Restaurant Address Required",
    ),
    "restaurantFavoritesLabel": MessageLookupByLibrary.simpleMessage(
      "Restaurant Favorites",
    ),
    "restaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Restaurant Location",
    ),
    "restaurantLocationRequired": MessageLookupByLibrary.simpleMessage(
      "Restaurant Location Required",
    ),
    "restaurantName": MessageLookupByLibrary.simpleMessage("Restaurant Name"),
    "restaurantNameHint": MessageLookupByLibrary.simpleMessage(
      "Enter your restaurant name",
    ),
    "restaurantNameRequired": MessageLookupByLibrary.simpleMessage(
      "Restaurant Name Required",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Restore Purchases",
    ),
    "restorePurchasesEmpty": MessageLookupByLibrary.simpleMessage(
      "No active subscriptions found on this Google Play account",
    ),
    "restorePurchasesSuccess": MessageLookupByLibrary.simpleMessage(
      "Purchases restored",
    ),
    "salmonDescription": MessageLookupByLibrary.simpleMessage(
      "Fresh Atlantic salmon fillet with lemon butter sauce.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveCategory": MessageLookupByLibrary.simpleMessage("Save Category"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "saveDataFailed": MessageLookupByLibrary.simpleMessage(
      "We encountered a problem saving your data.",
    ),
    "saveFailed": MessageLookupByLibrary.simpleMessage("Save Failed"),
    "saveItem": MessageLookupByLibrary.simpleMessage("Save Item"),
    "saveOffer": MessageLookupByLibrary.simpleMessage("Save Offer"),
    "saveToGallery": MessageLookupByLibrary.simpleMessage("Save to Gallery"),
    "savedToGalleryDescription": MessageLookupByLibrary.simpleMessage(
      "Your QR code image has been saved to your device\'s gallery.",
    ),
    "searchCountry": MessageLookupByLibrary.simpleMessage("Search Country"),
    "secureAccountAccess": MessageLookupByLibrary.simpleMessage(
      "Secure account access",
    ),
    "securityPlatformUpdates": MessageLookupByLibrary.simpleMessage(
      "Security and platform updates",
    ),
    "select": MessageLookupByLibrary.simpleMessage("Select"),
    "selectCloseTime": MessageLookupByLibrary.simpleMessage(
      "Select close time",
    ),
    "selectDateRange": MessageLookupByLibrary.simpleMessage(
      "Select Date Range",
    ),
    "selectDateTime": MessageLookupByLibrary.simpleMessage(
      "Select date and time",
    ),
    "selectFont": MessageLookupByLibrary.simpleMessage("Select Font"),
    "selectMenuItem": MessageLookupByLibrary.simpleMessage(
      "Select a menu item",
    ),
    "selectOfferItems": MessageLookupByLibrary.simpleMessage(
      "Select the Items of this offer",
    ),
    "selectOpenTime": MessageLookupByLibrary.simpleMessage("Select open time"),
    "selectRestaurantLocation": MessageLookupByLibrary.simpleMessage(
      "Tap to select your Restaurant Location",
    ),
    "selectYourRestaurant": MessageLookupByLibrary.simpleMessage(
      "Select your restaurant",
    ),
    "serverFunctionNotFound": MessageLookupByLibrary.simpleMessage(
      "The requested server function could not be found.",
    ),
    "serverTimeout": MessageLookupByLibrary.simpleMessage(
      "The server took too long to respond. Please try again.",
    ),
    "serverTrouble": MessageLookupByLibrary.simpleMessage(
      "Our servers are having trouble right now. We are working on it.",
    ),
    "serverUnreachable": MessageLookupByLibrary.simpleMessage(
      "We cannot reach the server. Please check your internet connection and try again.",
    ),
    "serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "The service you are looking for is currently unavailable.",
    ),
    "setDateTimeForOffer": MessageLookupByLibrary.simpleMessage(
      "Set a start and end date for this offer",
    ),
    "share": MessageLookupByLibrary.simpleMessage("Share"),
    "shareFailed": MessageLookupByLibrary.simpleMessage("Share Failed"),
    "shareQrCodeImage": MessageLookupByLibrary.simpleMessage(
      "Share QR Code Image",
    ),
    "shareUrl": MessageLookupByLibrary.simpleMessage("Share URL"),
    "showAll": MessageLookupByLibrary.simpleMessage("Show All"),
    "signInFailed": MessageLookupByLibrary.simpleMessage(
      "We could not sign you in. Please try again later.",
    ),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "Sign in to continue managing your restaurant.",
    ),
    "signOut": MessageLookupByLibrary.simpleMessage("Sign Out"),
    "signOutConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to sign out?",
    ),
    "signUpFailed": MessageLookupByLibrary.simpleMessage(
      "Unable to create your account right now. Please try again.",
    ),
    "signoutDescription": MessageLookupByLibrary.simpleMessage(
      "You will need to log in again to access your dashboard.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("Start Date"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("Subscribe"),
    "subscriptionActivatedDescription": MessageLookupByLibrary.simpleMessage(
      "Your RestoQR Pro features are now unlocked!",
    ),
    "subscriptionActivatedTitle": MessageLookupByLibrary.simpleMessage(
      "Subscription Activated",
    ),
    "subscriptionExpiredOn": m29,
    "subscriptionExpiresOn": m30,
    "subscriptionFreePromoActive": MessageLookupByLibrary.simpleMessage(
      "Free Pro access active",
    ),
    "subscriptionFreePromoUntil": m31,
    "subscriptionPaymentOnHoldShort": MessageLookupByLibrary.simpleMessage(
      "Payment issue — update required",
    ),
    "subscriptionRenewsOn": m32,
    "subscriptionTrialEndsOn": m33,
    "subscriptionUpgradeToPro": MessageLookupByLibrary.simpleMessage(
      "Upgrade to Pro",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Subscriptions"),
    "success": MessageLookupByLibrary.simpleMessage("Success"),
    "supportedImageFormats": MessageLookupByLibrary.simpleMessage(
      "Supported formats: JPG, PNG, JPEG",
    ),
    "switchPlan": MessageLookupByLibrary.simpleMessage("Switch Plan"),
    "systemAndGrowth": MessageLookupByLibrary.simpleMessage("System & Growth"),
    "systemError": MessageLookupByLibrary.simpleMessage("System Error"),
    "systemUpdates": MessageLookupByLibrary.simpleMessage("System Updates"),
    "thisMonth": MessageLookupByLibrary.simpleMessage("This month"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("This week"),
    "today": MessageLookupByLibrary.simpleMessage("Today"),
    "tokenAccountMismatch": MessageLookupByLibrary.simpleMessage(
      "This subscription belongs to a different account.",
    ),
    "topCategories": MessageLookupByLibrary.simpleMessage("Top Categories"),
    "topCategoriesDescription": MessageLookupByLibrary.simpleMessage(
      "Overview of your menu categories",
    ),
    "topItems": MessageLookupByLibrary.simpleMessage("Top Items"),
    "topItemsDescription": MessageLookupByLibrary.simpleMessage(
      "Most viewed items across your menu this week",
    ),
    "topPerformingItems": MessageLookupByLibrary.simpleMessage(
      "Top Performing Items",
    ),
    "topPerformingOffers": MessageLookupByLibrary.simpleMessage(
      "Top Performing Offers",
    ),
    "totalClicks": m34,
    "totalEvents": MessageLookupByLibrary.simpleMessage("Total Events"),
    "totalMenuViews": MessageLookupByLibrary.simpleMessage("Total Menu Views"),
    "totalMenuVisits": MessageLookupByLibrary.simpleMessage(
      "Total Menu Visits",
    ),
    "unexpectedError": MessageLookupByLibrary.simpleMessage("Unexpected Error"),
    "unexpectedErrorDescription": MessageLookupByLibrary.simpleMessage(
      "An unexpected error occurred. Please try again later.",
    ),
    "uniqueSessions": MessageLookupByLibrary.simpleMessage("Unique Sessions"),
    "unsupportedFileFormat": MessageLookupByLibrary.simpleMessage(
      "This file format is not supported.",
    ),
    "updateAvailable": MessageLookupByLibrary.simpleMessage("Update Available"),
    "updateBanner": MessageLookupByLibrary.simpleMessage("Update Banner"),
    "updateDiscount": MessageLookupByLibrary.simpleMessage("Update Discount"),
    "updateLogo": MessageLookupByLibrary.simpleMessage("Update Logo"),
    "updateLogoDescription": MessageLookupByLibrary.simpleMessage(
      "Tap the pencil icon to update your logo",
    ),
    "updateNow": MessageLookupByLibrary.simpleMessage("Update Now"),
    "updatePaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Update Payment Method",
    ),
    "updating": MessageLookupByLibrary.simpleMessage("Updating..."),
    "uploadBannerImage": MessageLookupByLibrary.simpleMessage(
      "Upload Banner Image",
    ),
    "uploadCategoryImage": MessageLookupByLibrary.simpleMessage(
      "Upload Category Image",
    ),
    "uploadClearPhotos": MessageLookupByLibrary.simpleMessage(
      "Upload clear photos to attract customers to this item",
    ),
    "uploadError": MessageLookupByLibrary.simpleMessage("Upload Error"),
    "uploadFoodImages": MessageLookupByLibrary.simpleMessage(
      "Upload Food Images",
    ),
    "uploadOfferImage": MessageLookupByLibrary.simpleMessage(
      "Upload Offer Image",
    ),
    "uploadRestaurantLogo": MessageLookupByLibrary.simpleMessage(
      "Upload Restaurant Logo",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("User Name"),
    "username": MessageLookupByLibrary.simpleMessage("Username"),
    "usernameHint": MessageLookupByLibrary.simpleMessage("Enter your username"),
    "usernameRequired": MessageLookupByLibrary.simpleMessage(
      "Please enter your username",
    ),
    "verificationCodeIntro": MessageLookupByLibrary.simpleMessage(
      "We have sent a 4 Digits Code to:\n",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Verify"),
    "verifyEmail": MessageLookupByLibrary.simpleMessage("Verify Email"),
    "version": m35,
    "versionLoading": MessageLookupByLibrary.simpleMessage(
      "RestoQR Loading...",
    ),
    "viewPlans": MessageLookupByLibrary.simpleMessage("View Plans"),
    "viewsShortLabel": m36,
    "visibleOfTotal": m37,
    "visibleToCustomers": MessageLookupByLibrary.simpleMessage(
      "Visible to Customers",
    ),
    "visibleToCustomersDescription": MessageLookupByLibrary.simpleMessage(
      "Immediately publish to your digital menu",
    ),
    "website": MessageLookupByLibrary.simpleMessage("Website"),
    "websiteChangesSaved": MessageLookupByLibrary.simpleMessage(
      "Your changes have been saved and will reflect on your digital menu shortly.",
    ),
    "websiteCustomization": MessageLookupByLibrary.simpleMessage(
      "Website Customization",
    ),
    "websiteUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Website updated successfully!",
    ),
    "weekly": MessageLookupByLibrary.simpleMessage("This week"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Welcome back"),
    "welcomeBackHome": MessageLookupByLibrary.simpleMessage("Welcome Back"),
    "yesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
  };
}
