import '../widgets/custom_info.dart' as notif;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<Map<String, String>> notifications = [
    {
      'name': 'NBA',
      'post': 'Updated Standings',
      'description': 'Just now',
      'imagePath': 'assets/images/nba_profile.jpg',
    },
    {
      'name': 'Nvidia',
      'post': 'Bumalik na ko erp',
      'description': 'Just now',
      'imagePath': 'https://picsum.photos/id/1005/200/200',
    },
    {
      'name': 'Dunkin Donuts',
      'post': 'Bibili ka? o bibili ka',
      'description': '4 mins ago',
      'imagePath': 'assets/images/dunkin_profile.jpeg',
    },
    {
      'name': 'Mcdo',
      'post': 'Bagong branch sa tacloban',
      'description': '20 mins ago',
      'imagePath': 'assets/images/mcdo_profile.jpg',
    },
    {
      'name': 'Dr. Doom',
      'post': 'I AM DOOM!!',
      'description': '26 mins ago',
      'imagePath': 'assets/images/doom_profile.jpg',
    },
    {
      'name': 'KFC',
      'post': 'Collect them all',
      'description': '45 mins ago',
      'imagePath': 'assets/images/kfc_profile.jpg',
    },
    {
      'name': 'Kyrie Irving',
      'post': 'Panalo na naman?',
      'description': '21 hrs ago',
      'imagePath': 'assets/images/kyrie_profile.jpg',
    },
    {
      'name': 'Cooper Flagg',
      'post': 'MVP!!',
      'description': '22 hrs ago',
      'imagePath': 'assets/images/cooper_profile.jpg',
    },
    {
      'name': 'Peter Parker',
      'post': 'Di nag aaya, gusto ko sumali sa movie',
      'description': 'November 27',
      'imagePath': 'assets/images/peter_profile.jpg',
    },
    {
      'name': 'Tony Stark',
      'post': 'Panahon na para maging kalaban',
      'description': 'November 25',
      'imagePath': 'assets/images/tony_profile.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imagePath: item['imagePath'] ?? '',
          );
        },
      ),
    );
  }
}
