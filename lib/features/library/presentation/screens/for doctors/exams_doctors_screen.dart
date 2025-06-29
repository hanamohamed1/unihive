import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cubit/library_cubit.dart';
import '../../../cubit/library_state.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:unihive/core/widgets/main_app_bar.dart';
import 'package:flutter/services.dart';

class ExamsDoctorsScreen extends StatefulWidget {
  @override
  _ExamsDoctorsScreenState createState() => _ExamsDoctorsScreenState();
}

class _ExamsDoctorsScreenState extends State<ExamsDoctorsScreen> {
  bool isTeacher = true; // يمكن تعديل هذا حسب نوع المستخدم

  @override
  void initState() {
    super.initState();
    context.read<LibraryCubit>().loadDoctorExams();
  }

  Future<void> _pickAndUploadFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'ppt', 'pptx'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        String fileName = result.files.single.name;
        String filePath = result.files.single.path!;

        // هنا يمكن إضافة كود رفع الملف للسيرفر
        // uploadFileToServer(filePath);

        setState(() {
          // exams.insert(0, {
          //   "name": fileName,
          //   "url": filePath,
          //   "type": "uploaded",
          // });
        });

        _showSuccessDialog();
      }
    } catch (e) {
      _showErrorDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Success'),
          content: const Text('The file was uploaded successfully'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: const Text('An error occurred while uploading the file'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFffffff),
      body: Column(
        children: [
          MainAppBar(
            title: 'UniHive',
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Curved Gradient Header as background
                  Stack(
                    children: [
                      ClipPath(
                        clipper: TopCurveClipper(),
                        child: SizedBox(
                          width: double.infinity,
                          height: 200,
                          child: Stack(
                            children: [
                              Image.asset(
                                'assets/images/libraryhomeDoc.jpg',
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                              Container(
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF223A5E).withOpacity(0.7),
                                      Color(0xFF223A5E).withOpacity(0.3),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        top: 16,
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Color(0xFFffffff),
                            size: 32,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      // Centered title and icon
                      Positioned(
                        top: 70,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            // children: [
                            //   const Icon(
                            //         Icons.school,
                            //         color: Color(0xFFffffff),
                            //         size: 36,
                            //   ),
                            //   const SizedBox(width: 10),
                            //   const Text(
                            //         'Exams',
                            //         style: TextStyle(
                            //           fontSize: 32,
                            //           fontWeight: FontWeight.bold,
                            //           color: Color(0xFFffffff),
                            //           height: 1.1,
                            //         ),
                            //   ),
                            // ],
                          ),
                        ),
                      ),
                      // Logo on the right
                      //   Positioned(
                      //     // right: 16,
                      //     // top: 16,
                      //     // child: Container(
                      //     //   decoration: BoxDecoration(
                      //     //     color: Colors.white.withOpacity(0.9),
                      //     //     borderRadius: BorderRadius.circular(16),
                      //     //     boxShadow: [
                      //     //       BoxShadow(
                      //     //         color: Colors.black.withOpacity(0.1),
                      //     //         blurRadius: 4,
                      //     //         offset: const Offset(0, 2),
                      //     //       ),
                      //     //     ],
                      //     //   ),
                      //   //     padding: const EdgeInsets.all(8),
                      //   //     child: Image.asset(
                      //   //       'assets/images/unihive.png',
                      //   //       width: 48,
                      //   //       height: 48,
                      //   //       fit: BoxFit.contain,
                      //   //     ),
                      //   //   ),
                      //   // ),
                    ],
                  ),
                  // Upload section for teachers
                  if (isTeacher)
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2f528a).withOpacity(0.05),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2f528a).withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.upload_file,
                            color: Color(0xFF2f528a),
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Upload new material',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2f528a),
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: _pickAndUploadFile,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF223A5E),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add, size: 18),
                                SizedBox(width: 6),
                                Text(
                                  'Upload file',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Exams List
                  Expanded(
                    child: BlocBuilder<LibraryCubit, LibraryState>(
                      builder: (context, state) {
                        if (state is LibraryLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is ExamsLoaded) {
                          final exams = state.exams;
                          return ListView.separated(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                            itemCount: exams.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 18),
                            itemBuilder: (context, index) {
                              final exam = exams[index];
                              return Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF223A5E),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.10),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 8,
                                  ),
                                  title: Text(
                                    exam["name"]!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  trailing: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Icon(
                                          Icons.cloud_download,
                                          color: Color(0xFF223A5E),
                                          size: 20,
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          'Download',
                                          style: TextStyle(
                                            color: Color(0xFF223A5E),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: () {},
                                ),
                              );
                            },
                          );
                        } else if (state is LibraryError) {
                          return Center(child: Text(state.message));
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(16, 48, 84, 1),
        border: Border(
          top: BorderSide(
            color: Colors.white.withAlpha((0.2 * 255).toInt()),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home, 'Home'),
              _buildNavItem(1, Icons.menu_book, 'Library', isActive: true),
              _buildNavItem(2, Icons.assignment, 'Sheets'),
              _buildNavItem(3, Icons.chat, 'Chat'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label,
      {bool isActive = false}) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        // Handle navigation here
        if (index == 0) {
          Navigator.pushReplacementNamed(context, '/home');
        } else if (index == 2) {
          Navigator.pushReplacementNamed(context, '/sheet');
        } else if (index == 3) {
          Navigator.pushReplacementNamed(context, '/student-chat');
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? const Color.fromRGBO(40, 70, 110, 1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive
                  ? Colors.white
                  : Colors.white.withAlpha((0.7 * 255).toInt()),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? Colors.white
                    : Colors.white.withAlpha((0.7 * 255).toInt()),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getFileIcon(String fileName) {
    String extension = fileName.split('.').last.toLowerCase();
    switch (extension) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
      case 'docx':
        return Icons.description;
      case 'ppt':
      case 'pptx':
        return Icons.slideshow;
      default:
        return Icons.insert_drive_file;
    }
  }

  void _handleFileTap(Map<String, String> exam) {
    // يمكن إضافة منطق فتح الملف هنا
    print('Opening file: ${exam["name"]}');
    // يمكن استخدام url_launcher لفتح الملفات أو pdf viewer
  }
}

// Add the TopCurveClipper class
class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 50,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
