// screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/core/utils/app_theme.dart';
import 'package:unihive/features/settings/cubit/settings_cubit.dart';
import 'package:unihive/features/settings/cubit/theme_cubit.dart';
import 'package:unihive/features/settings/presentation/screens/about_us_screen.dart';
import 'package:unihive/features/settings/presentation/screens/lang.dart';
import 'package:unihive/features/settings/presentation/screens/logout.dart';
import 'package:unihive/features/settings/presentation/widgets/setting_header.dart';
import 'package:unihive/features/settings/presentation/widgets/setting_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDarkMode ? AppTheme.darkBackground : AppTheme.backgroundColor,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors:
                  isDarkMode
                      ? [
                        AppTheme.darkBackground,
                        AppTheme.darkBackground.withOpacity(0.95),
                        AppTheme.darkCard.withOpacity(0.9),
                      ]
                      : [
                        AppTheme.backgroundColor,
                        AppTheme.backgroundColor.withOpacity(0.95),
                        Colors.white.withOpacity(0.9),
                      ],
            ),
          ),
          child: Column(
            children: [
              const SettingsHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildNotificationsCard(context),
                      const SizedBox(height: 16),
                      _buildLanguageCard(context),
                      const SizedBox(height: 16),
                      _buildDarkModeCard(context),
                      // const SizedBox(height: 16),
                      // _buildBiometricCard(context),
                      // const SizedBox(height: 16),
                      // _buildAutoBackupCard(context),
                      const SizedBox(height: 16),
                      _buildSoundCard(context),
                      const SizedBox(height: 16),
                      _buildAboutCard(context),
                      // const SizedBox(height: 16),
                      // _buildResetCard(context),
                      const SizedBox(height: 16),
                      _buildLogoutCard(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationsCard(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return SettingCard(
          index: 0,
          icon: Icons.notifications_outlined,
          title: 'Notifications',
          subtitle: 'Receive push notifications',
          trailing: Switch.adaptive(
            value: state.notificationsEnabled,
            onChanged: (value) {
              context.read<SettingsCubit>().toggleNotifications(value);
            },
            activeColor:
                isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue,
          ),
        );
      },
    );
  }

  Widget _buildLanguageCard(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return SettingCard(
          index: 1,
          icon: Icons.language_outlined,
          title: 'Language',
          subtitle: 'Choose your preferred language',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.selectedLanguage,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color:
                      isDarkMode
                          ? AppTheme.darkTextSecondary
                          : AppTheme.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color:
                    isDarkMode
                        ? AppTheme.darkTextSecondary
                        : AppTheme.textSecondary,
              ),
            ],
          ),
          onTap: () => LanguageDialog.show(context),
        );
      },
    );
  }

  Widget _buildDarkModeCard(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return SettingCard(
          index: 2,
          icon: themeState.isDarkMode ? Icons.dark_mode : Icons.light_mode,
          title: 'Dark Mode',
          subtitle: 'Switch between light and dark theme',
          trailing: Switch.adaptive(
            value: themeState.isDarkMode,
            onChanged: (value) {
              context.read<ThemeCubit>().setThemeMode(value);
            },
            activeColor:
                isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue,
          ),
        );
      },
    );
  }

  // Widget _buildBiometricCard(BuildContext context) {
  //   return BlocBuilder<SettingsCubit, SettingsState>(
  //     builder: (context, state) {
  //       final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  //       return SettingCard(
  //         index: 3,
  //         icon: Icons.fingerprint,
  //         title: 'Biometric Login',
  //         subtitle: 'Use fingerprint or face ID',
  //         trailing: Switch.adaptive(
  //           value: state.isBiometricEnabled,
  //           onChanged: (value) {
  //             context.read<SettingsCubit>().toggleBiometric(value);
  //           },
  //           activeColor:
  //               isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue,
  //         ),
  //       );
  //     },
  //   );
  // }

  // Widget _buildAutoBackupCard(BuildContext context) {
  //   return BlocBuilder<SettingsCubit, SettingsState>(
  //     builder: (context, state) {
  //       final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  //       return SettingCard(
  //         index: 4,
  //         icon: Icons.backup,
  //         title: 'Auto Backup',
  //         subtitle: 'Automatically backup your data',
  //         trailing: Switch.adaptive(
  //           value: state.isAutoBackupEnabled,
  //           onChanged: (value) {
  //             context.read<SettingsCubit>().toggleAutoBackup(value);
  //           },
  //           activeColor:
  //               isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue,
  //         ),
  //       );
  //     },
  //   );
  // }

  // Widget _buildFontSizeCard(BuildContext context) {
  //   return BlocBuilder<SettingsCubit, SettingsState>(
  //     builder: (context, state) {
  //       final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  //       return SettingCard(
  //         index: 5,
  //         icon: Icons.text_fields,
  //         title: 'Font Size',
  //         subtitle: 'Adjust text size',
  //         trailing: Row(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text(
  //               state.fontSize,
  //               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
  //                 color:
  //                     isDarkMode
  //                         ? AppTheme.darkTextSecondary
  //                         : AppTheme.textSecondary,
  //               ),
  //             ),
  //             const SizedBox(width: 8),
  //             Icon(
  //               Icons.arrow_forward_ios,
  //               size: 16,
  //               color:
  //                   isDarkMode
  //                       ? AppTheme.darkTextSecondary
  //                       : AppTheme.textSecondary,
  //             ),
  //           ],
  //         ),
  //         onTap: () => _showFontSizeDialog(context),
  //       );
  //     },
  //   );
  // }

  Widget _buildSoundCard(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return SettingCard(
          index: 6,
          icon: Icons.volume_up,
          title: 'Sound',
          subtitle: 'Enable app sounds',
          trailing: Switch.adaptive(
            value: state.isSoundEnabled,
            onChanged: (value) {
              context.read<SettingsCubit>().toggleSound(value);
            },
            activeColor:
                isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue,
          ),
        );
      },
    );
  }

  Widget _buildAboutCard(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SettingCard(
      index: 7,
      icon: Icons.info_outline,
      title: 'About us',
      subtitle: 'Learn more about our app',
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: isDarkMode ? AppTheme.darkTextSecondary : AppTheme.textSecondary,
      ),
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AboutUs()),
          ),
    );
  }

  // Widget _buildResetCard(BuildContext context) {
  //   final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  //   return SettingCard(
  //     index: 8,
  //     icon: Icons.restore,
  //     title: 'Reset to Defaults',
  //     subtitle: 'Restore default settings',
  //     trailing: Icon(
  //       Icons.arrow_forward_ios,
  //       size: 16,
  //       color: Colors.orange.withOpacity(0.8),
  //     ),
  //     titleColor: Colors.orange.withOpacity(0.8),
  //     onTap: () => _showResetDialog(context),
  //   );
  // }

  Widget _buildLogoutCard(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SettingCard(
      index: 9,
      icon: Icons.logout,
      title: 'Logout',
      subtitle: 'Sign out of your account',
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.red.withOpacity(0.8),
      ),
      titleColor: Colors.red.withOpacity(0.8),
      onTap: () => LogoutDialog.show(context),
    );
  }

  void _showFontSizeDialog(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final fontSizeOptions = ['Small', 'Medium', 'Large', 'Extra Large'];

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: isDarkMode ? AppTheme.darkCard : AppTheme.card,
            title: Text(
              'Select Font Size',
              style: TextStyle(
                color:
                    isDarkMode
                        ? AppTheme.darkTextPrimary
                        : AppTheme.textPrimary,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children:
                  fontSizeOptions.map((size) {
                    return ListTile(
                      title: Text(
                        size,
                        style: TextStyle(
                          color:
                              isDarkMode
                                  ? AppTheme.darkTextPrimary
                                  : AppTheme.textPrimary,
                        ),
                      ),
                      trailing: BlocBuilder<SettingsCubit, SettingsState>(
                        builder: (context, state) {
                          return state.fontSize == size
                              ? Icon(
                                Icons.check,
                                color:
                                    isDarkMode
                                        ? AppTheme.darkPrimaryBlue
                                        : AppTheme.primaryBlue,
                              )
                              : const SizedBox.shrink();
                        },
                      ),
                      onTap: () {
                        context.read<SettingsCubit>().changeFontSize(size);
                        Navigator.pop(context);
                      },
                    );
                  }).toList(),
            ),
          ),
    );
  }

  // void _showResetDialog(BuildContext context) {
  //   final isDarkMode = Theme.of(context).brightness == Brightness.dark;

  //   showDialog(
  //     context: context,
  //     builder:
  //         (context) => AlertDialog(
  //           backgroundColor: isDarkMode ? AppTheme.darkCard : AppTheme.card,
  //           title: Text(
  //             'Reset Settings',
  //             style: TextStyle(
  //               color:
  //                   isDarkMode
  //                       ? AppTheme.darkTextPrimary
  //                       : AppTheme.textPrimary,
  //             ),
  //           ),
  //           content: Text(
  //             'Are you sure you want to reset all settings to default values?',
  //             style: TextStyle(
  //               color:
  //                   isDarkMode
  //                       ? AppTheme.darkTextSecondary
  //                       : AppTheme.textSecondary,
  //             ),
  //           ),
  //           actions: [
  //             TextButton(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text(
  //                 'Cancel',
  //                 style: TextStyle(
  //                   color:
  //                       isDarkMode
  //                           ? AppTheme.darkTextSecondary
  //                           : AppTheme.textSecondary,
  //                 ),
  //               ),
  //             ),
  //             TextButton(
  //               onPressed: () {
  //                 context.read<SettingsCubit>().resetToDefaults();
  //                 Navigator.pop(context);
  //                 ScaffoldMessenger.of(context).showSnackBar(
  //                   const SnackBar(
  //                     content: Text('Settings reset to defaults'),
  //                     backgroundColor: Colors.green,
  //                   ),
  //                 );
  //               },
  //               child: Text('Reset', style: TextStyle(color: Colors.red)),
  //             ),
  //           ],
  //         ),
  //   );
  // }
}
