import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final notifications = const [
    {
      'name': 'Cyrus Robles',
      'post': 'Flutter UI Workshop',
      'description': 'Liked your recent post about mobile layouts.'
    },
    {
      'name': 'Roben Juanatas',
      'post': 'ICpEP-NCR Holiday Kickoff',
      'description': 'Mentioned you in an event announcement.'
    },
    {
      'name': 'Maria Santos',
      'post': 'Capstone Defense Prep',
      'description': 'Commented on your project timeline update.'
    },
    {
      'name': 'John Reyes',
      'post': 'Dart Null Safety Tips',
      'description': 'Shared your post with the BSIT study group.'
    },
    {
      'name': 'Angela Cruz',
      'post': 'UI/UX Color Systems',
      'description': 'Reacted to your design system showcase.'
    },
    {
      'name': 'Kevin Mendoza',
      'post': 'Database Normalization',
      'description': 'Replied to your comment on SQL indexing.'
    },
    {
      'name': 'Patricia Lim',
      'post': 'Hackathon Registration',
      'description': 'Invited you to join the mobile app track.'
    },
    {
      'name': 'Daniel Garcia',
      'post': 'State Management Guide',
      'description': 'Liked your breakdown on Provider vs setState.'
    },
    {
      'name': 'Sophia Tan',
      'post': 'Campus Tech Talk',
      'description': 'Tagged you in photos from the seminar.'
    },
    {
      'name': 'Mark Villanueva',
      'post': 'Git Branching Workflow',
      'description': 'Commented: Thanks for the clean branch guide!'
    },
    {
      'name': 'Clarissa Gomez',
      'post': 'Responsive Widgets',
      'description': 'Liked your ScreenUtil setup example.'
    },
    {
      'name': 'Rafael Bautista',
      'post': 'REST API Integration',
      'description': 'Shared your backend connection snippet.'
    },
    {
      'name': 'Bianca Aquino',
      'post': 'Figma Prototyping',
      'description': 'Commented on your wireframe feedback.'
    },
    {
      'name': 'Joshua Navarro',
      'post': 'Cisco Packet Tracer Lab',
      'description': 'Mentioned you in a networking study thread.'
    },
    {
      'name': 'Katrina Ramos',
      'post': 'Midterm Reviewer',
      'description': 'Liked your summary notes on ListView.'
    },
    {
      'name': 'Gabriel Flores',
      'post': 'Dark Mode Themes',
      'description': 'Replied to your color palette recommendation.'
    },
    {
      'name': 'Nicole Mercado',
      'post': 'CCIT General Assembly',
      'description': 'Invited you to the upcoming student assembly.'
    },
    {
      'name': 'Christian Torres',
      'post': 'Java Swing to Flutter',
      'description': 'Commented on your desktop vs mobile comparison.'
    },
    {
      'name': 'Hannah Morales',
      'post': 'Code Review Checklist',
      'description': 'Liked your clean code formatting tips.'
    },
    {
      'name': 'Adrian Salazar',
      'post': 'Final Project Pitch',
      'description': 'Shared your app demo preview.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}