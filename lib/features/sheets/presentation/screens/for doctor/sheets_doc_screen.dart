import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:unihive/features/auth/cubit/splash_cubit.dart';

class Home extends StatelessWidget {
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
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Color.fromRGBO(16, 48, 84, 1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.menu_book,
                        color: Color.fromRGBO(243, 176, 52, 1),
                        size: 28,
                      ),
                      SizedBox(width: 3),
                      Text(
                        sheet['subject'] ?? '',
                        style: TextStyle(
                          color: Color.fromRGBO(243, 176, 52, 1),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(width: 5),
                      Text(
                        sheet['chapter'] ?? '',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    sheet['level'] ?? '',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    weight: 20,
                    size: 12,
                    color: Color.fromRGBO(16, 48, 84, 1),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Upload: 2/2/2025',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(16, 48, 84, 1),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    weight: 10,
                    size: 12,
                    color: Color.fromRGBO(16, 48, 84, 1),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Expires: 2/2/2025',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      color: Color.fromRGBO(16, 48, 84, 1),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(16, 48, 84, 1),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'submitted Sheets',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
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
