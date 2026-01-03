import 'package:flutter/material.dart';
import 'package:elearning/core/theme/app_colors.dart';
import '../../../../../core/widgets/custom_back_button.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text('Privacy & Security'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Security Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildSecurityToggle('Two-Factor Authentication', true),
            _buildSecurityToggle('Biometric Login', false),
            _buildSecurityToggle('Device Recognition', true),
            const SizedBox(height: 32),
            const Text(
              'Privacy Policy',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'At Learner App, we take your privacy seriously. We collect data only to improve your learning experience and never share it with third parties without your consent.\n\n'
              '• Data Encryption: All your personal and payment info is encrypted.\n'
              '• Control: You can request to delete your data at any time.\n'
              '• Transparency: We are clear about what data we collect and why.',
              style: TextStyle(color: AppColors.textSecondary, height: 1.6),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.deepBlue.withValues(alpha: 0.1),
                foregroundColor: AppColors.deepBlue,
                elevation: 0,
              ),
              child: const Text('Read Full Policy'),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityToggle(String title, bool value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: Switch(
        value: value,
        onChanged: (v) {},
        activeThumbColor: AppColors.deepBlue,
      ),
    );
  }
}
