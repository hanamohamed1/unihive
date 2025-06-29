import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/auth/presentation/screens/login_rcode_screen.dart';
import 'package:unihive/features/settings/cubit/theme_cubit.dart';
import 'package:unihive/core/utils/app_theme.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        final isDarkMode = themeState.isDarkMode;

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.5, 1],
              colors:
                  isDarkMode
                      ? [
                        Colors.transparent,
                        AppTheme.darkBackground.withValues(alpha: 0.8),
                      ]
                      : [Colors.white, const Color.fromRGBO(50, 100, 150, 0.8)],
              tileMode: TileMode.repeated,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 50,
                  color:
                      isDarkMode
                          ? AppTheme.darkPrimaryBlue
                          : const Color.fromRGBO(16, 48, 84, 1),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: 100.0,
                      start: 40.0,
                    ),
                    child: Text(
                      'Reset Password',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color:
                            isDarkMode
                                ? AppTheme.darkTextPrimary
                                : const Color.fromRGBO(16, 48, 84, 1),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Enter your email',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color:
                              isDarkMode
                                  ? AppTheme.darkTextPrimary
                                  : const Color.fromRGBO(16, 48, 84, 1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(
                      color:
                          isDarkMode ? AppTheme.darkTextPrimary : Colors.black,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Email Address',
                      labelStyle: TextStyle(
                        color:
                            isDarkMode
                                ? AppTheme.darkTextSecondary
                                : Colors.grey[600],
                      ),
                      prefixIcon: Icon(
                        Icons.email,
                        color:
                            isDarkMode
                                ? AppTheme.darkTextSecondary
                                : Colors.grey[600],
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              isDarkMode
                                  ? AppTheme.darkPrimaryBlue
                                  : const Color.fromRGBO(16, 48, 84, 1),
                          width: 2.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              isDarkMode
                                  ? AppTheme.darkPrimaryBlue
                                  : const Color.fromRGBO(255, 220, 150, 1),
                          width: 2.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      fillColor: isDarkMode ? AppTheme.darkCard : Colors.white,
                      filled: true,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      color:
                          isDarkMode
                              ? AppTheme.darkPrimaryBlue
                              : const Color.fromRGBO(16, 48, 84, 1),
                    ),
                    width: double.infinity,
                    child: MaterialButton(
                      onPressed:
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ResetPage()),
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
                  const SizedBox(height: 20.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
