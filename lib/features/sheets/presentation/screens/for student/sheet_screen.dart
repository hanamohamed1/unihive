import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:unihive/features/sheets/cubit/sheet_cubit.dart';
import 'package:unihive/core/widgets/main_app_bar.dart';

class SheetStudentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      body: Column(
        children: [
          MainAppBar(
            title: 'UniHive',
            onBackPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
          Expanded(
            child: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.5, 1],
                  colors: <Color>[
                    Colors.transparent,
                    Color.fromRGBO(16, 48, 84, 0.8)
                  ],
          tileMode: TileMode.repeated,
        ),
      ),
              child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: 100.0,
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
                      return Container(
                        height: MediaQuery.of(context).size.height * 0.6,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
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
                      mainAxisSize: MainAxisSize.min,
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
    );
  }

  Widget _buildSheetCard(
    BuildContext context,
    Map<String, String> sheet,
    int index,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Blue box with subject/chapter/level
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(16, 48, 84, 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.menu_book,
                            color: Color.fromRGBO(243, 176, 52, 1),
                            size: 28,
                          ),
                          SizedBox(width: 3),
                          Flexible(
                            child: Text(
                              sheet['subject'] ?? 'Subject',
                              style: TextStyle(
                                color: Color.fromRGBO(243, 176, 52, 1),
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              sheet['chapter'] ?? 'Chapter',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(
                        sheet['level'] ?? 'Level',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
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
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.upload, color: Colors.white, size: 30),
                      SizedBox(height: 5),
                      Text(
                        'Tap To Upload',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 12,
                    color: Color.fromRGBO(16, 48, 84, 1),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Due: ${sheet['date'] ?? 'TBD'}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(16, 48, 84, 1),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.access_time,
                    size: 12,
                    color: Color.fromRGBO(16, 48, 84, 1),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Status: Pending',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      color: Color.fromRGBO(16, 48, 84, 1),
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
