import '../widgets/custom_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/post_card.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String? imageUrl;
  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(25),
            backgroundImage: smartImage(imageUrl),
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

class CustomInformation extends StatelessWidget {
  final String name, post, description;
  final String? imageUrl;
  final Widget? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final ImageProvider? img = imageUrl == null
        ? null
        : (imageUrl!.startsWith('http')
              ? NetworkImage(imageUrl!)
              : AssetImage(imageUrl!) as ImageProvider);

    return ListTile(
      leading:
          icon ??
          CircleAvatar(radius: ScreenUtil().setSp(22), backgroundImage: img),
      title: CustomText(
        text: name,
        fontSize: ScreenUtil().setSp(12),
        color: Colors.grey,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: post,
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          CustomText(
            text: description,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
