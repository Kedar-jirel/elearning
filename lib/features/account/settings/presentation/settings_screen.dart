import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elearning/core/theme/app_colors.dart';
import '../../../../core/di/injection.dart';
import '../../../../../core/widgets/custom_back_button.dart';
import '../../presentation/bloc/settings_bloc.dart';
import '../../privacy/presentation/privacy_security_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SettingsBloc>()..add(SettingsLoadEvent()),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          leading: const CustomBackButton(),
          title: const Text('Settings'),
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        body: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            return ListView(
              children: [
                _buildSectionHeader('General'),
                _buildSwitchTile('Push Notifications', state.pushNotifications,
                    (v) => context.read<SettingsBloc>().add(SettingsTogglePushNotification(v))),
                _buildSwitchTile('Email Updates', state.emailUpdates,
                    (v) => context.read<SettingsBloc>().add(SettingsToggleEmailUpdates(v))),
                _buildSwitchTile('Dark Mode', state.darkMode,
                    (v) => context.read<SettingsBloc>().add(SettingsToggleDarkMode(v))),
                const Divider(),
                _buildSectionHeader('Downloads'),
                _buildSwitchTile('Download via Wi-Fi only', state.downloadWifiOnly,
                    (v) => context.read<SettingsBloc>().add(SettingsToggleWifiOnly(v))),
                _buildListTile('Videos Quality', 'Standard (480p)', () {}),
                _buildListTile('Clear Downloads', '2.4 GB used', () {}),
                const Divider(),
                _buildSectionHeader('Account'),
                _buildListTile('Change Password', '', () {}),
                _buildListTile('Privacy Policy', '', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacySecurityScreen()));
                }),
                _buildListTile('Terms of Service', '', () {}),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.maroon,
                      side: const BorderSide(color: AppColors.maroon),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Delete Account'),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'App Version 1.0.2',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.deepBlue,
          fontWeight: FontWeight.bold,
          fontSize: 14,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontSize: 16)),
      value: value,
      activeThumbColor: AppColors.deepBlue,
      onChanged: onChanged,
    );
  }

  Widget _buildListTile(String title, String subtitle, VoidCallback onTap) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 16)),
      subtitle: subtitle.isNotEmpty ? Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)) : null,
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}
