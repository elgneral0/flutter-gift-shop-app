import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/notification_model.dart';

class NotificationState extends Equatable {
  const NotificationState({
    this.status = CubitStatus.initial,
    this.notifications = const <NotificationModel>[],
    this.unreadCount = 0,
    this.message = '',
  });

  final CubitStatus status;
  final List<NotificationModel> notifications;
  final int unreadCount;
  final String message;

  NotificationState copyWith({
    CubitStatus? status,
    List<NotificationModel>? notifications,
    int? unreadCount,
    String? message,
  }) {
    return NotificationState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        notifications,
        unreadCount,
        message,
      ];
}

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(const NotificationState());

  Future<void> loadNotifications({
    List<NotificationModel> notifications = const <NotificationModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        notifications: notifications,
        unreadCount: _countUnread(notifications),
        message: notifications.isEmpty ? 'No notifications available.' : '',
      ),
    );
  }

  void markAsRead(String notificationId) {
    final List<NotificationModel> updatedNotifications = state.notifications
        .map(
          (NotificationModel item) => item.id == notificationId
              ? item.copyWith(isRead: true)
              : item,
        )
        .toList(growable: false);

    emit(
      state.copyWith(
        notifications: updatedNotifications,
        unreadCount: _countUnread(updatedNotifications),
      ),
    );
  }

  void markAllAsRead() {
    final List<NotificationModel> updatedNotifications = state.notifications
        .map((NotificationModel item) => item.copyWith(isRead: true))
        .toList(growable: false);

    emit(
      state.copyWith(
        notifications: updatedNotifications,
        unreadCount: 0,
      ),
    );
  }

  void clearNotifications() {
    emit(const NotificationState());
  }

  int _countUnread(List<NotificationModel> notifications) {
    return notifications.where((NotificationModel item) => !item.isRead).length;
  }
}
