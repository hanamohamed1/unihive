// lib/cubit/settings_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Settings State
class SettingsState {
  final bool notificationsEnabled;
  final String selectedLanguage;
  final bool isBiometricEnabled;
  final bool isAutoBackupEnabled;
  final String fontSize;
  final bool isSoundEnabled;

  const SettingsState({
    this.notificationsEnabled = true,
    this.selectedLanguage = 'English',
    this.isBiometricEnabled = false,
    this.isAutoBackupEnabled = true,
    this.fontSize = 'Medium',
    this.isSoundEnabled = true,
  });

  SettingsState copyWith({
    bool? notificationsEnabled,
    String? selectedLanguage,
    bool? isBiometricEnabled,
    bool? isAutoBackupEnabled,
    String? fontSize,
    bool? isSoundEnabled,
  }) {
    return SettingsState(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      isAutoBackupEnabled: isAutoBackupEnabled ?? this.isAutoBackupEnabled,
      fontSize: fontSize ?? this.fontSize,
      isSoundEnabled: isSoundEnabled ?? this.isSoundEnabled,
    );
  }
}

// Settings Cubit
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState()) {
    _loadSettings();
  }

  // Load settings from local storage
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final notificationsEnabled =
          prefs.getBool('notificationsEnabled') ?? true;
      final selectedLanguage = prefs.getString('selectedLanguage') ?? 'English';
      final isBiometricEnabled = prefs.getBool('isBiometricEnabled') ?? false;
      final isAutoBackupEnabled = prefs.getBool('isAutoBackupEnabled') ?? true;
      final fontSize = prefs.getString('fontSize') ?? 'Medium';
      final isSoundEnabled = prefs.getBool('isSoundEnabled') ?? true;

      emit(
        SettingsState(
          notificationsEnabled: notificationsEnabled,
          selectedLanguage: selectedLanguage,
          isBiometricEnabled: isBiometricEnabled,
          isAutoBackupEnabled: isAutoBackupEnabled,
          fontSize: fontSize,
          isSoundEnabled: isSoundEnabled,
        ),
      );
    } catch (e) {
      print('Error loading settings: $e');
    }
  }

  // Save settings to local storage
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setBool('notificationsEnabled', state.notificationsEnabled);
      await prefs.setString('selectedLanguage', state.selectedLanguage);
      await prefs.setBool('isBiometricEnabled', state.isBiometricEnabled);
      await prefs.setBool('isAutoBackupEnabled', state.isAutoBackupEnabled);
      await prefs.setString('fontSize', state.fontSize);
      await prefs.setBool('isSoundEnabled', state.isSoundEnabled);
    } catch (e) {
      print('Error saving settings: $e');
    }
  }

  void toggleNotifications(bool value) async {
    emit(state.copyWith(notificationsEnabled: value));
    await _saveSettings();
  }

  void changeLanguage(String language) async {
    emit(state.copyWith(selectedLanguage: language));
    await _saveSettings();
  }

  void toggleBiometric(bool value) async {
    emit(state.copyWith(isBiometricEnabled: value));
    await _saveSettings();
  }

  void toggleAutoBackup(bool value) async {
    emit(state.copyWith(isAutoBackupEnabled: value));
    await _saveSettings();
  }

  void changeFontSize(String fontSize) async {
    emit(state.copyWith(fontSize: fontSize));
    await _saveSettings();
  }

  void toggleSound(bool value) async {
    emit(state.copyWith(isSoundEnabled: value));
    await _saveSettings();
  }

  void resetToDefaults() async {
    emit(const SettingsState());
    await _saveSettings();
  }

  void logout() async {
    try {
      // Clear all local data
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // Reset to default settings
      emit(const SettingsState());

      print('Logged out successfully - all data cleared');
    } catch (e) {
      print('Error during logout: $e');
    }
  }
}
