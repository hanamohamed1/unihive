import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Theme State
class ThemeState {
  final bool isDarkMode;
  final bool isLoading;

  const ThemeState({
    this.isDarkMode = false,
    this.isLoading = true,
  });

  ThemeState copyWith({
    bool? isDarkMode,
    bool? isLoading,
  }) {
    return ThemeState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// Theme Cubit
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState()) {
    _loadThemePreference();
  }

  // Load theme preference from SharedPreferences
  Future<void> _loadThemePreference() async {
    try {
      print('Loading theme preference...');
      final prefs = await SharedPreferences.getInstance();
      final isDarkMode = prefs.getBool('isDarkMode') ?? false;
      
      print('Loaded theme preference: isDarkMode = $isDarkMode');
      emit(ThemeState(isDarkMode: isDarkMode, isLoading: false));
    } catch (e) {
      print('Error loading theme preference: $e');
      emit(const ThemeState(isDarkMode: false, isLoading: false));
    }
  }

  // Save theme preference to SharedPreferences
  Future<void> _saveThemePreference() async {
    try {
      print('Saving theme preference: isDarkMode = ${state.isDarkMode}');
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', state.isDarkMode);
      print('Theme preference saved successfully');
    } catch (e) {
      print('Error saving theme preference: $e');
    }
  }

  // Toggle between light and dark mode
  void toggleTheme() async {
    final newDarkMode = !state.isDarkMode;
    print('Toggling theme from ${state.isDarkMode} to $newDarkMode');
    emit(state.copyWith(isDarkMode: newDarkMode));
    await _saveThemePreference();
  }

  // Set specific theme mode
  void setThemeMode(bool isDarkMode) async {
    print('Setting theme mode to: $isDarkMode');
    emit(state.copyWith(isDarkMode: isDarkMode));
    await _saveThemePreference();
  }

  // Get current theme mode
  bool get isDarkMode => state.isDarkMode;
  
  // Check if theme is still loading
  bool get isLoading => state.isLoading;
}
