import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/features/leaves/presentation/screens/leave_details_screen.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  debugPrint('Title: ${message.notification?.title}');
  debugPrint('Body: ${message.notification?.body}');
  debugPrint('Payload: ${message.data}');
}

void _handleMessageNavigation(RemoteMessage message) {
  final type = message.notification?.body;

  if (type == 'leave approved') {
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) {
          return const LeaveDetailsScreen(leaveApplicationId: '78afb67904d438', isBack: true);
        },
      ),
    );
  } else if (type == 'salary') {
    navigatorKey.currentState?.pushNamed('/salary');
  } else if (type == 'expense') {
    navigatorKey.currentState?.pushNamed('/expense');
  }
}

class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();

    String? token;

    for (int i = 0; i < 3; i++) {
      try {
        token = await _firebaseMessaging.getToken();
        if (token != null) break;
      } catch (e) {
        debugPrint("FCM Token attempt $i failed: $e");
        await Future.delayed(const Duration(seconds: 2));
      }
    }

    debugPrint('Token: $token');
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

    // Terminated state
    RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      _handleMessageNavigation(initialMessage);
    }

    // Background state
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageNavigation);
  }
}
