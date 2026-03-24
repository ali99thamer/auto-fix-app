import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to your account'**
  String get loginSubtitle;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailHint;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordHint;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}!'**
  String welcomeUser(Object name);

  /// No description provided for @addUserAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Add User'**
  String get addUserAppBarTitle;

  /// No description provided for @userCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User created successfully'**
  String get userCreatedSuccessfully;

  /// No description provided for @createNewUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New User'**
  String get createNewUserTitle;

  /// No description provided for @firstNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstNameLabel;

  /// No description provided for @firstNameHint.
  ///
  /// In en, this message translates to:
  /// **'Ali'**
  String get firstNameHint;

  /// No description provided for @lastNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastNameLabel;

  /// No description provided for @lastNameHint.
  ///
  /// In en, this message translates to:
  /// **'Mohammed'**
  String get lastNameHint;

  /// No description provided for @emailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddressLabel;

  /// No description provided for @emailAddressHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailAddressHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @fillAllFieldsError.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields'**
  String get fillAllFieldsError;

  /// No description provided for @createUserButton.
  ///
  /// In en, this message translates to:
  /// **'Create User'**
  String get createUserButton;

  /// No description provided for @loginPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get loginPageTitle;

  /// No description provided for @loginPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Book your next repair in seconds.'**
  String get loginPageSubtitle;

  /// No description provided for @emailRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get emailRequiredError;

  /// No description provided for @passwordRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get passwordRequiredError;

  /// No description provided for @forgotPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordButton;

  /// No description provided for @logInButton.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logInButton;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry! It happens. Please enter the email associated with your account.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLinkButton.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLinkButton;

  /// No description provided for @rememberPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Remember your password? '**
  String get rememberPasswordPrompt;

  /// No description provided for @logInLink.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logInLink;

  /// No description provided for @manageServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Services'**
  String get manageServicesTitle;

  /// No description provided for @deactivatedServicesMenu.
  ///
  /// In en, this message translates to:
  /// **'Deactivated Services'**
  String get deactivatedServicesMenu;

  /// No description provided for @searchServicesHint.
  ///
  /// In en, this message translates to:
  /// **'Search services...'**
  String get searchServicesHint;

  /// No description provided for @allCategory.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategory;

  /// No description provided for @offlineModeWarning.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode: Showing cached data'**
  String get offlineModeWarning;

  /// No description provided for @noServicesFound.
  ///
  /// In en, this message translates to:
  /// **'No services found'**
  String get noServicesFound;

  /// No description provided for @deleteServiceDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Service'**
  String get deleteServiceDialogTitle;

  /// No description provided for @deleteServiceDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this service?'**
  String get deleteServiceDialogContent;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @newServiceButton.
  ///
  /// In en, this message translates to:
  /// **'New Service'**
  String get newServiceButton;

  /// No description provided for @allItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'All Items'**
  String get allItemsTitle;

  /// No description provided for @operationSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Operation was successful'**
  String get operationSuccessful;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @noItemsInStock.
  ///
  /// In en, this message translates to:
  /// **'No items in stock at the moment'**
  String get noItemsInStock;

  /// No description provided for @confirmDeletionTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Deletion'**
  String get confirmDeletionTitle;

  /// No description provided for @confirmDeletionContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \'{itemName}\'?'**
  String confirmDeletionContent(Object itemName);

  /// No description provided for @connectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error'**
  String get connectionError;

  /// No description provided for @retryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Information updated successfully'**
  String get profileUpdateSuccess;

  /// No description provided for @noChangesFound.
  ///
  /// In en, this message translates to:
  /// **'No Changes Found'**
  String get noChangesFound;

  /// No description provided for @updateUserButton.
  ///
  /// In en, this message translates to:
  /// **'Update User'**
  String get updateUserButton;

  /// No description provided for @languageSwitchToEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageSwitchToEnglish;

  /// No description provided for @languageSwitchToArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageSwitchToArabic;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutButton;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon,'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening,'**
  String get goodEvening;

  /// No description provided for @goodNight.
  ///
  /// In en, this message translates to:
  /// **'Good Night,'**
  String get goodNight;

  /// No description provided for @welcomeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good Morning, {firstName} {lastName}'**
  String welcomeGreeting(Object firstName, Object lastName);

  /// No description provided for @dashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what\'s happening today.'**
  String get dashboardSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search bookings, users, or services'**
  String get searchHint;

  /// No description provided for @totalBookingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Bookings'**
  String get totalBookingsLabel;

  /// No description provided for @pendingRepairsLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending Repairs'**
  String get pendingRepairsLabel;

  /// No description provided for @quickActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActionsTitle;

  /// No description provided for @addServiceAction.
  ///
  /// In en, this message translates to:
  /// **'Add Service'**
  String get addServiceAction;

  /// No description provided for @findUserAction.
  ///
  /// In en, this message translates to:
  /// **'Find User'**
  String get findUserAction;

  /// No description provided for @inventoryAction.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventoryAction;

  /// No description provided for @calendarAction.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarAction;

  /// No description provided for @recentBookingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Car Service Bookings'**
  String get recentBookingsTitle;

  /// No description provided for @viewAllButton.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAllButton;

  /// No description provided for @noRecentBookingsMessage.
  ///
  /// In en, this message translates to:
  /// **'No recent bookings found.'**
  String get noRecentBookingsMessage;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get navServices;

  /// No description provided for @navBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get navBookings;

  /// No description provided for @navUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get navUsers;

  /// No description provided for @underDevelopmentMessage.
  ///
  /// In en, this message translates to:
  /// **'This feature is currently under development.'**
  String get underDevelopmentMessage;

  /// No description provided for @offlineFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your network and try again.'**
  String get offlineFailureMessage;

  /// No description provided for @emptyCacheFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'No local data found.'**
  String get emptyCacheFailureMessage;

  /// No description provided for @serverDownFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'The server is currently under maintenance. Please try again later.'**
  String get serverDownFailureMessage;

  /// No description provided for @unauthorizedFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please log in again to continue.'**
  String get unauthorizedFailureMessage;

  /// No description provided for @unexpectedErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Oops! An unexpected error occurred. Please try again.'**
  String get unexpectedErrorMessage;

  /// No description provided for @cacheFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'Error while accessing local storage.'**
  String get cacheFailureMessage;

  /// No description provided for @serverErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Server Error: {message}'**
  String serverErrorMessage(Object message);

  /// No description provided for @allBookingsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'All Bookings'**
  String get allBookingsPageTitle;

  /// No description provided for @allBookingsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, ID, or vehicle...'**
  String get allBookingsSearchHint;

  /// No description provided for @noBookingsMatchingFilters.
  ///
  /// In en, this message translates to:
  /// **'No bookings found matching your filters.'**
  String get noBookingsMatchingFilters;

  /// No description provided for @startLoadingBookings.
  ///
  /// In en, this message translates to:
  /// **'Start loading bookings...'**
  String get startLoadingBookings;

  /// No description provided for @noBookingsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No bookings available'**
  String get noBookingsAvailable;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get todayLabel;

  /// No description provided for @yesterdayLabel.
  ///
  /// In en, this message translates to:
  /// **'YESTERDAY'**
  String get yesterdayLabel;

  /// No description provided for @bookingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Bookings'**
  String bookingsCount(Object count);

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @engineerLabel.
  ///
  /// In en, this message translates to:
  /// **'Engineer'**
  String get engineerLabel;

  /// No description provided for @techniciansLabel.
  ///
  /// In en, this message translates to:
  /// **'Technicians'**
  String get techniciansLabel;

  /// No description provided for @notAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not Assigned'**
  String get notAssigned;

  /// No description provided for @noneLabel.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneLabel;

  /// No description provided for @unknownVehicle.
  ///
  /// In en, this message translates to:
  /// **'Unknown Vehicle'**
  String get unknownVehicle;

  /// No description provided for @unknownCustomer.
  ///
  /// In en, this message translates to:
  /// **'Unknown Customer'**
  String get unknownCustomer;

  /// No description provided for @statusAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get statusAll;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @manageUsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Users'**
  String get manageUsersTitle;

  /// No description provided for @userDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User deleted successfully'**
  String get userDeletedSuccess;

  /// No description provided for @userReactivatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User reactivated successfully'**
  String get userReactivatedSuccess;

  /// No description provided for @userUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'User information updated successfully'**
  String get userUpdatedSuccess;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// No description provided for @newUserButton.
  ///
  /// In en, this message translates to:
  /// **'New User'**
  String get newUserButton;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search bookings, users, or services'**
  String get searchPlaceholder;

  /// No description provided for @verifyOTPTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOTPTitle;

  /// No description provided for @enterCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Code'**
  String get enterCodeTitle;

  /// No description provided for @otpDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a 6-digit verification code to your registered email'**
  String get otpDescription;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in'**
  String get resendCodeIn;

  /// No description provided for @verifyIdentityButton.
  ///
  /// In en, this message translates to:
  /// **'Verify Identity'**
  String get verifyIdentityButton;

  /// No description provided for @resendOTPLink.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOTPLink;

  /// No description provided for @secureYourAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Secure Your Account'**
  String get secureYourAccountTitle;

  /// No description provided for @firstLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Since this is your first login, please update your password.'**
  String get firstLoginSubtitle;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordLabel;

  /// No description provided for @currentPasswordRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your current password'**
  String get currentPasswordRequiredError;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// No description provided for @passwordTooShortError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordTooShortError;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @updatePasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePasswordButton;

  /// No description provided for @cancelAndLogoutButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel and Log Out'**
  String get cancelAndLogoutButton;

  /// No description provided for @roleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get roleLabel;

  /// No description provided for @selectRoleHint.
  ///
  /// In en, this message translates to:
  /// **'Select role'**
  String get selectRoleHint;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @roleEngineer.
  ///
  /// In en, this message translates to:
  /// **'Engineer'**
  String get roleEngineer;

  /// No description provided for @roleTechnician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get roleTechnician;

  /// No description provided for @roleCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get roleCustomer;

  /// No description provided for @roleManager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get roleManager;

  /// No description provided for @roleAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get roleAll;

  /// No description provided for @addItemAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Item'**
  String get addItemAppBarTitle;

  /// No description provided for @itemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Name'**
  String get itemNameLabel;

  /// No description provided for @itemNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Engine Oil 5W-30'**
  String get itemNameHint;

  /// No description provided for @itemNameRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter item name'**
  String get itemNameRequiredError;

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price (IQD)'**
  String get priceLabel;

  /// No description provided for @priceRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter price'**
  String get priceRequiredError;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLabel;

  /// No description provided for @quantityRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter quantity'**
  String get quantityRequiredError;

  /// No description provided for @saveItemButton.
  ///
  /// In en, this message translates to:
  /// **'Save Item'**
  String get saveItemButton;

  /// No description provided for @assignItemToServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign Item to Service'**
  String get assignItemToServiceTitle;

  /// No description provided for @selectServiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Service'**
  String get selectServiceLabel;

  /// No description provided for @failedToLoadServices.
  ///
  /// In en, this message translates to:
  /// **'Failed to load services'**
  String get failedToLoadServices;

  /// No description provided for @defaultQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Quantity'**
  String get defaultQuantityLabel;

  /// No description provided for @confirmAssignmentButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Assignment'**
  String get confirmAssignmentButton;

  /// No description provided for @itemAssignedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Item assigned successfully'**
  String get itemAssignedSuccess;

  /// No description provided for @noNameProvided.
  ///
  /// In en, this message translates to:
  /// **'No Name'**
  String get noNameProvided;

  /// No description provided for @editItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Item Details'**
  String get editItemTitle;

  /// No description provided for @saveChangesButton.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChangesButton;

  /// No description provided for @editService.
  ///
  /// In en, this message translates to:
  /// **'Edit Service'**
  String get editService;

  /// No description provided for @createService.
  ///
  /// In en, this message translates to:
  /// **'Create Service'**
  String get createService;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @serviceImage.
  ///
  /// In en, this message translates to:
  /// **'Service Image'**
  String get serviceImage;

  /// No description provided for @serviceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Service Name'**
  String get serviceNameLabel;

  /// No description provided for @serviceNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Full Synthetic Oil Change'**
  String get serviceNameHint;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the service details...'**
  String get descriptionHint;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (min)'**
  String get durationLabel;

  /// No description provided for @deleteService.
  ///
  /// In en, this message translates to:
  /// **'Delete Service'**
  String get deleteService;

  /// No description provided for @saveService.
  ///
  /// In en, this message translates to:
  /// **'Save Service'**
  String get saveService;

  /// No description provided for @deleteConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This action cannot be undone.'**
  String get deleteConfirmationMessage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deactivatedServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivated Services'**
  String get deactivatedServicesTitle;

  /// No description provided for @noDeactivatedServicesFound.
  ///
  /// In en, this message translates to:
  /// **'No deactivated services found'**
  String get noDeactivatedServicesFound;

  /// No description provided for @searchDeactivatedServicesHint.
  ///
  /// In en, this message translates to:
  /// **'Search deactivated services...'**
  String get searchDeactivatedServicesHint;

  /// No description provided for @reactivateServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Reactivate Service'**
  String get reactivateServiceTitle;

  /// No description provided for @reactivateServiceConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reactivate \"{serviceName}\"?'**
  String reactivateServiceConfirmation(Object serviceName);

  /// No description provided for @reactivateButton.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get reactivateButton;

  /// No description provided for @editServiceDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Service'**
  String get editServiceDialogTitle;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @selectCategoryHint.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get selectCategoryHint;

  /// No description provided for @gallerySource.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallerySource;

  /// No description provided for @cameraSource.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraSource;

  /// No description provided for @uploadPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload Photo'**
  String get uploadPhotoLabel;

  /// No description provided for @imageSupportHint.
  ///
  /// In en, this message translates to:
  /// **'Supports: JPG, PNG • Max 5MB'**
  String get imageSupportHint;

  /// No description provided for @editButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editButton;

  /// No description provided for @upcomingServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Service'**
  String get upcomingServiceTitle;

  /// No description provided for @browseServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse Services'**
  String get browseServicesTitle;

  /// No description provided for @quickAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get quickAccessTitle;

  /// No description provided for @viewDetailsButton.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetailsButton;

  /// No description provided for @historyAction.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyAction;

  /// No description provided for @invoicesAction.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invoicesAction;

  /// No description provided for @chatAction.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatAction;

  /// No description provided for @manualsAction.
  ///
  /// In en, this message translates to:
  /// **'Manuals'**
  String get manualsAction;

  /// No description provided for @navVehicles.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get navVehicles;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @dateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get dateAndTime;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @oilAndFluids.
  ///
  /// In en, this message translates to:
  /// **'Oil & Fluids'**
  String get oilAndFluids;

  /// No description provided for @brakesAndSuspension.
  ///
  /// In en, this message translates to:
  /// **'Brakes & Suspension'**
  String get brakesAndSuspension;

  /// No description provided for @mechanical.
  ///
  /// In en, this message translates to:
  /// **'Mechanical'**
  String get mechanical;

  /// No description provided for @tiresAndWheels.
  ///
  /// In en, this message translates to:
  /// **'Tires & Wheels'**
  String get tiresAndWheels;

  /// No description provided for @checkingLevels.
  ///
  /// In en, this message translates to:
  /// **'Checking levels'**
  String get checkingLevels;

  /// No description provided for @safetyFirst.
  ///
  /// In en, this message translates to:
  /// **'Safety first'**
  String get safetyFirst;

  /// No description provided for @engineRepair.
  ///
  /// In en, this message translates to:
  /// **'Engine repair'**
  String get engineRepair;

  /// No description provided for @replacement.
  ///
  /// In en, this message translates to:
  /// **'Replacement'**
  String get replacement;

  /// No description provided for @bookingHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking History'**
  String get bookingHistoryTitle;

  /// No description provided for @serviceHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Service History'**
  String get serviceHistoryTitle;

  /// No description provided for @allVehicles.
  ///
  /// In en, this message translates to:
  /// **'All Vehicles'**
  String get allVehicles;

  /// No description provided for @noMoreHistoryToShow.
  ///
  /// In en, this message translates to:
  /// **'No more history to show'**
  String get noMoreHistoryToShow;

  /// No description provided for @dateNewest.
  ///
  /// In en, this message translates to:
  /// **'DATE: NEWEST'**
  String get dateNewest;

  /// No description provided for @serviceType.
  ///
  /// In en, this message translates to:
  /// **'SERVICE TYPE'**
  String get serviceType;

  /// No description provided for @costLabel.
  ///
  /// In en, this message translates to:
  /// **'COST'**
  String get costLabel;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
