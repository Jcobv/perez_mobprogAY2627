import '../widgets/custom_info.dart' as notif;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifs = [
    {
      'name': 'Ron Jacob Perez',
      'post': 'Avengers: Doomsday',
      'description': 'You liked your own post',
      'image': 'assets/images/ME.jpg',
    },
    {
      'name': 'Tony Stark',
      'post': 'I am Ironman',
      'description': 'Shared your post',
      'image': 'assets/images/Tony.jpg',
    },
    {
      'name': 'Maria Santos',
      'post': 'Arf arf arf arf',
      'description': 'Commented on your post',
      'image': '',
    },
    {
      'name': 'Hawkeye',
      'post': 'Just cannot seem to miss',
      'description': 'Liked your post',
      'image': 'https://picsum.photos/id/237/200/200',
    },
    {
      'name': 'Hulk',
      'post': 'Take the stairs. Hate the stairs. So many stairs.',
      'description': 'Liked your post',
      'image': 'assets/images/Hulk.jpg',
    },
    {
      'name': 'Steve Rogers',
      'post': 'I can do this all day.',
      'description': 'Commented on your post',
      'image': 'assets/images/Steve Rogers.jpg',
    },
    {
      'name': 'Black Widow',
      'post': 'Weekend vibes',
      'description': 'Liked your post',
      'image': 'assets/images/Black Widow.jpg',
    },
    {
      'name': 'Andrew Garfield',
      'post': 'New project idea',
      'description': 'Liked your post',
      'image': 'assets/images/Andrew Garfield.jpg',
    },
    {
      'name': 'Miles Morales',
      'post': 'Almost finals week',
      'description': 'Commented on your post',
      'image': 'assets/images/Spidermiles.jpg',
    },
    {
      'name': 'Daredevil',
      'post': 'Happy holidays everyone',
      'description': 'Liked your post',
      'image': 'assets/images/Daredevil.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: notifs.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) => notif.Notification(
          name: notifs[i]['name']!,
          post: notifs[i]['post']!,
          description: notifs[i]['description']!,
          imageUrl: notifs[i]['image'],
        ),
      ),
    );
  }
}
