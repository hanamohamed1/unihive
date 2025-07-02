import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/Home/presentation/screens/home_screen.dart';
import 'package:unihive/features/auth/cubit/login_rcode_cubit.dart';
import 'package:unihive/features/settings/cubit/theme_cubit.dart'; // Import ThemeCubit
import 'package:unihive/core/utils/app_theme.dart'; // Import AppTheme

class ResetPage extends StatelessWidget {
  const ResetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ResetCodeCubit(),
      // Use BlocBuilder for ThemeCubit to get isDarkMode
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          // You might want a loading state for the theme as well, similar to LoginScreen
          if (themeState.isLoading) {
            return Scaffold(
              backgroundColor: AppTheme.backgroundColor,
              body: Center(
                child: CircularProgressIndicator(color: AppTheme.primaryBlue),
              ),
            );
          }
          final isDarkMode = themeState.isDarkMode;
          return ResetCodeForm(isDarkMode: isDarkMode);
        },
      ),
    );
  }
}

class ResetCodeForm extends StatelessWidget {
  final bool isDarkMode; // Add isDarkMode parameter

  const ResetCodeForm({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResetCodeCubit>();

    Widget buildTextField(int index) {
      return SizedBox(
        width: 50,
        child: TextFormField(
          maxLength: 1,
          keyboardType: TextInputType.number,
          onChanged: (value) => cubit.updateDigit(index, value),
          textAlign: TextAlign.center, // Center the text within the field
          style: TextStyle(
            color:
                isDarkMode ? AppTheme.darkTextPrimary : const Color(0xFF103054),
          ),
          decoration: InputDecoration(
            counter: const Offstage(),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: isDarkMode
                      ? AppTheme.darkPrimaryBlue
                      : const Color(0xFF103054),
                  width: 2.5),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              // Add focused border for dark mode
              borderSide: BorderSide(
                  color: isDarkMode
                      ? AppTheme.darkPrimaryBlue
                      : const Color.fromRGBO(255, 220, 150, 1),
                  width: 2.5),
              borderRadius: BorderRadius.circular(10),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            filled: true, // Make sure it's filled to see background color
            fillColor: isDarkMode
                ? AppTheme.darkCard
                : Colors.white, // Background color for text field
          ),
        ),
      );
    }

    return Container(
      // Wrap Scaffold with Container for gradient
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.5, 1],
          colors: isDarkMode
              ? [
                  Colors.transparent,
                  AppTheme.darkBackground.withOpacity(
                      0.8), // Corrected .withValues to .withOpacity
                ]
              : [Colors.white, const Color.fromRGBO(50, 100, 150, 0.8)],
          tileMode: TileMode.repeated,
        ),
      ),
      child: Scaffold(
        backgroundColor:
            Colors.transparent, // Make Scaffold background transparent
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios,
                size: 50,
                color: isDarkMode
                    ? AppTheme.darkPrimaryBlue
                    : const Color(0xFF103054)),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment
                .start, // Align content to start for better layout
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                    end: 100.0, start: 0.0), // Removed 40.0 start padding
                child: Text(
                  'Check your email',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: isDarkMode
                        ? AppTheme.darkTextPrimary
                        : const Color(0xFF103054),
                  ),
                ),
              ),
              const SizedBox(height: 100.0),
              Text(
                // Removed Align and made it Text directly as crossAxisAlignment handles it
                'Enter 5 digit of code',
                style: TextStyle(
                    color: isDarkMode
                        ? AppTheme.darkTextSecondary
                        : const Color(0xFF103054)),
              ),
              const SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, buildTextField),
              ),
              const Spacer(), // Use Spacer to push the button to the bottom
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  color: isDarkMode
                      ? AppTheme.darkPrimaryBlue
                      : const Color(0xFF103054),
                ),
                width: double.infinity,
                child: MaterialButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScreen()),
                  ),
                  height: 53.0,
                  child: const Text(
                    'Reset',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20.0), // Add some bottom padding
            ],
          ),
        ),
      ),
    );
  }
}
