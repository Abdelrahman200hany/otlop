import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/notification/presentation/views/widgets/head_line_message_list.dart';
import 'package:otlob/feature/notification/presentation/views/widgets/Last_and_newest_notification_message.dart';

class NotificationViewBody extends StatelessWidget {
  const NotificationViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'الإشعارات', wantedIconBack: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: CustomScrollView(
          slivers: [
            HeadLineMessageList(headLineText: 'الإشعارات الجديدة'),

            NewestNotificationList(),
             HeadLineMessageList(headLineText: 'الإشعارات القديمة'),
             LastNotificationList(),
          ],
        ),
      ),
    );
  }
}
