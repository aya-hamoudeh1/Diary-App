import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/router/app_router.dart';
import 'package:diary_app/features/auth/providers/auth_provider.dart';
import 'package:diary_app/features/profile/widgets/update_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/status_dialogs.dart';
import '../widgets/legal_section.dart';
import '../widgets/profile_actions.dart';
import '../widgets/profile_header.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.addListener(_handleAuthStatusChanges);
    });
  }

  @override
  void dispose() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    authProvider.removeListener(_handleAuthStatusChanges);
    super.dispose();
  }

  void _handleAuthStatusChanges() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (authProvider.updateStatus == AuthStatus.success) {
      showSuccessDialog(
        context: context,
        title: 'Success',
        content: 'Your information has been updated successfully.',
        onConfirm: () {
          Navigator.of(context).pop();
          authProvider.resetUpdateStatus();
        },
      );
    } else if (authProvider.updateStatus == AuthStatus.error) {
      showErrorDialog(
        context: context,
        title: 'Update Failed',
        content: authProvider.errorMessage ?? 'An unknown error occurred.',
      );
      authProvider.resetUpdateStatus();
    }
  }

  void _showUpdateDialog(UpdateDialogType type) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => UpdateDialog(
        type: type,
        onSave: (value) async {
          Navigator.of(context).pop();

          switch (type) {
            case UpdateDialogType.username:
              await authProvider.updateUsername(value['value']);
              break;
            case UpdateDialogType.email:
              await authProvider.updateEmail(value['value']);
              break;
            case UpdateDialogType.password:
              await authProvider.updatePassword(
                value['oldPassword'],
                value['newPassword'],
              );
              break;
          }
        },
      ),
    );
  }

  void _logout() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            child: const Text('No'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          TextButton(
            child: const Text('Yes', style: TextStyle(color: Colors.red)),
            onPressed: () async {
              await authProvider.logout();
              if (!mounted) return;
              Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.background,
      appBar: const CustomAppBar(),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
            child: Center(
              child: Column(
                children: [
                  ProfileHeader(
                    username: authProvider.username,
                    email: authProvider.email,
                  ),
                  const SizedBox(height: 31),
                  ProfileActions(
                    onUpdateUsername: () =>
                        _showUpdateDialog(UpdateDialogType.username),
                    onUpdateEmail: () =>
                        _showUpdateDialog(UpdateDialogType.email),
                    onUpdatePassword: () =>
                        _showUpdateDialog(UpdateDialogType.password),
                    onDeleteAccount: () {
                      Navigator.of(context).pushNamed(AppRoutes.deleteAccount);
                    },
                    onLogout: _logout,
                  ),
                  const SizedBox(height: 59),
                  const LegalSection(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
