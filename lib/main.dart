import 'package:car_fix_app/core/pages/splash_screen.dart';
import 'package:car_fix_app/core/theme.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/injection_container.dart' as di;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'core/bloc/image_cubit.dart';
import 'core/bloc/setting_cubit.dart';
import 'features/booking/presentation/cubit/booking_cubit.dart';
import 'features/inventory/presentation/cubit/item_cubit.dart';
import 'features/services/presentation/cubit/service_cubit.dart';
import 'features/users/presentation/cubit/user_cubit.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await di.init();

  final directory = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(directory.path),
  );

  Widget app = BlocProvider(
    create: (_) => SettingsCubit(),
    child: const MyApp(),
  );

  if (kReleaseMode) {
    await SentryFlutter.init((options) {
      options.dsn =
          'https://914c11b5d20f9a74d04cbc60a7f0d349@o4510944557072384.ingest.de.sentry.io/4510944561987664';
      options.tracesSampleRate = 0.1;
    }, appRunner: () => runApp(SentryWidget(child: app)));
  } else {
    runApp(app);
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // 1. إدارة الإعدادات (اللغة والثيم)
        BlocProvider(create: (_) => di.sl<SettingsCubit>()),

        // 2. إدارة المستخدمين والتوثيق
        BlocProvider(create: (_) => di.sl<AuthCubit>()),
        BlocProvider(create: (_) => di.sl<UserCubit>()),

        // 3. إدارة الملفات والوسائط
        BlocProvider(create: (_) => di.sl<ImageCubit>()),

        // 4. إدارة الخدمات والمخزون
        BlocProvider(create: (_) => di.sl<ServiceCubit>()),
        BlocProvider(create: (_) => di.sl<ItemCubit>()),
        BlocProvider(create: (_) => di.sl<ServiceFormCubit>()),

        // 5. إدارة الحجوزات
        BlocProvider(create: (_) => di.sl<BookingCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            // الإعدادات التي تأتي من الـ BlocBuilder
            locale: state.locale,
            themeMode: state.themeMode,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            // الثيمات
            theme: AutoFixTheme.getTheme(state.locale, Brightness.light),
            darkTheme: AutoFixTheme.getTheme(state.locale, Brightness.dark),
            title: 'AutoFix',
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
