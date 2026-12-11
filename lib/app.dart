

import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/pages/login_page.dart';
import 'package:mobileapplicationapp/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
    );
  }
}