// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Welcome Back';

  @override
  String get loginSubtitle => 'Please sign in to your account';

  @override
  String get emailHint => 'Email Address';

  @override
  String get passwordHint => 'Password';

  @override
  String get loginButton => 'Login';

  @override
  String welcomeUser(Object name) {
    return 'Hello, $name!';
  }

  @override
  String get addUserAppBarTitle => 'Add User';

  @override
  String get userCreatedSuccessfully => 'User created successfully';

  @override
  String get createNewUserTitle => 'Create New User';

  @override
  String get firstNameLabel => 'First Name';

  @override
  String get firstNameHint => 'Ali';

  @override
  String get lastNameLabel => 'Last Name';

  @override
  String get lastNameHint => 'Mohammed';

  @override
  String get emailAddressLabel => 'Email Address';

  @override
  String get emailAddressHint => 'name@example.com';

  @override
  String get passwordLabel => 'Password';

  @override
  String get fillAllFieldsError => 'Please fill all fields';

  @override
  String get createUserButton => 'Create User';

  @override
  String get loginPageTitle => 'Welcome Back!';

  @override
  String get loginPageSubtitle => 'Book your next repair in seconds.';

  @override
  String get emailRequiredError => 'Please enter your email';

  @override
  String get passwordRequiredError => 'Please enter your password';

  @override
  String get forgotPasswordButton => 'Forgot Password?';

  @override
  String get logInButton => 'Log In';

  @override
  String get forgotPasswordTitle => 'Forgot Password?';

  @override
  String get forgotPasswordSubtitle => 'Don\'t worry! It happens. Please enter the email associated with your account.';

  @override
  String get sendResetLinkButton => 'Send Reset Link';

  @override
  String get rememberPasswordPrompt => 'Remember your password? ';

  @override
  String get logInLink => 'Log In';

  @override
  String get manageServicesTitle => 'Manage Services';

  @override
  String get deactivatedServicesMenu => 'Deactivated Services';

  @override
  String get searchServicesHint => 'Search services...';

  @override
  String get allCategory => 'All';

  @override
  String get offlineModeWarning => 'Offline Mode: Showing cached data';

  @override
  String get noServicesFound => 'No services found';

  @override
  String get deleteServiceDialogTitle => 'Delete Service';

  @override
  String get deleteServiceDialogContent => 'Are you sure you want to delete this service?';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deleteButton => 'Delete';

  @override
  String get newServiceButton => 'New Service';

  @override
  String get allItemsTitle => 'All Items';

  @override
  String get operationSuccessful => 'Operation was successful';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get noItemsInStock => 'No items in stock at the moment';

  @override
  String get confirmDeletionTitle => 'Confirm Deletion';

  @override
  String confirmDeletionContent(Object itemName) {
    return 'Are you sure you want to delete \'$itemName\'?';
  }

  @override
  String get connectionError => 'Connection error';

  @override
  String get retryButton => 'Retry';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileUpdateSuccess => 'Information updated successfully';

  @override
  String get noChangesFound => 'No Changes Found';

  @override
  String get updateUserButton => 'Update User';

  @override
  String get languageSwitchToEnglish => 'English';

  @override
  String get languageSwitchToArabic => 'العربية';

  @override
  String get logoutButton => 'Logout';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get goodMorning => 'Good Morning,';

  @override
  String get goodAfternoon => 'Good Afternoon,';

  @override
  String get goodEvening => 'Good Evening,';

  @override
  String get goodNight => 'Good Night,';

  @override
  String welcomeGreeting(Object firstName, Object lastName) {
    return 'Good Morning, $firstName $lastName';
  }

  @override
  String get dashboardSubtitle => 'Here\'s what\'s happening today.';

  @override
  String get searchHint => 'Search bookings, users, or services';

  @override
  String get totalBookingsLabel => 'Total Bookings';

  @override
  String get pendingRepairsLabel => 'Pending Repairs';

  @override
  String get quickActionsTitle => 'Quick Actions';

  @override
  String get addServiceAction => 'Add Service';

  @override
  String get findUserAction => 'Find User';

  @override
  String get inventoryAction => 'Inventory';

  @override
  String get calendarAction => 'Calendar';

  @override
  String get recentBookingsTitle => 'Recent Car Service Bookings';

  @override
  String get viewAllButton => 'View All';

  @override
  String get noRecentBookingsMessage => 'No recent bookings found.';

  @override
  String get navHome => 'Home';

  @override
  String get navServices => 'Services';

  @override
  String get navBookings => 'Bookings';

  @override
  String get navUsers => 'Users';

  @override
  String get underDevelopmentMessage => 'This feature is currently under development.';

  @override
  String get offlineFailureMessage => 'No internet connection. Please check your network and try again.';

  @override
  String get emptyCacheFailureMessage => 'No local data found.';

  @override
  String get serverDownFailureMessage => 'The server is currently under maintenance. Please try again later.';

  @override
  String get unauthorizedFailureMessage => 'Session expired. Please log in again to continue.';

  @override
  String get unexpectedErrorMessage => 'Oops! An unexpected error occurred. Please try again.';

  @override
  String get cacheFailureMessage => 'Error while accessing local storage.';

  @override
  String serverErrorMessage(Object message) {
    return 'Server Error: $message';
  }

  @override
  String get allBookingsPageTitle => 'All Bookings';

  @override
  String get allBookingsSearchHint => 'Search by name, ID, or vehicle...';

  @override
  String get noBookingsMatchingFilters => 'No bookings found matching your filters.';

  @override
  String get startLoadingBookings => 'Start loading bookings...';

  @override
  String get noBookingsAvailable => 'No bookings available';

  @override
  String get todayLabel => 'TODAY';

  @override
  String get yesterdayLabel => 'YESTERDAY';

  @override
  String bookingsCount(Object count) {
    return '$count Bookings';
  }

  @override
  String get serviceLabel => 'Service';

  @override
  String get timeLabel => 'Time';

  @override
  String get engineerLabel => 'Engineer';

  @override
  String get techniciansLabel => 'Technicians';

  @override
  String get notAssigned => 'Not Assigned';

  @override
  String get noneLabel => 'None';

  @override
  String get unknownVehicle => 'Unknown Vehicle';

  @override
  String get unknownCustomer => 'Unknown Customer';

  @override
  String get statusAll => 'All';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusInProgress => 'In Progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get manageUsersTitle => 'Manage Users';

  @override
  String get userDeletedSuccess => 'User deleted successfully';

  @override
  String get userReactivatedSuccess => 'User reactivated successfully';

  @override
  String get userUpdatedSuccess => 'User information updated successfully';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get newUserButton => 'New User';

  @override
  String get searchPlaceholder => 'Search bookings, users, or services';

  @override
  String get verifyOTPTitle => 'Verify OTP';

  @override
  String get enterCodeTitle => 'Enter Code';

  @override
  String get otpDescription => 'We\'ve sent a 6-digit verification code to your registered email';

  @override
  String get resendCodeIn => 'Resend code in';

  @override
  String get verifyIdentityButton => 'Verify Identity';

  @override
  String get resendOTPLink => 'Resend OTP';

  @override
  String get secureYourAccountTitle => 'Secure Your Account';

  @override
  String get firstLoginSubtitle => 'Since this is your first login, please update your password.';

  @override
  String get currentPasswordLabel => 'Current Password';

  @override
  String get currentPasswordRequiredError => 'Please enter your current password';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get passwordTooShortError => 'Password must be at least 6 characters';

  @override
  String get confirmPasswordLabel => 'Confirm New Password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get updatePasswordButton => 'Update Password';

  @override
  String get cancelAndLogoutButton => 'Cancel and Log Out';

  @override
  String get roleLabel => 'Role';

  @override
  String get selectRoleHint => 'Select role';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleEngineer => 'Engineer';

  @override
  String get roleTechnician => 'Technician';

  @override
  String get roleCustomer => 'Customer';

  @override
  String get roleManager => 'Manager';

  @override
  String get roleAll => 'All';

  @override
  String get addItemAppBarTitle => 'Add New Item';

  @override
  String get itemNameLabel => 'Item Name';

  @override
  String get itemNameHint => 'e.g. Engine Oil 5W-30';

  @override
  String get itemNameRequiredError => 'Please enter item name';

  @override
  String get priceLabel => 'Price (IQD)';

  @override
  String get priceRequiredError => 'Please enter price';

  @override
  String get quantityLabel => 'Quantity';

  @override
  String get quantityRequiredError => 'Please enter quantity';

  @override
  String get saveItemButton => 'Save Item';

  @override
  String get assignItemToServiceTitle => 'Assign Item to Service';

  @override
  String get selectServiceLabel => 'Select Service';

  @override
  String get failedToLoadServices => 'Failed to load services';

  @override
  String get defaultQuantityLabel => 'Default Quantity';

  @override
  String get confirmAssignmentButton => 'Confirm Assignment';

  @override
  String get itemAssignedSuccess => 'Item assigned successfully';

  @override
  String get noNameProvided => 'No Name';

  @override
  String get editItemTitle => 'Edit Item Details';

  @override
  String get saveChangesButton => 'Save Changes';

  @override
  String get editService => 'Edit Service';

  @override
  String get createService => 'Create Service';

  @override
  String get save => 'Save';

  @override
  String get serviceImage => 'Service Image';

  @override
  String get serviceNameLabel => 'Service Name';

  @override
  String get serviceNameHint => 'e.g., Full Synthetic Oil Change';

  @override
  String get requiredField => 'Required';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get descriptionHint => 'Describe the service details...';

  @override
  String get durationLabel => 'Duration (min)';

  @override
  String get deleteService => 'Delete Service';

  @override
  String get saveService => 'Save Service';

  @override
  String get deleteConfirmationMessage => 'Are you sure? This action cannot be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get deactivatedServicesTitle => 'Deactivated Services';

  @override
  String get noDeactivatedServicesFound => 'No deactivated services found';

  @override
  String get searchDeactivatedServicesHint => 'Search deactivated services...';

  @override
  String get reactivateServiceTitle => 'Reactivate Service';

  @override
  String reactivateServiceConfirmation(Object serviceName) {
    return 'Are you sure you want to reactivate \"$serviceName\"?';
  }

  @override
  String get reactivateButton => 'Reactivate';

  @override
  String get editServiceDialogTitle => 'Edit Service';

  @override
  String get categoryLabel => 'Category';

  @override
  String get selectCategoryHint => 'Select a category';

  @override
  String get gallerySource => 'Gallery';

  @override
  String get cameraSource => 'Camera';

  @override
  String get uploadPhotoLabel => 'Upload Photo';

  @override
  String get imageSupportHint => 'Supports: JPG, PNG • Max 5MB';

  @override
  String get editButton => 'Edit';

  @override
  String get upcomingServiceTitle => 'Upcoming Service';

  @override
  String get browseServicesTitle => 'Browse Services';

  @override
  String get quickAccessTitle => 'Quick Access';

  @override
  String get viewDetailsButton => 'View Details';

  @override
  String get historyAction => 'History';

  @override
  String get invoicesAction => 'Invoices';

  @override
  String get chatAction => 'Chat';

  @override
  String get manualsAction => 'Manuals';

  @override
  String get navVehicles => 'Vehicles';

  @override
  String get navProfile => 'Profile';

  @override
  String get seeAll => 'See all';

  @override
  String get dateAndTime => 'Date & Time';

  @override
  String get location => 'Location';

  @override
  String get oilAndFluids => 'Oil & Fluids';

  @override
  String get brakesAndSuspension => 'Brakes & Suspension';

  @override
  String get mechanical => 'Mechanical';

  @override
  String get tiresAndWheels => 'Tires & Wheels';

  @override
  String get checkingLevels => 'Checking levels';

  @override
  String get safetyFirst => 'Safety first';

  @override
  String get engineRepair => 'Engine repair';

  @override
  String get replacement => 'Replacement';

  @override
  String get bookingHistoryTitle => 'Booking History';

  @override
  String get serviceHistoryTitle => 'Service History';

  @override
  String get allVehicles => 'All Vehicles';

  @override
  String get noMoreHistoryToShow => 'No more history to show';

  @override
  String get dateNewest => 'DATE: NEWEST';

  @override
  String get serviceType => 'SERVICE TYPE';

  @override
  String get costLabel => 'COST';
}
