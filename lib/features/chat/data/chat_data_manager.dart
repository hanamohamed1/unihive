import 'package:flutter/foundation.dart';

class ChatDataManager extends ChangeNotifier {
  static final ChatDataManager _instance = ChatDataManager._internal();
  factory ChatDataManager() => _instance;
  ChatDataManager._internal();

  // All groups created by doctors
  final List<Map<String, dynamic>> _allGroups = [];

  // Groups that students have joined (student ID -> list of group names)
  final Map<String, List<String>> _studentJoinedGroups = {};

  // Get all available groups for students
  List<Map<String, dynamic>> getAvailableGroupsForStudents() {
    return _allGroups
        .map(
          (group) => {
            ...group,
            'isJoined':
                _studentJoinedGroups['student']?.contains(group['name']) ??
                false,
          },
        )
        .toList();
  }

  // Get groups created by a specific doctor
  List<Map<String, dynamic>> getGroupsForDoctor(String doctorId) {
    return _allGroups.where((group) => group['createdBy'] == doctorId).toList();
  }

  // Create a new group (called by doctor)
  void createGroup(String groupName, String description, String doctorId) {
    final newGroup = {
      'name': groupName,
      'description': description,
      'createdBy': doctorId,
      'memberCount': 1,
      'createdAt': DateTime.now(),
    };
    _allGroups.add(newGroup);
    notifyListeners();
  }

  // Join a group (called by student)
  void joinGroup(String groupName, String studentId) {
    if (!_studentJoinedGroups.containsKey(studentId)) {
      _studentJoinedGroups[studentId] = [];
    }

    if (!_studentJoinedGroups[studentId]!.contains(groupName)) {
      _studentJoinedGroups[studentId]!.add(groupName);

      // Update member count
      final groupIndex = _allGroups.indexWhere(
        (group) => group['name'] == groupName,
      );
      if (groupIndex != -1) {
        _allGroups[groupIndex]['memberCount'] =
            (_allGroups[groupIndex]['memberCount'] ?? 1) + 1;
      }

      notifyListeners();
    }
  }

  // Check if student has joined a group
  bool hasStudentJoinedGroup(String groupName, String studentId) {
    return _studentJoinedGroups[studentId]?.contains(groupName) ?? false;
  }

  // Get joined groups for a student
  List<Map<String, dynamic>> getJoinedGroupsForStudent(String studentId) {
    final joinedGroupNames = _studentJoinedGroups[studentId] ?? [];
    return _allGroups
        .where((group) => joinedGroupNames.contains(group['name']))
        .toList();
  }
}
