import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  DateTime? _deletionRequestDate;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDeletionState();
  }

  Future<void> _loadDeletionState() async {
    final prefs = await SharedPreferences.getInstance();
    final timestamp = prefs.getInt('deletionRequestTimestamp');
    setState(() {
      if (timestamp != null) {
        _deletionRequestDate = DateTime.fromMillisecondsSinceEpoch(timestamp);
      }
      _isLoading = false;
    });
  }

  Future<void> _requestDeletion() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    await prefs.setInt('deletionRequestTimestamp', now.millisecondsSinceEpoch);
    setState(() {
      _deletionRequestDate = now;
    });
  }

  Future<void> _cancelDeletion() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('deletionRequestTimestamp');
    setState(() {
      _deletionRequestDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_sharp,
            color: AppColors.primary,
            size: 24,
          ),
          label: Text(
            'Back',
            style: TextStyle(fontSize: 18, color: AppColors.primary),
          ),
        ),
        leadingWidth: 120,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Delete Account',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 32),
                  _buildConsequencePoint(
                    'Your email will be permanently deleted.',
                  ),
                  _buildConsequencePoint(
                    'All your memories on the app will be removed.',
                  ),
                  _buildConsequencePoint(
                    'Your username will be erased from our database.',
                  ),
                  _buildConsequencePoint('This action cannot be undone.'),
                  _buildConsequencePoint(
                    'You have 15 days to cancel this request if you change your mind.',
                  ),
                  _buildBottomSection(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget _buildConsequencePoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    if (_deletionRequestDate == null) {
      return SizedBox(
        width: 226,
        child: CustomButton(
          text: 'Delete Account',
          onPressed: _requestDeletion,
          padding: const EdgeInsets.symmetric(vertical: 12),
          fontSize: 12,
        ),
      );
    } else {
      final deadline = _deletionRequestDate!.add(const Duration(days: 15));
      final remaining = deadline.difference(DateTime.now());
      final daysLeft = remaining.inDays >= 0 ? remaining.inDays : 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 226,
            child: OutlinedButton(
              onPressed: _cancelDeletion,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: const BorderSide(color: AppColors.primary, width: 0.96),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '$daysLeft days left!',
            style: const TextStyle(
              color: AppColors.red,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );
    }
  }
}
