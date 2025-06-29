import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/chat/cubit/chat_state.dart';
import 'package:unihive/features/chat/data/chat_data_manager.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatDataManager _chatDataManager = ChatDataManager();

  ChatCubit() : super(ChatInitial());

  // Load all available chat groups for students
  void loadChatGroups() {
    emit(ChatLoading());
    try {
      final allGroups = _chatDataManager.getAvailableGroupsForStudents();
      final joinedGroups = _chatDataManager.getJoinedGroupsForStudent(
        'student',
      );

      emit(ChatGroupsLoaded(chatGroups: allGroups, joinedGroups: joinedGroups));
    } catch (e) {
      emit(ChatError('Failed to load chat groups: ${e.toString()}'));
    }
  }

  // Join a chat group (for students)
  void joinGroup(String groupName) {
    try {
      _chatDataManager.joinGroup(groupName, 'student');

      // Reload groups after joining
      final allGroups = _chatDataManager.getAvailableGroupsForStudents();
      final joinedGroups = _chatDataManager.getJoinedGroupsForStudent(
        'student',
      );

      emit(
        ChatGroupJoined(
          groupName: groupName,
          message: 'Successfully joined $groupName',
        ),
      );

      // Update the groups list
      emit(ChatGroupsLoaded(chatGroups: allGroups, joinedGroups: joinedGroups));
    } catch (e) {
      emit(ChatError('Failed to join group: ${e.toString()}'));
    }
  }

  // Create a new chat group (for doctors)
  void createGroup(String groupName, String description, String doctorId) {
    try {
      _chatDataManager.createGroup(groupName, description, doctorId);

      emit(ChatGroupCreated(groupName: groupName, description: description));

      // Reload groups after creating
      loadChatGroups();
    } catch (e) {
      emit(ChatError('Failed to create group: ${e.toString()}'));
    }
  }

  // Load messages for a specific group
  void loadMessages(String groupName) {
    emit(ChatLoading());
    try {
      // This would typically load from a real database
      // For now, we'll create sample messages
      final messages = [
        {
          'id': '1',
          'sender': 'Dr. Smith',
          'message': 'Welcome to the group!',
          'timestamp': DateTime.now().subtract(Duration(minutes: 5)),
          'isDoctor': true,
        },
        {
          'id': '2',
          'sender': 'Student',
          'message': 'Thank you!',
          'timestamp': DateTime.now().subtract(Duration(minutes: 3)),
          'isDoctor': false,
        },
      ];

      emit(ChatMessagesLoaded(groupName: groupName, messages: messages));
    } catch (e) {
      emit(ChatError('Failed to load messages: ${e.toString()}'));
    }
  }

  // Send a message to a group
  void sendMessage(
    String groupName,
    String message,
    String senderId,
    bool isDoctor,
  ) {
    try {
      // This would typically save to a real database
      // For now, we'll just emit a success state
      emit(ChatMessageSent(groupName: groupName, message: message));

      // Reload messages after sending
      loadMessages(groupName);
    } catch (e) {
      emit(ChatError('Failed to send message: ${e.toString()}'));
    }
  }

  // Get groups created by a specific doctor
  void loadDoctorGroups(String doctorId) {
    emit(ChatLoading());
    try {
      final doctorGroups = _chatDataManager.getGroupsForDoctor(doctorId);

      emit(
        ChatGroupsLoaded(
          chatGroups: doctorGroups,
          joinedGroups:
              doctorGroups, // For doctors, their groups are considered "joined"
        ),
      );
    } catch (e) {
      emit(ChatError('Failed to load doctor groups: ${e.toString()}'));
    }
  }

  // Check if a student has joined a specific group
  bool hasStudentJoinedGroup(String groupName, String studentId) {
    return _chatDataManager.hasStudentJoinedGroup(groupName, studentId);
  }

  // Clear error state
  void clearError() {
    if (state is ChatError) {
      loadChatGroups();
    }
  }
}

