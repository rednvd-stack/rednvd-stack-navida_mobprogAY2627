import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  Widget _buildProfileAvatar() {
    final String trimmed = widget.profileImageUrl.trim();
    if (trimmed.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.grey[300],
        child: Icon(
          Icons.person,
          size: ScreenUtil().setSp(22),
          color: Colors.grey[700],
        ),
      );
    }

    final bool isNetwork =
        trimmed.startsWith('http://') || trimmed.startsWith('https://');

    return ClipOval(
      child: isNetwork
          ? Image.network(
              trimmed,
              width: ScreenUtil().setSp(40),
              height: ScreenUtil().setSp(40),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => CircleAvatar(
                radius: ScreenUtil().setSp(20),
                backgroundColor: Colors.grey[300],
                child: const Icon(Icons.person, color: Colors.grey),
              ),
            )
          : Image.asset(
              trimmed,
              width: ScreenUtil().setSp(40),
              height: ScreenUtil().setSp(40),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => CircleAvatar(
                radius: ScreenUtil().setSp(20),
                backgroundColor: Colors.grey[300],
                child: const Icon(Icons.person, color: Colors.grey),
              ),
            ),
    );
  }

  Widget _buildPostImage() {
    final String trimmed = widget.imageUrl.trim();
    if (trimmed.isEmpty) {
      return const SizedBox.shrink();
    }

    final bool isNetwork =
        trimmed.startsWith('http://') || trimmed.startsWith('https://');

    return Padding(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(10)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: isNetwork
            ? Image.network(
                trimmed,
                width: double.infinity,
                height: ScreenUtil().setHeight(200),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: ScreenUtil().setHeight(150),
                  color: Colors.grey[200],
                  alignment: Alignment.center,
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              )
            : Image.asset(
                trimmed,
                width: double.infinity,
                height: ScreenUtil().setHeight(200),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: ScreenUtil().setHeight(150),
                  color: Colors.grey[200],
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_not_supported, color: Colors.grey),
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(10),
        vertical: ScreenUtil().setHeight(6),
      ),
      color: Colors.white,
      elevation: 1,
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildProfileAvatar(),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(4)),
                          Icon(
                            Icons.public,
                            size: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(14),
              color: Colors.black,
            ),
            _buildPostImage(),
            SizedBox(height: ScreenUtil().setHeight(10)),
            const Divider(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _isLiked = !_isLiked;
                      _likes += _isLiked ? 1 : -1;
                    });
                  },
                  icon: Icon(
                    _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    size: ScreenUtil().setSp(18),
                    color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                  ),
                  label: CustomText(
                    text: '$_likes',
                    fontSize: ScreenUtil().setSp(12),
                    color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.comment_outlined,
                    size: ScreenUtil().setSp(18),
                    color: FB_DARK_PRIMARY,
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.share_outlined,
                    size: ScreenUtil().setSp(18),
                    color: FB_DARK_PRIMARY,
                  ),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}