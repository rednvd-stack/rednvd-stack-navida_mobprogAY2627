import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const CustomInformation(
          name: 'Cyrus Rj Robles',
          post: 'Liked your post',
          description:
              'Quiet foggy morning surrounded by trees before heading to class.',
          imageUrl: 'https://picsum.photos/seed/navida_user2/200/200',
          date: '10 mins ago',
        ),
        const CustomInformation(
          name: 'Janna Reyes',
          post: 'Commented on your photo',
          description: 'Nice shot! That alleyway looks so peaceful.',
          imageUrl: 'https://picsum.photos/seed/navida_user3/200/200',
          date: '35 mins ago',
        ),
        const CustomInformation(
          name: 'National University Manila',
          post: 'Posted a new announcement',
          description: 'Enrollment and class schedule reminders for this term.',
          imageUrl: 'assets/images/download.jpg',
          date: '2 hrs ago',
        ),
        const CustomInformation(
          name: 'Mark Santos',
          post: 'Sent you a friend request',
          description: '3 mutual friends',
          imageUrl: 'assets/images/download.jpg',
          date: '5 hrs ago',
        ),
        CustomInformation(
          name: 'Page Milestone',
          post: 'Your post reached 100 likes',
          description: 'People are engaging with your recent update.',
          icon: Icon(
            Icons.favorite,
            size: ScreenUtil().setSp(24),
            color: Colors.red,
          ),
          date: 'Yesterday',
        ),
      ],
    );
  }
}