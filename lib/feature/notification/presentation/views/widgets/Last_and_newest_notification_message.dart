import 'package:flutter/material.dart';
import 'package:otlob/feature/notification/presentation/views/widgets/notification_message.dart';

class NewestNotificationList extends StatelessWidget {
  const NewestNotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 5,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: NotificationMessage(isReaded: false, decount: 20),
      ),
    );
  }
}

class LastNotificationList extends StatelessWidget {
  const LastNotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 5,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: NotificationMessage(isReaded: true, decount: 30),
      ),
    );
  }
}
