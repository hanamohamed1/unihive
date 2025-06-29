import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NotificationItem extends Equatable {
  final String id;
  final String title;
  final String iconLetter;
  final Color iconColor;
  final bool hasIndicator;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.iconLetter,
    required this.iconColor,
    this.hasIndicator = false,
  });

  @override
  List<Object?> get props => [id, title, iconLetter, iconColor, hasIndicator];
}