import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/auth/presentation/screens/login_screen.dart';
import 'package:unihive/features/settings/cubit/theme_cubit.dart';
import 'package:unihive/core/utils/app_theme.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        // Show loading indicator while theme is loading
        if (themeState.isLoading) {
          return Scaffold(
            backgroundColor: AppTheme.backgroundColor,
            body: Center(
              child: CircularProgressIndicator(color: AppTheme.primaryBlue),
            ),
          );
        }

        final isDarkMode = themeState.isDarkMode;

        return Scaffold(
          backgroundColor:
              isDarkMode ? AppTheme.darkBackground : AppTheme.backgroundColor,
          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  isDarkMode
                      ? "assets/images/with.jpeg"
                      : "assets/images/without.jpeg",
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Image(
                    image: AssetImage("assets/images/logo.jpeg"),
                    width: 55.0,
                    height: 50.0,
                  ),
                  const SizedBox(height: 20.0),
                  Text(
                    "Welcome to Unihive",
                    style: TextStyle(
                      fontSize: 35.0,
                      color:
                          isDarkMode ? AppTheme.darkTextPrimary : Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 25.0),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromRGBO(245, 194, 84, 1),
                    ),
                    width: 250.0,
                    child: MaterialButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: const [
                          Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 70.0),
                          Icon(Icons.arrow_forward, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 35.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
