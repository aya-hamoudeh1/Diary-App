import 'package:flutter/material.dart';
import 'package:diary_app/core/widgets/custom_button.dart';

class ProfileActions extends StatelessWidget {
  final VoidCallback onUpdateUsername;
  final VoidCallback onUpdateEmail;
  final VoidCallback onUpdatePassword;
  final VoidCallback onDeleteAccount;
  final VoidCallback onLogout;

  const ProfileActions({
    super.key,
    required this.onUpdateUsername,
    required this.onUpdateEmail,
    required this.onUpdatePassword,
    required this.onDeleteAccount,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildProfileButton(
          text: 'Update Username',
          onPressed: onUpdateUsername,
        ),
        const SizedBox(height: 10),
        _buildProfileButton(text: 'Update Email', onPressed: onUpdateEmail),
        const SizedBox(height: 10),
        _buildProfileButton(
          text: 'Update Password',
          onPressed: onUpdatePassword,
        ),
        const SizedBox(height: 10),
        _buildProfileButton(text: 'Delete Account', onPressed: onDeleteAccount),
        const SizedBox(height: 10),
        _buildProfileButton(text: 'Logout', onPressed: onLogout),
      ],
    );
  }

  Widget _buildProfileButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 226,
      height: 39,
      child: CustomButton(
        text: text,
        onPressed: onPressed,
        padding: const EdgeInsets.symmetric(vertical: 10),
        fontSize: 14,
      ),
    );
  }
}
