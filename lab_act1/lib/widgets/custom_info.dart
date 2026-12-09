import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Icon? icon;
  final String date;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
    this.date = '',
  });

  Widget _buildLeadingVisual() {
    if (icon != null) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(24),
        backgroundColor: Colors.grey[200],
        child: icon,
      );
    }

    final String trimmedUrl = imageUrl.trim();
    if (trimmedUrl.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(24),
        backgroundColor: Colors.grey[300],
        child: Icon(
          Icons.person,
          size: ScreenUtil().setSp(24),
          color: Colors.grey[700],
        ),
      );
    }

    final bool isNetwork =
        trimmedUrl.startsWith('http://') || trimmedUrl.startsWith('https://');

    return ClipOval(
      child: isNetwork
          ? Image.network(
              trimmedUrl,
              width: ScreenUtil().setSp(48),
              height: ScreenUtil().setSp(48),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: ScreenUtil().setSp(48),
                height: ScreenUtil().setSp(48),
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, color: Colors.grey),
              ),
            )
          : Image.asset(
              trimmedUrl,
              width: ScreenUtil().setSp(48),
              height: ScreenUtil().setSp(48),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: ScreenUtil().setSp(48),
                height: ScreenUtil().setSp(48),
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, color: Colors.grey),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(15),
        vertical: ScreenUtil().setHeight(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeadingVisual(),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(15),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
                if (description.trim().isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ],
                if (date.trim().isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: Colors.grey),
        ],
      ),
    );
  }
}