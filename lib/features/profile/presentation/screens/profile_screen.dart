import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/core/utils/app_theme.dart';
import '../../cubit/profile_cubit.dart';
import '../../cubit/profile_state.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:unihive/features/library/presentation/screens/for students/home_library_s_screen.dart';
import 'package:unihive/features/library/presentation/screens/for doctors/home_library_d_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? image;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, profileState) {
          return _buildProfileUI(profileState);
        },
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildProfileUI(ProfileState state) {
    if (state is ProfileLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is ProfileError) {
      return Center(child: Text(state.message));
    }

    if (state is ProfileInitial) {
      final isDarkMode = Theme.of(context).brightness == Brightness.dark;
      final name = state.userName;
      final department = state.userDepartment;
      final level = state.userLevel;
      final email = state.userEmail;
      final university = state.userUniversity;
      final college = state.userCollege;
      final File? currentImage = state.userImage;
      final role = state.userRole;

      return Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: isDarkMode
                      ? [AppTheme.darkBackground, AppTheme.darkCard]
                      : [AppTheme.backgroundColor, AppTheme.lightBlue],
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: Color.fromRGBO(16, 48, 84, 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.white,
                                size: 20,
                              ),
                              onPressed: () {
                                if (Navigator.canPop(context)) {
                                  Navigator.pop(context);
                                } else {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    '/',
                                    (route) => false,
                                  );
                                }
                              },
                              padding: const EdgeInsets.all(8),
                              constraints: const BoxConstraints(
                                minWidth: 40,
                                minHeight: 40,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/logo.jpeg",
                                width: 30,
                                height: 30,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'UniHive',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(
                              Icons.more_vert,
                              color: Colors.white,
                            ),
                            onSelected: (value) {
                              if (value == 'settings') {
                                Navigator.pushNamed(context, '/settings');
                              }
                            },
                            itemBuilder: (BuildContext context) => [
                              const PopupMenuItem<String>(
                                value: 'settings',
                                child: Row(
                                  children: [
                                    Icon(Icons.settings),
                                    SizedBox(width: 8),
                                    Text('Settings'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        ClipPath(
                          clipper: CurvedClipper(),
                          child: Container(
                            height: 250,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/images/avatar.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -60,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: GestureDetector(
                              onTap: () => _showImagePickerDialog(context),
                              child: Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 60,
                                    backgroundColor: isDarkMode
                                        ? AppTheme.darkCard
                                        : Colors.white,
                                    child: CircleAvatar(
                                      radius: 55,
                                      backgroundImage: currentImage != null
                                          ? FileImage(currentImage)
                                          : null,
                                      backgroundColor: isDarkMode
                                          ? AppTheme.darkBackground
                                          : Colors.grey[200],
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: GestureDetector(
                                      onTap: () {
                                        _pickImageFromGallery(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: isDarkMode
                                              ? AppTheme.darkPrimaryBlue
                                              : AppTheme.primaryBlue,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.camera_alt,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 80),
                    Text(
                      name.isNotEmpty ? name : 'Not available',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: isDarkMode
                                    ? AppTheme.darkTextPrimary
                                    : AppTheme.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (department.isNotEmpty)
                          _buildTag(context, isDarkMode, department),
                        if (department.isNotEmpty && level.isNotEmpty)
                          const SizedBox(width: 8),
                        if (level.isNotEmpty)
                          _buildTag(context, isDarkMode, level),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDarkMode ? AppTheme.darkCard : AppTheme.card,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow(
                            context,
                            isDarkMode,
                            Icons.email,
                            'Email',
                            email,
                          ),
                          const SizedBox(height: 16),
                          _buildInfoRow(
                            context,
                            isDarkMode,
                            Icons.school,
                            'University',
                            university,
                          ),
                          const SizedBox(height: 16),
                          _buildInfoRow(
                            context,
                            isDarkMode,
                            Icons.domain,
                            'College',
                            college,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }

    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildTag(BuildContext context, bool isDarkMode, String text) =>
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isDarkMode ? AppTheme.darkCard : AppTheme.card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isDarkMode ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  Widget _buildInfoRow(BuildContext context, bool isDarkMode, IconData icon,
      String title, String value) {
    final displayValue = value.isNotEmpty ? value : 'Not available';
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon,
              color:
                  isDarkMode ? AppTheme.darkPrimaryBlue : AppTheme.primaryBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      TextStyle(fontWeight: FontWeight.bold, color: textColor),
                ),
                Text(displayValue, style: TextStyle(color: textColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() => Container(
        color: const Color.fromRGBO(16, 48, 84, 1),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, '/home', 'Home'),
                _buildNavItem(Icons.menu_book, '/library', 'Library'),
                _buildNavItem(Icons.assignment, '/sheets', 'Sheets'),
                _buildNavItem(Icons.person, '', 'Profile', isActive: true),
              ],
            ),
          ),
        ),
      );

  Widget _buildNavItem(IconData icon, String route, String label,
      {bool isActive = false}) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();

        if (ModalRoute.of(context)?.settings.name == route) return;

        if (route == '/library') {
          final profileState = context.read<ProfileCubit>().state;
          String userRole = '';
          if (profileState is ProfileInitial) {
            userRole = profileState.userRole;
          }

          if (userRole == 'Doctor') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LibraryScreenD()),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LibraryScreen()),
            );
          }
        } else if (route.isNotEmpty) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white.withOpacity(isActive ? 1.0 : 0.6)),
          Text(label,
              style: TextStyle(
                  color: Colors.white.withOpacity(isActive ? 1.0 : 0.6))),
        ],
      ),
    );
  }

  void _showImagePickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose an image'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera),
              title: const Text('Take a photo'),
              onTap: () => _handleImagePicker(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text('Choose from gallery'),
              onTap: () => _handleImagePicker(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }

  void _handleImagePicker(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path!);
      });
      context.read<ProfileCubit>().updateProfileImage(image!);
    }
    Navigator.pop(context);
  }

  void _pickImageFromGallery(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final image = File(pickedFile.path);
      context.read<ProfileCubit>().updateProfileImage(image);
    }
  }
}

class CurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
