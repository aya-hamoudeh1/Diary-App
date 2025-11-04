import 'dart:developer';

import 'package:diary_app/features/auth/screens/login_screen.dart';
import 'package:diary_app/features/auth/screens/signup_screen.dart';
import 'package:diary_app/features/layout/main_layout.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

import '../../data/models/diary_entry.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/forgot_password_sent_screen.dart';
import '../../features/diary/screens/create_update_screen.dart';
import '../../features/diary/screens/memory_single_screen.dart';
import '../../features/profile/screens/delete_account_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String forgotPasswordSent = '/forgot-password-sent';
  static const String home = '/home';
  static const String createUpdateMemory = '/create-update-memory';
  static const String viewMemory = '/view-memory';
  static const String deleteAccount = '/delete-account';
}

class AppRouter {
  static final FluroRouter router = FluroRouter();

  static final Handler _loginHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      return const LoginScreen();
    },
  );

  static final Handler _signupHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      return const SignupScreen();
    },
  );
  static final Handler _forgotPasswordHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      return const ForgotPasswordScreen();
    },
  );
  static final Handler _forgotPasswordSentHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      return const ForgotPasswordSentScreen();
    },
  );

  static final Handler _homeHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      return const MainLayout();
    },
  );

  static final Handler _createUpdateMemoryHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      final DiaryEntry? entry = context!.settings!.arguments as DiaryEntry?;
      return CreateUpdateScreen(entry: entry);
    },
  );

  static final Handler _viewMemoryHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      final int entryId = context!.settings!.arguments as int;
      return MemorySingleScreen(entryId: entryId);
    },
  );

  static final Handler _deleteAccountHandler = Handler(
    handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
      return const DeleteAccountScreen();
    },
  );

  static void defineRoutes() {
    router.define(
      AppRoutes.login,
      handler: _loginHandler,
      transitionType: TransitionType.fadeIn,
    );

    router.define(
      AppRoutes.signup,
      handler: _signupHandler,
      transitionType: TransitionType.fadeIn,
    );

    router.define(
      AppRoutes.forgotPassword,
      handler: _forgotPasswordHandler,
      transitionType: TransitionType.fadeIn,
    );

    router.define(
      AppRoutes.forgotPasswordSent,
      handler: _forgotPasswordSentHandler,
      transitionType: TransitionType.fadeIn,
    );

    router.define(AppRoutes.home, handler: _homeHandler);

    router.notFoundHandler = Handler(
      handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
        log("ROUTE WAS NOT FOUND: ${params['path']?[0]}");
        return const Scaffold(body: Center(child: Text('Page not found')));
      },
    );

    router.define(
      AppRoutes.createUpdateMemory,
      handler: _createUpdateMemoryHandler,
    );

    router.define(AppRoutes.viewMemory, handler: _viewMemoryHandler);

    router.define(AppRoutes.deleteAccount, handler: _deleteAccountHandler);
  }
}
