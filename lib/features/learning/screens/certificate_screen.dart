import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_back_button.dart';

class CertificateScreen extends StatelessWidget {
  final String courseTitle;
  const CertificateScreen({super.key, required this.courseTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text('Certificate'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCertificateCard(),
              const SizedBox(height: 48),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download),
                label: const Text('Download PDF'),
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 56)),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share),
                label: const Text('Share on LinkedIn'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  side: const BorderSide(color: AppColors.deepBlue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCertificateCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10)),
        ],
        border: Border.all(color: AppColors.deepBlue.withValues(alpha: 0.2), width: 8),
      ),
      child: Column(
        children: [
          Icon(Icons.school, size: 64, color: AppColors.deepBlue),
          const SizedBox(height: 16),
          const Text(
            'CERTIFICATE OF COMPLETION',
            textAlign: TextAlign.center,
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 24),
          const Text('This is to certify that', style: TextStyle(fontStyle: FontStyle.italic)),
          const SizedBox(height: 8),
          const Text(
            'Alex Johnson',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.maroon),
          ),
          const SizedBox(height: 8),
          const Text('has successfully completed the course', style: TextStyle(fontStyle: FontStyle.italic)),
          const SizedBox(height: 16),
          Text(
            courseTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.deepBlue),
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSignature('Academic Director'),
              _buildSignature('Course Instructor'),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Date: January 3, 2026', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildSignature(String role) {
    return Column(
      children: [
        const Text('Signature', style: TextStyle(fontFamily: 'Cursive', fontSize: 18)),
        Container(height: 1, width: 100, color: Colors.grey),
        Text(role, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}
