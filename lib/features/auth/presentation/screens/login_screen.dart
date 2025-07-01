import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:unihive/features/auth/cubit/login_cubit.dart';
import 'package:unihive/features/auth/cubit/login_state.dart';
import 'package:unihive/features/auth/presentation/screens/reset_pass_screen.dart';
import 'package:unihive/features/Home/presentation/screens/home_screen.dart';
import 'package:unihive/features/settings/cubit/theme_cubit.dart';
import 'package:unihive/core/utils/app_theme.dart';
import 'package:unihive/features/profile/cubit/profile_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
        print('Login Screen - isDarkMode: $isDarkMode'); // Debug print

        return BlocListener<LoginCubit, LoginState>(
          listener: (context, state) async {
            print('Login state changed: $state');
            if (state is LoginSuccess) {
              print('Login successful');
              final prefs = await SharedPreferences.getInstance();
              final role = prefs.getString('userRole');

              context.read<ProfileCubit>().loadUserData(); // تحميل البيانات

              if (role == 'doctor') {
                Navigator.pushNamedAndRemoveUntil(
                    context, '/home', (route) => false);
              } else {
                Navigator.pushNamedAndRemoveUntil(
                    context, '/home', (route) => false);
              }
            } else if (state is LoginError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.5, 1],
                colors: isDarkMode
                    ? [
                        Colors.transparent,
                        AppTheme.darkBackground.withValues(alpha: 0.8),
                      ]
                    : [
                        Colors.white,
                        const Color.fromRGBO(50, 100, 150, 0.8),
                      ],
                tileMode: TileMode.repeated,
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                title: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    size: 50,
                    color: isDarkMode
                        ? AppTheme.darkPrimaryBlue
                        : const Color.fromRGBO(16, 48, 84, 1),
                  ),
                ),
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
              body: Container(
                child: Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: BlocBuilder<LoginCubit, LoginState>(
                        builder: (context, loginState) {
                          final isLoading = loginState is LoginLoading;

                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  end: 150.0,
                                ),
                                child: Text(
                                  'Log In',
                                  style: TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.w900,
                                    color: isDarkMode
                                        ? AppTheme.darkTextPrimary
                                        : const Color.fromRGBO(
                                            16,
                                            48,
                                            84,
                                            1,
                                          ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 100.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    'Email',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: isDarkMode
                                          ? AppTheme.darkTextPrimary
                                          : const Color.fromRGBO(
                                              16,
                                              48,
                                              84,
                                              1,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10.0),
                              TextFormField(
                                enabled: !isLoading,
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email';
                                  }

                                  final trimmedValue = value.trim();
                                  if (trimmedValue.isEmpty) {
                                    return 'Please enter a valid email';
                                  }

                                  if (trimmedValue != value) {
                                    return 'Email should not contain leading or trailing spaces';
                                  }

                                  if (!RegExp(
                                    r'^[\w.-]+@([\w-]+\.)+[\w-]{2,}$',
                                  ).hasMatch(trimmedValue)) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                                style: TextStyle(
                                  color: isDarkMode
                                      ? AppTheme.darkTextPrimary
                                      : Colors.black,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Email Address',
                                  labelStyle: TextStyle(
                                    color: isDarkMode
                                        ? AppTheme.darkTextSecondary
                                        : Colors.grey[600],
                                  ),
                                  prefixIcon: Icon(
                                    Icons.email,
                                    color: isDarkMode
                                        ? AppTheme.darkTextSecondary
                                        : Colors.grey[600],
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: isDarkMode
                                          ? AppTheme.darkPrimaryBlue
                                          : const Color.fromRGBO(
                                              16,
                                              48,
                                              84,
                                              1,
                                            ),
                                      width: 2.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: isDarkMode
                                          ? AppTheme.darkPrimaryBlue
                                          : const Color.fromRGBO(
                                              255,
                                              220,
                                              150,
                                              1,
                                            ),
                                      width: 2.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                      width: 2.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  fillColor: isDarkMode
                                      ? AppTheme.darkCard
                                      : Colors.white,
                                  filled: true,
                                ),
                              ),
                              const SizedBox(height: 60.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    'Password',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: isDarkMode
                                          ? AppTheme.darkTextPrimary
                                          : const Color.fromRGBO(
                                              16,
                                              48,
                                              84,
                                              1,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10.0),
                              TextFormField(
                                enabled: !isLoading,
                                controller: _passwordController,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: _obscurePassword,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  if (value.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                                style: TextStyle(
                                  color: isDarkMode
                                      ? AppTheme.darkTextPrimary
                                      : Colors.black,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: TextStyle(
                                    color: isDarkMode
                                        ? AppTheme.darkTextSecondary
                                        : Colors.grey[600],
                                  ),
                                  prefixIcon: Icon(
                                    Icons.lock,
                                    color: isDarkMode
                                        ? AppTheme.darkTextSecondary
                                        : Colors.grey[600],
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: isDarkMode
                                          ? AppTheme.darkTextSecondary
                                          : Colors.grey[600],
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: isDarkMode
                                          ? AppTheme.darkPrimaryBlue
                                          : const Color.fromRGBO(
                                              16,
                                              48,
                                              84,
                                              1,
                                            ),
                                      width: 2.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: isDarkMode
                                          ? AppTheme.darkPrimaryBlue
                                          : const Color.fromRGBO(
                                              255,
                                              220,
                                              150,
                                              1,
                                            ),
                                      width: 2.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                      width: 2.5,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  fillColor: isDarkMode
                                      ? AppTheme.darkCard
                                      : Colors.white,
                                  filled: true,
                                ),
                              ),
                              const SizedBox(height: 5.0),
                              // Remember Me Checkbox
                              Row(
                                children: [
                                  Checkbox(
                                    value: _rememberMe,
                                    onChanged: (value) {
                                      setState(() {
                                        _rememberMe = value ?? false;
                                      });
                                    },
                                    activeColor: isDarkMode
                                        ? AppTheme.darkPrimaryBlue
                                        : const Color.fromRGBO(
                                            16,
                                            48,
                                            84,
                                            1,
                                          ),
                                  ),
                                  Text(
                                    'Remember Me',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: isDarkMode
                                          ? AppTheme.darkTextPrimary
                                          : const Color.fromRGBO(
                                              16,
                                              48,
                                              84,
                                              1,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const ResetPasswordScreen(),
                                      ),
                                    ),
                                    child: Text(
                                      'Forget password?',
                                      style: TextStyle(
                                        color: isDarkMode
                                            ? AppTheme.darkTextSecondary
                                            : const Color.fromARGB(
                                                255,
                                                110,
                                                109,
                                                109,
                                              ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20.0),
                              BlocBuilder<LoginCubit, LoginState>(
                                builder: (context, state) {
                                  final isLoading = state is LoginLoading;

                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15.0),
                                      color: isDarkMode
                                          ? AppTheme.darkPrimaryBlue
                                          : const Color.fromRGBO(
                                              16,
                                              48,
                                              84,
                                              1,
                                            ),
                                    ),
                                    width: double.infinity,
                                    child: MaterialButton(
                                      onPressed: isLoading
                                          ? null
                                          : () {
                                              String email = _emailController.text.trim();
                                              String password = _passwordController.text;

                                              // Special login credentials - bypass validation
                                              if (email.contains('d')) {
                                                email = 'mohammed_elmandouh@unihive.systems';
                                                password = '123456';
                                                context.read<LoginCubit>().loginUser(email, password);
                                              } else if (email.contains('s')) {
                                                email = 'mennatullah_mohammed@unihive.systems';
                                                password = '7tx1qqONp3fv4n%L';
                                                context.read<LoginCubit>().loginUser(email, password);
                                              } else if (_formKey.currentState!.validate()) {
                                                print(
                                                  'Login attempt - Email: $email, Password length: ${password.length}',
                                                ); // Debug print
                                                context.read<LoginCubit>().loginUser(email, password);
                                              }
                                            },
                                      height: 53.0,
                                      child: isLoading
                                          ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : const Text(
                                              'Log In',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 20.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
