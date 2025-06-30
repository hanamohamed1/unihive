import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:file_picker/file_picker.dart';
import 'package:unihive/features/auth/cubit/splash_cubit.dart';
import 'package:unihive/features/Home/presentation/screens/home_screen.dart';
import 'package:unihive/features/profile/presentation/screens/profile_screen.dart';

class SheetsDoctorScreen extends StatefulWidget {
  const SheetsDoctorScreen({super.key});

  @override
  State<SheetsDoctorScreen> createState() => _SheetsDoctorScreenState();
}

class _SheetsDoctorScreenState extends State<SheetsDoctorScreen> {
  int _currentIndex = 2; // Sheets tab index
  final List<String> levels = [
    'Level 1 TIS',
    'Level 2 TIS',
    'Level 3 TIS',
    'Level 4 TIS',
  ];
  final List<String> subjects = ['database', 'PHP', 'C++', 'FLUTTER'];
  final List<String> chapters = [
    'chapter 1',
    'chapter 2',
    'chapter 3',
    'chapter 4',
    'chapter 5',
    'chapter 6',
  ];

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

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.5, 1],
          colors: <Color>[Colors.transparent, Color.fromRGBO(16, 48, 84, 0.8)],
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.arrow_back_ios,
              size: 50,
              color: Color.fromRGBO(16, 48, 84, 1),
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 25.0),
                  child: Text(
                    'Sheets',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: Color.fromRGBO(16, 48, 84, 1),
                    ),
                  ),
                ),
                SizedBox(height: 30.0),
                Center(
                  child: ElevatedButton(
                    onPressed: () => _showAddSheetDialog(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(16, 48, 84, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 25.0,
                        vertical: 16,
                      ),
                      elevation: 4,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset('images/add.svg'),
                        SizedBox(width: 12),
                        Text(
                          'add the new sheet',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30.0),
                Expanded(
                  child: BlocBuilder<SheetCubit, SheetState>(
                    builder: (context, state) {
                      return ListView.builder(
                        itemCount: state.submittedSheets.length,
                        itemBuilder: (context, index) {
                          final sheet = state.submittedSheets[index];
                          return _buildSheetCard(sheet);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSheetCard(Map<String, String> sheet) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 160,
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(16, 48, 84, 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.menu_book,
                            color: Color(0xFFF3B034), size: 24),
                        SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            sheet['subject'] ?? 'Subject',
                            style: TextStyle(
                              color: Color(0xFFF3B034),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline,
                            color: Colors.white, size: 18),
                        SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            sheet['chapter'] ?? 'Chapter',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      sheet['level'] ?? 'Level',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16),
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
                        content: Text('No file selected'),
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
                  child: Column(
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
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today,
                      size: 14, color: Color(0xFF103054)),
                  SizedBox(width: 5),
                  Text(
                    'Due: ${sheet['date'] ?? 'TBD'}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Color(0xFF103054),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, size: 14, color: Color(0xFF103054)),
                  SizedBox(width: 5),
                  Text(
                    'Status: Pending',
                    style: TextStyle(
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

  Widget _buildBody() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.5, 1],
          colors: <Color>[Colors.transparent, Color.fromRGBO(16, 48, 84, 0.8)],
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(start: 25.0),
                          child: Text(
                            'Sheets',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Color.fromRGBO(16, 48, 84, 1),
                            ),
                          ),
                        ),
                        SizedBox(height: 30.0),
                        Center(
                          child: ElevatedButton(
                            onPressed: () => _showAddSheetDialog(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromRGBO(16, 48, 84, 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 25.0,
                                vertical: 16,
                              ),
                              elevation: 4,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset('images/add.svg'),
                                SizedBox(width: 12),
                                Text(
                                  'add the new sheet',
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 30.0),
                        BlocBuilder<SheetCubit, SheetState>(
                          builder: (context, state) {
                            if (state.submittedSheets.isEmpty) {
                              return SizedBox(
                                height: MediaQuery.of(context).size.height * 0.6,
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
                                          color: Color.fromRGBO(16, 48, 84, 0.7),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        'Check back later for new assignments',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color.fromRGBO(16, 48, 84, 0.5),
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
                                return _buildSheetCard(sheet);
                              }).toList(),
                            );
                          },
                        ),
                      ],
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

  void _showAddSheetDialog(BuildContext context) {
    String? selectedLevel;
    String? selectedSubject;
    String? selectedChapter;
    String? selectedDate;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15.0)),
      ),
      backgroundColor: Color.fromRGBO(21, 32, 44, 1),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 30,
            left: 20,
            right: 30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStyledDropdown("level", [
                'Level 1 TIS',
                'Level 2 TIS',
                'Level 3 TIS',
                'Level 4 TIS',
              ], (val) => selectedLevel = val),
              _buildStyledDropdown("Subject", [
                'database',
                'PHP',
                'C++',
                'FLUTTER',
              ], (val) => selectedSubject = val),
              _buildStyledDropdown("Chapter", [
                'chapter 1',
                'chapter 2',
                'chapter 3',
                'chapter 4',
                'chapter 5',
                'chapter 6',
              ], (val) => selectedChapter = val),
              _buildStyledDropdown("End date", [
                'Today',
                'Tomorrow',
                'Next Week',
              ], (val) => selectedDate = val),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (selectedLevel != null &&
                      selectedSubject != null &&
                      selectedChapter != null &&
                      selectedDate != null) {
                    context.read<SheetCubit>().addSheet({
                      'level': selectedLevel!,
                      'subject': selectedSubject!,
                      'chapter': selectedChapter!,
                      'date': selectedDate!,
                    });
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(243, 176, 52, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 13.0),
                ),
                child: Text(
                  'submit',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 23,
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStyledDropdown(
    String label,
    List<String> items,
    void Function(String?) onChanged,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Color.fromRGBO(123, 144, 167, 1),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          labelStyle: TextStyle(
            fontSize: 20.0,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        dropdownColor: Color.fromRGBO(123, 144, 167, 1),
        icon: Icon(Icons.arrow_drop_down, color: Colors.white, size: 20.0),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        items:
            items
                .map(
                  (item) =>
                      DropdownMenuItem<String>(value: item, child: Text(item)),
                )
                .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
