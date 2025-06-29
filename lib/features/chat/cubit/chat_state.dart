import 'package:equatable/equatable.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatGroupsLoaded extends ChatState {
  final List<Map<String, dynamic>> chatGroups;
  final List<Map<String, dynamic>> joinedGroups;

  const ChatGroupsLoaded({
    required this.chatGroups,
    required this.joinedGroups,
  });

  @override
  List<Object?> get props => [chatGroups, joinedGroups];
}

class ChatGroupJoined extends ChatState {
  final String groupName;
  final String message;

  const ChatGroupJoined({required this.groupName, required this.message});

  @override
  List<Object?> get props => [groupName, message];
}

class ChatGroupCreated extends ChatState {
  final String groupName;
  final String description;

  const ChatGroupCreated({required this.groupName, required this.description});

  @override
  List<Object?> get props => [groupName, description];
}

class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);

  @override
  List<Object?> get props => [message];
}

class ChatMessageSent extends ChatState {
  final String groupName;
  final String message;

  const ChatMessageSent({required this.groupName, required this.message});

  @override
  List<Object?> get props => [groupName, message];
}

class ChatMessagesLoaded extends ChatState {
  final String groupName;
  final List<Map<String, dynamic>> messages;

  const ChatMessagesLoaded({required this.groupName, required this.messages});

  @override
  List<Object?> get props => [groupName, messages];
}

