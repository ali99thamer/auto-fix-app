// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get loginTitle => 'مرحباً بعودتك';

  @override
  String get loginSubtitle => 'يرجى تسجيل الدخول إلى حسابك';

  @override
  String get emailHint => 'البريد الإلكتروني';

  @override
  String get passwordHint => 'كلمة المرور';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String welcomeUser(Object name) {
    return 'أهلاً، $name!';
  }

  @override
  String get addUserAppBarTitle => 'إضافة مستخدم';

  @override
  String get userCreatedSuccessfully => 'تم إنشاء المستخدم بنجاح';

  @override
  String get createNewUserTitle => 'إنشاء مستخدم جديد';

  @override
  String get firstNameLabel => 'الاسم الأول';

  @override
  String get firstNameHint => 'علي';

  @override
  String get lastNameLabel => 'اسم العائلة';

  @override
  String get lastNameHint => 'محمد';

  @override
  String get emailAddressLabel => 'البريد الإلكتروني';

  @override
  String get emailAddressHint => 'name@example.com';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get fillAllFieldsError => 'يرجى ملء جميع الحقول';

  @override
  String get createUserButton => 'إنشاء مستخدم';

  @override
  String get loginPageTitle => 'مرحباً بعودتك!';

  @override
  String get loginPageSubtitle => 'احجز إصلاحك التالي في ثوانٍ.';

  @override
  String get emailRequiredError => 'يرجى إدخال بريدك الإلكتروني';

  @override
  String get passwordRequiredError => 'يرجى إدخال كلمة المرور الخاصة بك';

  @override
  String get forgotPasswordButton => 'هل نسيت كلمة المرور؟';

  @override
  String get logInButton => 'تسجيل الدخول';

  @override
  String get forgotPasswordTitle => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordSubtitle => 'لا تقلق! هذا يحدث. يرجى إدخال البريد الإلكتروني المرتبط بحسابك.';

  @override
  String get sendResetLinkButton => 'إرسال رابط إعادة التعيين';

  @override
  String get rememberPasswordPrompt => 'هل تذكرت كلمة مرورك؟ ';

  @override
  String get logInLink => 'تسجيل الدخول';

  @override
  String get manageServicesTitle => 'إدارة الخدمات';

  @override
  String get deactivatedServicesMenu => 'الخدمات المعطلة';

  @override
  String get searchServicesHint => 'ابحث عن الخدمات...';

  @override
  String get allCategory => 'الكل';

  @override
  String get offlineModeWarning => 'وضع عدم الاتصال: عرض البيانات المخزنة مؤقتًا';

  @override
  String get noServicesFound => 'لم يتم العثور على خدمات';

  @override
  String get deleteServiceDialogTitle => 'حذف الخدمة';

  @override
  String get deleteServiceDialogContent => 'هل أنت متأكد أنك تريد حذف هذه الخدمة؟';

  @override
  String get cancelButton => 'إلغاء';

  @override
  String get deleteButton => 'حذف';

  @override
  String get newServiceButton => 'خدمة جديدة';

  @override
  String get allItemsTitle => 'كافة العناصر';

  @override
  String get operationSuccessful => 'تمت العملية بنجاح';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get noItemsInStock => 'لا توجد عناصر في المخزن حالياً';

  @override
  String get confirmDeletionTitle => 'تأكيد الحذف';

  @override
  String confirmDeletionContent(Object itemName) {
    return 'هل أنت متأكد من حذف \'$itemName\'؟';
  }

  @override
  String get connectionError => 'حدث خطأ في الاتصال';

  @override
  String get retryButton => 'إعادة المحاولة';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileUpdateSuccess => 'تم تعديل المعلومات بنجاح';

  @override
  String get noChangesFound => 'لم يتم العثور على تغييرات';

  @override
  String get updateUserButton => 'تحديث المستخدم';

  @override
  String get languageSwitchToEnglish => 'English';

  @override
  String get languageSwitchToArabic => 'العربية';

  @override
  String get logoutButton => 'تسجيل الخروج';

  @override
  String get phoneLabel => 'الهاتف';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get goodMorning => 'صباح الخير،';

  @override
  String get goodAfternoon => 'طاب يومك،';

  @override
  String get goodEvening => 'مساء الخير،';

  @override
  String get goodNight => 'ليلة سعيدة،';

  @override
  String welcomeGreeting(Object firstName, Object lastName) {
    return 'صباح الخير، $firstName $lastName';
  }

  @override
  String get dashboardSubtitle => 'إليك ما يحدث اليوم.';

  @override
  String get searchHint => 'ابحث عن الحجوزات، المستخدمين، أو الخدمات';

  @override
  String get totalBookingsLabel => 'إجمالي الحجوزات';

  @override
  String get pendingRepairsLabel => 'إصلاحات معلقة';

  @override
  String get quickActionsTitle => 'إجراءات سريعة';

  @override
  String get addServiceAction => 'إضافة خدمة';

  @override
  String get findUserAction => 'بحث عن مستخدم';

  @override
  String get inventoryAction => 'المخزن';

  @override
  String get calendarAction => 'التقويم';

  @override
  String get recentBookingsTitle => 'حجوزات الصيانة الأخيرة';

  @override
  String get viewAllButton => 'عرض الكل';

  @override
  String get noRecentBookingsMessage => 'لم يتم العثور على حجوزات حديثة.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navServices => 'الخدمات';

  @override
  String get navBookings => 'الحجوزات';

  @override
  String get navUsers => 'المستخدمين';

  @override
  String get underDevelopmentMessage => 'هذه الميزة قيد التطوير حالياً.';

  @override
  String get offlineFailureMessage => 'لا يوجد اتصال بالإنترنت، يرجى المحاولة لاحقاً.';

  @override
  String get emptyCacheFailureMessage => 'لا توجد بيانات محفوظة محلياً.';

  @override
  String get serverDownFailureMessage => 'السيرفر تحت الصيانة حالياً، شكراً لصبركم.';

  @override
  String get unauthorizedFailureMessage => 'غير مصرح لك بالوصول، يرجى إعادة تسجيل الدخول.';

  @override
  String get unexpectedErrorMessage => 'عذراً، حدث خطأ غير متوقع. يرجى المحاولة مرة أخرى.';

  @override
  String get cacheFailureMessage => 'خطأ أثناء الوصول إلى التخزين المحلي';

  @override
  String serverErrorMessage(Object message) {
    return 'Server Error: $message';
  }

  @override
  String get allBookingsPageTitle => 'كافة الحجوزات';

  @override
  String get allBookingsSearchHint => 'ابحث بالاسم، الرقم، أو المركبة...';

  @override
  String get noBookingsMatchingFilters => 'لم يتم العثور على حجوزات تطابق الفلاتر.';

  @override
  String get startLoadingBookings => 'بدء تحميل الحجوزات...';

  @override
  String get noBookingsAvailable => 'لا توجد حجوزات متاحة';

  @override
  String get todayLabel => 'اليوم';

  @override
  String get yesterdayLabel => 'أمس';

  @override
  String bookingsCount(Object count) {
    return '$count حجوزات';
  }

  @override
  String get serviceLabel => 'الخدمة';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get engineerLabel => 'المهندس';

  @override
  String get techniciansLabel => 'الفنيين';

  @override
  String get notAssigned => 'غير معين';

  @override
  String get noneLabel => 'لا يوجد';

  @override
  String get unknownVehicle => 'مركبة غير معروفة';

  @override
  String get unknownCustomer => 'عميل غير معروف';

  @override
  String get statusAll => 'الكل';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusConfirmed => 'تم التأكيد';

  @override
  String get statusInProgress => 'قيد التنفيذ';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get manageUsersTitle => 'إدارة المستخدمين';

  @override
  String get userDeletedSuccess => 'تم حذف المستخدم بنجاح';

  @override
  String get userReactivatedSuccess => 'تم إعادة تفعيل المستخدم بنجاح';

  @override
  String get userUpdatedSuccess => 'تم تحديث بيانات المستخدم بنجاح';

  @override
  String get noUsersFound => 'لم يتم العثور على مستخدمين';

  @override
  String get newUserButton => 'مستخدم جديد';

  @override
  String get searchPlaceholder => 'Search bookings, users, or services';

  @override
  String get verifyOTPTitle => 'التحقق من الرمز';

  @override
  String get enterCodeTitle => 'أدخل الرمز';

  @override
  String get otpDescription => 'لقد أرسلنا رمز تحقق مكون من 6 أرقام إلى بريدك الإلكتروني';

  @override
  String get resendCodeIn => 'إعادة إرسال الرمز خلال';

  @override
  String get verifyIdentityButton => 'تحقق من الهوية';

  @override
  String get resendOTPLink => 'إعادة إرسال الرمز';

  @override
  String get secureYourAccountTitle => 'تأمين حسابك';

  @override
  String get firstLoginSubtitle => 'بما أن هذا هو تسجيل دخولك الأول، يرجى تحديث كلمة المرور الخاصة بك.';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get currentPasswordRequiredError => 'يرجى إدخال كلمة المرور الحالية';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get passwordTooShortError => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get updatePasswordButton => 'تحديث كلمة المرور';

  @override
  String get cancelAndLogoutButton => 'إلغاء وتسجيل الخروج';

  @override
  String get roleLabel => 'الصلاحية';

  @override
  String get selectRoleHint => 'اختر الصلاحية';

  @override
  String get roleAdmin => 'مدير نظام';

  @override
  String get roleEngineer => 'مهندس';

  @override
  String get roleTechnician => 'فني';

  @override
  String get roleCustomer => 'عميل';

  @override
  String get roleManager => 'مدير';

  @override
  String get roleAll => 'الكل';

  @override
  String get addItemAppBarTitle => 'إضافة عنصر جديد';

  @override
  String get itemNameLabel => 'اسم العنصر';

  @override
  String get itemNameHint => 'مثلاً: زيت محرك 5W-30';

  @override
  String get itemNameRequiredError => 'يرجى إدخال اسم العنصر';

  @override
  String get priceLabel => 'السعر (IQD)';

  @override
  String get priceRequiredError => 'يرجى إدخال السعر';

  @override
  String get quantityLabel => 'الكمية';

  @override
  String get quantityRequiredError => 'يرجى إدخال الكمية';

  @override
  String get saveItemButton => 'حفظ العنصر';

  @override
  String get assignItemToServiceTitle => 'ربط عنصر بالخدمة';

  @override
  String get selectServiceLabel => 'اختر الخدمة';

  @override
  String get failedToLoadServices => 'فشل تحميل الخدمات';

  @override
  String get defaultQuantityLabel => 'الكمية الافتراضية';

  @override
  String get confirmAssignmentButton => 'تأكيد الربط';

  @override
  String get itemAssignedSuccess => 'تم ربط العنصر بنجاح';

  @override
  String get noNameProvided => 'بدون اسم';

  @override
  String get editItemTitle => 'تعديل بيانات العنصر';

  @override
  String get saveChangesButton => 'حفظ التغييرات';

  @override
  String get editService => 'تعديل الخدمة';

  @override
  String get createService => 'إنشاء خدمة';

  @override
  String get save => 'حفظ';

  @override
  String get serviceImage => 'صورة الخدمة';

  @override
  String get serviceNameLabel => 'اسم الخدمة';

  @override
  String get serviceNameHint => 'مثلاً: تغيير زيت محرك كامل';

  @override
  String get requiredField => 'مطلوب';

  @override
  String get descriptionLabel => 'الوصف';

  @override
  String get descriptionHint => 'صف تفاصيل الخدمة...';

  @override
  String get durationLabel => 'المدة (بالدقائق)';

  @override
  String get deleteService => 'حذف الخدمة';

  @override
  String get saveService => 'حفظ الخدمة';

  @override
  String get deleteConfirmationMessage => 'هل أنت متأكد؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get deactivatedServicesTitle => 'الخدمات المعطلة';

  @override
  String get noDeactivatedServicesFound => 'لم يتم العثور على خدمات معطلة';

  @override
  String get searchDeactivatedServicesHint => 'ابحث في الخدمات المعطلة...';

  @override
  String get reactivateServiceTitle => 'إعادة تفعيل الخدمة';

  @override
  String reactivateServiceConfirmation(Object serviceName) {
    return 'هل أنت متأكد من إعادة تفعيل \"$serviceName\"؟';
  }

  @override
  String get reactivateButton => 'إعادة تفعيل';

  @override
  String get editServiceDialogTitle => 'تعديل الخدمة';

  @override
  String get categoryLabel => 'التصنيف';

  @override
  String get selectCategoryHint => 'اختر تصنيفاً';

  @override
  String get gallerySource => 'المعرض';

  @override
  String get cameraSource => 'الكاميرا';

  @override
  String get uploadPhotoLabel => 'رفع صورة';

  @override
  String get imageSupportHint => 'يدعم: JPG, PNG • بحد أقصى 5MB';

  @override
  String get editButton => 'تعديل';

  @override
  String get upcomingServiceTitle => 'الخدمة القادمة';

  @override
  String get browseServicesTitle => 'تصفح الخدمات';

  @override
  String get quickAccessTitle => 'وصول سريع';

  @override
  String get viewDetailsButton => 'عرض التفاصيل';

  @override
  String get historyAction => 'السجل';

  @override
  String get invoicesAction => 'الفواتير';

  @override
  String get chatAction => 'المحادثة';

  @override
  String get manualsAction => 'الكتيبات';

  @override
  String get navVehicles => 'المركبات';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get dateAndTime => 'التاريخ والوقت';

  @override
  String get location => 'الموقع';

  @override
  String get oilAndFluids => 'الزيوت والسوائل';

  @override
  String get brakesAndSuspension => 'الفرامل والتعليق';

  @override
  String get mechanical => 'ميكانيك';

  @override
  String get tiresAndWheels => 'الإطارات والعجلات';

  @override
  String get checkingLevels => 'فحص المستويات';

  @override
  String get safetyFirst => 'الأمان أولاً';

  @override
  String get engineRepair => 'إصلاح المحرك';

  @override
  String get replacement => 'استبدال';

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
