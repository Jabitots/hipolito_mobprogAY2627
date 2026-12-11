import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<Map<String, String>> notifications = [
    {
      'name': 'NBA',
      'post': 'a new photo',
      'description': 'Updated Standings',
      'date': 'Just now',
      'likes': '100',
      'profileImageUrl': 'assets/images/nba_profile.jpg',
      'imageUrl': 'assets/images/nba_post.jpg',
    },
    {
      'name': 'Nvidia',
      'post': 'a new photo',
      'description': 'Bumalik na ko erp',
      'date': 'Just now',
      'likes': '10',
      'profileImageUrl': 'https://picsum.photos/id/1005/200/200',
      'imageUrl': 'assets/images/nvidia_post.jpg',
    },
    {
      'name': 'Dunkin Donuts',
      'post': 'a new photo',
      'description': 'Bibili ka? o bibili ka',
      'date': '4 mins ago',
      'likes': '40',
      'profileImageUrl': 'assets/images/dunkin_profile.jpeg',
      'imageUrl': 'assets/images/dunkin_post.jpg',
    },
    {
      'name': 'Mcdo',
      'post': 'a new photo',
      'description': 'Bagong branch sa tacloban',
      'date': '20 mins ago',
      'likes': '100',
      'profileImageUrl': 'assets/images/mcdo_profile.jpg',
      'imageUrl': 'assets/images/mcdo_post.jpg',
    },
    {
      'name': 'Dr. Doom',
      'post': 'a new photo',
      'description': 'I AM DOOM!!',
      'date': '26 mins ago',
      'likes': '995',
      'profileImageUrl': 'assets/images/doom_profile.jpg',
      'imageUrl': 'assets/images/doom_post.jpg',
    },
    {
      'name': 'KFC',
      'post': 'a new photo',
      'description': 'Collect them all',
      'date': '45 mins ago',
      'likes': '80',
      'profileImageUrl': 'assets/images/kfc_profile.jpg',
      'imageUrl': 'assets/images/kfc_post.jpg',
    },
    {
      'name': 'Kyrie Irving',
      'post': 'a new photo',
      'description': 'Panalo na naman?',
      'date': '21 hrs ago',
      'likes': '890',
      'profileImageUrl': 'assets/images/kyrie_profile.jpg',
      'imageUrl': 'assets/images/kyrie_post.jpg',
    },
    {
      'name': 'Cooper Flagg',
      'post': 'a new photo',
      'description': 'MVP!!',
      'date': '22 hrs ago',
      'likes': '550',
      'profileImageUrl': 'assets/images/cooper_profile.jpg',
      'imageUrl': 'assets/images/cooper_post.jpg',
    },
    {
      'name': 'Peter Parker',
      'post': 'a new photo',
      'description': 'Di nag aaya, gusto ko sumali sa movie',
      'date': 'November 27',
      'likes': '967',
      'profileImageUrl': 'assets/images/peter_profile.jpg',
      'imageUrl': 'assets/images/peter_post.jpg',
    },
    {
      'name': 'Tony Stark',
      'post': 'a new photo',
      'description': 'Panahon na para maging kalaban',
      'date': 'November 25',
      'likes': '700',
      'profileImageUrl': 'assets/images/tony_profile.jpg',
      'imageUrl': 'assets/images/tony_post.jpg',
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
          return CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            date: item['date']!,
            numOfLikes: int.parse(item['likes']!),
            profileImageUrl: item['profileImageUrl'] ?? '',
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}