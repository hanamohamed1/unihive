// dialogs/logout_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/core/utils/app_theme.dart';
import 'package:unihive/features/settings/cubit/settings_cubit.dart';
import 'package:unihive/features/auth/presentation/screens/splash_screen.dart';
import 'package:unihive/features/profile/cubit/profile_cubit.dart';

class LogoutDialog {
  static void show(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDarkMode ? AppTheme.darkCard : AppTheme.cardColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Logout',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color:
                        isDarkMode
                            ? AppTheme.darkTextPrimary
                            : AppTheme.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Are you sure you want to logout?',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color:
                        isDarkMode
                            ? AppTheme.darkTextSecondary
                            : AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        foregroundColor:
                            isDarkMode
                                ? AppTheme.darkTextSecondary
                                : AppTheme.textSecondary,
                      ),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () async {
                        // Clear profile data
                       // await context.read<ProfileCubit>().clearProfileData();

                        // Call logout method from settings cubit
                        context.read<SettingsCubit>().logout();

                        // Close the dialog
                        Navigator.of(context).pop();

                        // Show success message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Logged out successfully!'),
                            backgroundColor:
                                isDarkMode
                                    ? AppTheme.darkPrimaryBlue
                                    : AppTheme.primaryBlue,
                          ),
                        );

                        // Navigate to splash screen and clear navigation stack
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const SplashScreen(),
                          ),
                          (route) => false, // This removes all previous routes
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red.withOpacity(0.8),
                      ),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
