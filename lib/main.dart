import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:glow_app/theme/theme.dart';
import 'package:glow_app/feature_splash/screen/splash_screen.dart';


void main() async {
    WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  runApp(
    EasyLocalization(
      supportedLocales: [
        Locale('en'),
        Locale("ar")
        ],
      path: 'assets/translations',
      fallbackLocale: Locale('en', 'US'),
      child: MyApp()
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppTheme.theme, // theme class 
      home: SplashScreen(),
      debugShowCheckedModeBanner :false,
    );
  }
}
