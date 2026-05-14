import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../localization/app_localizations.dart';
import '../../localization/strings_provider.dart';
import '../../theme/app_colors.dart';
import '../../storage/hive_storage.dart';
import '../../widgets/common/app_logo.dart';
import '../settings/providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final l10n = ref.watch(appStringsProvider);
    final theme = Theme.of(context);
    final profile = HiveStorage.getUserProfile();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Card
          if (profile != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.primary.withOpacity(0.15),
                      child: const Icon(Icons.person, color: AppColors.primary, size: 32),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${profile.weightKg.toStringAsFixed(0)} kg • ${profile.heightCm.toStringAsFixed(0)} cm • ${profile.age} yrs',
                      style: theme.textTheme.bodyMedium,
                    ),
                    Text(
                      'BMI: ${profile.bmi.toStringAsFixed(1)} (${profile.bmiCategory})',
                      style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.edit, size: 16),
                      label: Text(l10n.updateProfile),
                      onPressed: () => context.go('/onboarding'),
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 16),

          // Theme
          Card(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.palette_outlined,
                  title: l10n.theme,
                  trailing: DropdownButton<ThemeMode>(
                    value: settings.themeMode,
                    underline: const SizedBox(),
                    items: [
                      DropdownMenuItem(value: ThemeMode.system, child: Text(l10n.systemDefault)),
                      DropdownMenuItem(value: ThemeMode.light, child: Text(l10n.lightMode)),
                      DropdownMenuItem(value: ThemeMode.dark, child: Text(l10n.darkMode)),
                    ],
                    onChanged: (mode) {
                      if (mode != null) ref.read(settingsProvider.notifier).setThemeMode(mode);
                    },
                  ),
                ),
                const Divider(height: 1),
                _SettingsTile(
                  icon: Icons.language,
                  title: l10n.languageLabel,
                  trailing: DropdownButton<String>(
                    value: settings.language,
                    underline: const SizedBox(),
                    items: [
                      DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                      DropdownMenuItem(value: 'bn', child: Text(l10n.bengali)),
                    ],
                    onChanged: (lang) {
                      if (lang != null) ref.read(settingsProvider.notifier).setLanguage(lang);
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Data Management
          Card(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.cleaning_services_outlined,
                  title: l10n.clearCache,
                  onTap: () async {
                    await HiveStorage.clearCache();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Cache cleared'), backgroundColor: AppColors.primary),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                _SettingsTile(
                  icon: Icons.delete_outline,
                  title: l10n.resetData,
                  titleColor: Colors.red,
                  onTap: () => _showResetDialog(context, ref, l10n),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // About
          Card(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.info_outline,
                  title: l10n.about,
                  onTap: () => _showAboutDialog(context, l10n),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // App Logo
          const Center(child: AppLogo(size: 48, showTagline: true)),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '${l10n.version} 1.0.0',
              style: theme.textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  void _showResetDialog(BuildContext context, WidgetRef ref, AppStrings l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.resetData),
        content: const Text('This will delete all your data permanently. Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await HiveStorage.resetAllData();
              if (context.mounted) context.go('/onboarding');
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.resetData),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context, AppStrings l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AboutDialog(
        applicationName: l10n.appName,
        applicationVersion: '1.0.0',
        applicationLegalese: '© 2026 Infinity Health Tracker\n${l10n.tagline}',
        children: [
          const SizedBox(height: 16),
          const Text('A bilingual (English + Bengali) AI nutrition tracking app.\nFully offline-first. No data leaves your device.'),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? titleColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: titleColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right, size: 20) : null),
      onTap: onTap,
    );
  }
}
