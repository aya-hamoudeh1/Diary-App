import 'dart:developer';
import 'package:device_preview/device_preview.dart';
import 'package:diary_app/features/auth/providers/auth_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/functions/account_functions.dart';
import 'core/router/app_router.dart';
import 'features/diary/providers/diary_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppRouter.defineRoutes();
  final prefs = await SharedPreferences.getInstance();
  final deletionTimestamp = prefs.getInt('deletionRequestTimestamp');
  bool accountWasJustDeleted = false;

  if (deletionTimestamp != null) {
    final deletionRequestDate = DateTime.fromMillisecondsSinceEpoch(
      deletionTimestamp,
    );

    final deadline = deletionRequestDate.add(const Duration(days: 15));

    if (DateTime.now().isAfter(deadline)) {
      log("Deletion deadline passed. Deleting account now.");
      await performFullAccountDeletion();
      accountWasJustDeleted = true;
    }
  }
  final bool isLoggedIn =
      !accountWasJustDeleted && (prefs.getBool('isLoggedIn') ?? false);

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProxyProvider<AuthProvider, DiaryProvider>(
            create: (context) => DiaryProvider(
              authProvider: Provider.of<AuthProvider>(context, listen: false),
            ),
            update: (context, authProvider, previousDiaryProvider) =>
                DiaryProvider(authProvider: authProvider),
          ),
        ],
        child: DiaryApp(isLoggedIn: isLoggedIn),
      ),
    ),
  );
}

class DiaryApp extends StatelessWidget {
  final bool isLoggedIn;
  const DiaryApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.router.generator,
      title: 'Memo',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Manrope',
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.login,
    );
  }
}
