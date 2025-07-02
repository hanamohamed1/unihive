import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:unihive/features/sheets/cubit/sheet_cubit.dart';
import 'package:unihive/features/profile/presentation/screens/profile_screen.dart';

class SheetStudentScreen extends StatefulWidget {
  const SheetStudentScreen({super.key});

  @override
  State<SheetStudentScreen> createState() => _SheetStudentScreenState();
}

class _SheetStudentScreenState extends State<SheetStudentScreen> {
  final int _currentIndex = 2; // Sheets tab index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA), // Base background color
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                // Moved gradient to this container
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.5, 1],
                    colors: Theme.of(context).brightness == Brightness.dark
                        ? [
                            Colors.transparent,
                            Colors.black.withOpacity(
                                0.8), // Use a dark color for dark mode
                          ]
                        : [
                            Colors.white,
                            const Color.fromRGBO(50, 100, 150, 0.8)
                          ],
                    tileMode: TileMode.repeated,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    // Added Padding here to apply it to the whole scrollable content
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                            start: 40.0,
                          ),
                          child: Text(
                            'Available Sheets',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Color.fromRGBO(16, 48, 84, 1),
                            ),
                          ),
                        ),
                        SizedBox(height: 30.0),
                        BlocBuilder<SheetCubit, SheetState>(
                          builder: (context, state) {
                            if (state.submittedSheets.isEmpty) {
                              return SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.6,
                                child: Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.assignment_outlined,
                                        size: 80,
                                        color: Color.fromRGBO(16, 48, 84, 0.5),
                                      ),
                                      SizedBox(height: 20),
                                      Text(
                                        'No sheets available yet',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color:
                                              Color.fromRGBO(16, 48, 84, 0.7),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        'Check back later for new assignments',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color:
                                              Color.fromRGBO(16, 48, 84, 0.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }

                            return Column(
                              children: state.submittedSheets
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final index = entry.key;
                                final sheet = entry.value;
                                return _buildSheetCard(context, sheet, index);
                              }).toList(),
                            );
                          },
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
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromRGBO(16, 48, 84, 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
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
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                    padding: const EdgeInsets.all(8),
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Image.asset(
                  "assets/images/logo.jpeg",
                  width: 32,
                  height: 32,
                ),
                const SizedBox(width: 12),
                const Text(
                  'UniHive',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                _buildIconButton(Icons.notifications_outlined),
                const SizedBox(width: 12),
                _buildIconButton(Icons.person_outline),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon) {
    return GestureDetector(
      onTap: () {
        if (icon == Icons.notifications_outlined) {
          // Navigate to notifications
        } else if (icon == Icons.person_outline) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProfileScreen()),
          );
        }
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildSheetCard(
    BuildContext context,
    Map<String, String> sheet,
    int index,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(16, 48, 84, 1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.menu_book,
                              color: Color(0xFFF3B034), size: 24),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              sheet['subject'] ?? 'Subject',
                              style: const TextStyle(
                                color: Color(0xFFF3B034),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.chat_bubble_outline,
                              color: Colors.white, size: 18),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              sheet['chapter'] ?? 'Chapter',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        sheet['level'] ?? 'Level',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () async {
                  FilePickerResult? result =
                      await FilePicker.platform.pickFiles();

                  if (result != null) {
                    String fileName = result.files.single.name;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('File uploaded: $fileName'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('No file selected'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  }
                },
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey[600],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.upload, color: Colors.white, size: 30),
                      SizedBox(height: 5),
                      Text(
                        'Tap To Upload',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today,
                      size: 14, color: Color(0xFF103054)),
                  const SizedBox(width: 5),
                  Text(
                    'Due: ${sheet['date'] ?? 'TBD'}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Color(0xFF103054),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.access_time,
                      size: 14, color: Color(0xFF103054)),
                  const SizedBox(width: 5),
                  Text(
                    'Status: Pending',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Color(0xFF103054),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
