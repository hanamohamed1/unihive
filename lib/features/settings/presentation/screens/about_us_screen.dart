import 'package:flutter/material.dart';
import 'package:unihive/core/utils/app_theme.dart';
import 'package:unihive/core/widgets/main_app_bar.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({Key? key}) : super(key: key);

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
              colors: isDarkMode
                  ? [AppTheme.darkBackground, AppTheme.darkCard]
                  : [Colors.white, AppTheme.lightBlue],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MainAppBar(
                title: 'About Us',
              ),
              Expanded(
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.92,
                    height: MediaQuery.of(context).size.height * 0.82,
                    margin: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppTheme.darkCard
                          : const Color(0xFFE2ECF7),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: (isDarkMode
                                  ? AppTheme.darkPrimaryBlue
                                  : AppTheme.primaryBlue)
                              .withOpacity(0.15),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                          spreadRadius: 1,
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(
                            isDarkMode ? 0.2 : 0.1,
                          ),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 28,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildSectionTitle(context, 'Who We Are', isDarkMode),
                          const SizedBox(height: 14),
                          _buildParagraph(
                            context,
                            'We are a team of fourth-year students at the Faculty of Management Technology and Information Systems – Port Said University. We came together with a unified goal: to develop a graduation project that makes a real difference in the educational experience within our faculty. Our project is called UniHive.',
                            isDarkMode,
                          ),
                          const SizedBox(height: 28),
                          _buildSectionTitle(
                            context,
                            'Our Mission',
                            isDarkMode,
                          ),
                          const SizedBox(height: 14),
                          _buildParagraph(
                            context,
                            'Our mission is to address the challenges students and instructors face—such as accessing study materials, tracking grades, and organizing exams—by providing a smart, secure, and user-friendly platform that meets academic and administrative needs anytime and anywhere.',
                            isDarkMode,
                          ),
                          const SizedBox(height: 28),
                          _buildSectionTitle(context, 'Our Vision', isDarkMode),
                          const SizedBox(height: 14),
                          _buildParagraph(
                            context,
                            'Through UniHive, we envision helping our faculty embrace digital transformation and offering a modern educational experience that simplifies university life and enhances the learning process efficiently and comprehensively.',
                            isDarkMode,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(
    BuildContext context,
    String title,
    bool isDarkMode,
  ) {
    return Container(
      padding: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color:
                (isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue)
                    .withOpacity(0.2),
            width: 2,
          ),
        ),
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color:
                  isDarkMode ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
      ),
    );
  }

  Widget _buildParagraph(BuildContext context, String text, bool isDarkMode) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: isDarkMode
                ? AppTheme.darkTextSecondary
                : AppTheme.textSecondary,
            height: 1.7,
            fontSize: 15,
          ),
    );
  }
}
