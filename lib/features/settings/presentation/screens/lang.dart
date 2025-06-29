// dialogs/language_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/core/utils/app_theme.dart';
import 'package:unihive/features/settings/cubit/settings_cubit.dart';

class LanguageDialog {
  static void show(BuildContext context) {
    final languages = [
      {'code': 'en', 'name': 'English', 'native': 'English'},
      {'code': 'ar', 'name': 'Arabic', 'native': 'العربية'},
    ];

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Select Language',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color:
                            isDarkMode
                                ? AppTheme.darkTextPrimary
                                : AppTheme.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color:
                            isDarkMode
                                ? AppTheme.darkTextSecondary
                                : AppTheme.textSecondary,
                      ),
                      onPressed: () => Navigator.of(dialogContext).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ...languages.map((language) {
                  return BlocBuilder<SettingsCubit, SettingsState>(
                    builder: (context, state) {
                      final isSelected =
                          state.selectedLanguage == language['name'];
                      return InkWell(
                        onTap: () {
                          context.read<SettingsCubit>().changeLanguage(
                            language['name']!,
                          );
                          Navigator.of(dialogContext).pop();
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? (isDarkMode
                                        ? AppTheme.darkPrimaryBlue.withOpacity(
                                          0.1,
                                        )
                                        : AppTheme.primaryBlue.withOpacity(0.1))
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color:
                                        isSelected
                                            ? (isDarkMode
                                                ? AppTheme.darkPrimaryBlue
                                                : AppTheme.primaryBlue)
                                            : (isDarkMode
                                                ? AppTheme.darkTextSecondary
                                                : AppTheme.textSecondary),
                                    width: 2,
                                  ),
                                ),
                                child:
                                    isSelected
                                        ? Center(
                                          child: Container(
                                            width: 12,
                                            height: 12,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color:
                                                  isDarkMode
                                                      ? AppTheme.darkPrimaryBlue
                                                      : AppTheme.primaryBlue,
                                            ),
                                          ),
                                        )
                                        : null,
                              ),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    language['native']!,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge?.copyWith(
                                      color:
                                          isDarkMode
                                              ? AppTheme.darkTextPrimary
                                              : AppTheme.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    language['name']!,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium?.copyWith(
                                      color:
                                          isDarkMode
                                              ? AppTheme.darkTextSecondary
                                              : AppTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }
}
