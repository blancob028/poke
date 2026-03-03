import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/data/services/local/hive_services.dart';
import 'package:poke/src/core/l10n/gen/app_localizations.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:poke/src/core/constants/app_global.dart';
import 'package:poke/src/core/routing/app_pages.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:poke/src/ui/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Initialize dotenv
  await dotenv.load(fileName: '.env');

  /// Initialize services
  await Future.wait([
    Get.putAsync<HiveService>(() => HiveService().init()),
    Get.putAsync<ApiService>(() => ApiService().init()),
  ]);

  /// Run app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: !AppGlobal.PRO,
      onGenerateTitle: (context) => context.l10n.appTitle,

      /// Theme
      themeMode: ThemeMode.system,
      theme: AppTheme.appTheme(Brightness.light, context),
      darkTheme: AppTheme.appTheme(Brightness.dark, context),

      /// Localizations
      locale: Locale('es'),
      fallbackLocale: Locale('es'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,

      /// Routes
      getPages: AppPage.routes,
      initialRoute: AppRoute.initial,
      defaultTransition: Transition.cupertino,
    );
  }
}
