import 'dart:io';
import 'dart:ui';

import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/data/repositories/auth_repository_imp.dart';
import 'package:car_fix_app/features/auth/data/source/remote_data_source.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:car_fix_app/features/booking/data/model/booking_local_model.dart';
import 'package:car_fix_app/features/booking/data/source/booking_local_data_source.dart';
import 'package:car_fix_app/features/booking/data/source/booking_remote_data_source.dart';
import 'package:car_fix_app/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:isar_community/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 💡 تنبيه: تأكد من استيراد ملفات الـ .g.dart التي تحتوي على الـ Schemas
// مثال: import 'package:car_fix_app/features/booking/data/model/booking_model.dart';

void main() {
  late LoginUseCase loginUseCase;
  Isar? isar;

  setUpAll(() async {
    // تحميل المكتبات الأساسية لـ Isar للعمل على نظام التشغيل الحالي
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    // 1. SharedPreferences Mock
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    // 2. Isar Initialization
    // ⚠️ ملاحظة: يجب وضع سكيما واحدة على الأقل داخل المصفوفة لتجنب IsarError
    isar = await Isar.open([
      // أضف الـ Schemas الخاصة بمشروعك هنا، مثل:
      BookingLocalSchema,
      // UserModelSchema,
    ], directory: Directory.systemTemp.path);

    final networkInfo = NetworkInfoImp(
      connectionChecker: InternetConnectionChecker.createInstance(),
    );

    // 3. Data Sources
    final authRemoteDataSource = AuthRemoteDataSourceImp(
      client: http.Client(),
      sharedPreferences: sharedPreferences,
    );

    final bookingRemoteDataSource = BookingRemoteDataSourceImpl(
      client: http.Client(),
      sharedPreferences: sharedPreferences,
    );

    final bookingLocalDataSource = BookingLocalDatasourceImpl(isar: isar!);

    // 4. Repositories
    final authRepository = AuthRepositoryImp(
      networkInfo: networkInfo,
      authRemoteDataSource: authRemoteDataSource,
      sharedPreferences: sharedPreferences,
    );

    // 5. UseCases
    loginUseCase = LoginUseCase(authRepository: authRepository);
  });

  tearDown(() async {
    // تنظيف قاعدة البيانات بعد كل اختبار لضمان استقلالية الاختبارات
    await isar?.close(deleteFromDisk: true);
  });

  test(
    'يجب أن يعيد بيانات المستخدم عند نجاح تسجيل الدخول ويطبع النتائج في Console',
    () async {
      // بيانات تجريبية (قم بتغييرها بما يتوافق مع الـ Backend الخاص بك)
      const user = User(email: "customer1@autofix.com", password: "Customer1@");

      final result = await loginUseCase(user);

      // تحميل الترجمة للغة العربية
      final l10n = await AppLocalizations.delegate.load(const Locale('ar'));

      result.fold(
        (failure) {
          final errorMsg = FailureMessage.mapFailureToMessage(failure, l10n);
          print('❌ فشل تسجيل الدخول: $errorMsg');
        },
        (userInfo) {
          print('✅ نجاح! اسم المستخدم المسترجع: ${userInfo.firstName}');
        },
      );

      // التحقق من أن النتيجة هي Right
      expect(result.isRight(), true);
    },
  );
}
