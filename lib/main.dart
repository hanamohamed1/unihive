import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:unihive/features/auth/cubit/auth_cubit.dart';
import 'package:unihive/features/profile/presentation/screens/profile_screen.dart';
import 'firebase_options.dart';
import 'package:unihive/features/Home/presentation/screens/home_screen.dart';
import 'package:unihive/core/utils/app_theme.dart';
import 'package:unihive/features/auth/presentation/screens/splash_screen.dart';
import 'package:unihive/features/auth/cubit/login_cubit.dart';
import 'package:unihive/features/chat/presentation/screens/for%20doctors/chat_groups_list_screen.dart';
import 'package:unihive/features/chat/presentation/screens/for%20doctors/create_group_screen.dart';
import 'package:unihive/features/chat/presentation/screens/for%20doctors/chat_groups_list_screen.dart';
import 'package:unihive/features/chat/presentation/screens/for%20students/student_chat_groups_list_screen.dart';
import 'package:unihive/features/library/presentation/screens/for%20doctors/book_details_d_screen.dart';
import 'package:unihive/features/library/presentation/screens/for%20doctors/home_library_d_screen.dart';
import 'package:unihive/features/library/presentation/screens/for%20doctors/materials_doctors_screens.dart';
import 'package:unihive/features/library/presentation/screens/for%20students/book_details_s_screen.dart';
import 'package:unihive/features/library/presentation/screens/for%20doctors/exams_doctors_screen.dart';
import 'package:unihive/features/library/presentation/screens/for%20students/exams_student_screen.dart';
import 'package:unihive/features/library/presentation/screens/for%20students/home_library_s_screen.dart';
import 'package:unihive/features/profile/cubit/profile_cubit.dart';
import 'package:unihive/features/settings/cubit/settings_cubit.dart';
import 'package:unihive/features/settings/cubit/theme_cubit.dart';
import 'package:unihive/features/settings/presentation/screens/about_us_screen.dart';
import 'package:unihive/features/settings/presentation/screens/settings_screen.dart';
import 'package:unihive/features/sheets/cubit/sheet_cubit.dart';
import 'package:unihive/features/notifications/cubit/notifications_cubit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unihive/features/sheets/presentation/screens/for%20student/sheet_screen.dart';
import 'package:unihive/features/library/cubit/library_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase with error handling
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    runApp(const MyApp());
  } catch (e) {
    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Text('Failed to initialize Firebase: $e'),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProfileCubit()),
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => SheetCubit()),
        BlocProvider(create: (_) => NotificationCubit()),
        BlocProvider(create: (_) => LoginCubit()),
        BlocProvider(create: (_) => LibraryCubit()),
        BlocProvider(create: (_) => AuthCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          // Show loading screen while theme is loading
          if (themeState.isLoading) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                backgroundColor: AppTheme.backgroundColor,
                body: Center(
                  child: CircularProgressIndicator(color: AppTheme.primaryBlue),
                ),
              ),
            );
          }

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme.copyWith(
              textTheme: GoogleFonts.robotoTextTheme(
                AppTheme.lightTheme.textTheme,
              ),
              iconTheme: IconThemeData(color: AppTheme.primaryBlue, size: 28),
              appBarTheme: AppBarTheme(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                iconTheme: const IconThemeData(color: Colors.white),
              ),
              scaffoldBackgroundColor: AppTheme.backgroundColor,
              cardTheme: CardThemeData(
                color: AppTheme.cardColor,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            darkTheme: AppTheme.darkTheme.copyWith(
              textTheme: GoogleFonts.robotoTextTheme(
                AppTheme.darkTheme.textTheme,
              ),
              iconTheme:
                  IconThemeData(color: AppTheme.darkPrimaryBlue, size: 28),
              appBarTheme: AppBarTheme(
                backgroundColor: AppTheme.darkCard,
                foregroundColor: AppTheme.darkTextPrimary,
                elevation: 0,
                iconTheme: IconThemeData(color: AppTheme.darkTextPrimary),
              ),
              scaffoldBackgroundColor: AppTheme.darkBackground,
              cardTheme: CardThemeData(
                color: AppTheme.darkCard,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.darkPrimaryBlue,
                  foregroundColor: AppTheme.darkTextPrimary,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: SplashScreen(),
            routes: {
              '/home': (context) => HomeScreen(),
              '/student-chat': (context) => ChatGroupsListScreen(),
              // '/chatlist':(context)=> SubjectsListScreen(),
              '/settings': (context) => const SettingsScreen(),
              '/about': (context) => const AboutUs(),
              '/library': (context) => LibraryScreen(),
              //   '/book-details':
              //     (context) =>  BookDetailsScreen(
              //       imageUrl: '',
              //       title: '',
              //       bookTitle: '',
              //       bookUrl: '',
              //       examUrl: '',
              //       imagePath: '',
              //     ),
              '/Dlibrary': (context) => LibraryScreenD(),
              // '/book-detailsD':
              //     (context) =>  BookDetailsDScreen(
              //       imageUrl: '',
              //       title: '',
              //       bookTitle: '',
              //       bookUrl: '',
              //       examUrl: '',
              //       imagePath: '',
              //     ),
              '/examD': (context) => ExamsDoctorsScreen(),
              '/materialD': (context) => MaterialsDoctorsScreens(),
              '/sheet': (context) => SheetStudentScreen(),
            },
          );
        },
      ),
    );
  }
}
