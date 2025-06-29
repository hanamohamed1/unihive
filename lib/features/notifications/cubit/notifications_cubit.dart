import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/notifications/cubit/notifications_state.dart';
import 'package:unihive/features/notifications/data/model/notification_model.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());

  void loadNotifications() async {
    emit(NotificationLoading());
    
    try {
      // محاكاة جلب البيانات - في تطبيق حقيقي، ستأتي من API أو قاعدة بيانات محلية
      await Future.delayed(const Duration(milliseconds: 500));
      
      final notifications = [
        NotificationItem(
          id: '1',
          title: 'Exam schedule',
          iconLetter: 'E',
          iconColor: Colors.amber,
          hasIndicator: true,
        ),
        NotificationItem(
          id: '2',
          title: 'New required sheet',
          iconLetter: 'N',
          iconColor: Colors.blue,
          hasIndicator: false,
        ),
      ];
      
      emit(NotificationLoaded(notifications));
    } catch (e) {
      emit(NotificationError('Failed to load notifications'));
    }
  }
}