import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String userAvatar;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String? imagePath;
  final bool squareImage;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.userAvatar,
    required this.postContent,
    required this.date,
    this.numOfLikes = 200,
    this.numOfComments = 42,
    this.numOfShares = 5,
    this.hasImage = false,
    this.imagePath,
    this.squareImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: hasImage ? imagePath ?? '' : '',
                profileImageUrl: userAvatar,
              ),
            ),
          );
        },
        child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Avatar, Name, Date
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ClipOval(
                  child: buildAppImage(
                    userAvatar,
                    width: ScreenUtil().setSp(40),
                    height: ScreenUtil().setSp(40),
                    fallbackIcon: Icons.person_outline,
                  ),
                ),

                SizedBox(width: ScreenUtil().setWidth(10)),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),

                    Row(
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),

                        SizedBox(width: ScreenUtil().setWidth(3)),

                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),

                const Spacer(),

                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            // Dynamic Media / Placeholder
            if (hasImage)
              squareImage
                  ? AspectRatio(
                      aspectRatio: 1,
                      child: buildAppImage(imagePath, width: double.infinity),
                    )
                  : buildAppImage(
                      imagePath,
                      width: double.infinity,
                      height: ScreenUtil().setHeight(200),
                    ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            // 1. Stats Row (Likes, Comments, Shares count)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: numOfLikes.toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey.shade700,
                ),

                Row(
                  children: [
                    CustomText(
                      text: '$numOfComments Comments',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),

                    SizedBox(width: ScreenUtil().setWidth(10)),

                    CustomText(
                      text: '$numOfShares Shares',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade700,
                    ),
                  ],
                ),
              ],
            ),

            const Divider(thickness: 1),

            // 2. Enhancement 3: Widget-based Action Buttons Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.thumb_up_alt_outlined,
                    color: Colors.grey.shade700,
                    size: ScreenUtil().setSp(18),
                  ),
                  label: CustomText(
                    text: 'Like',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade700,
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.grey.shade700,
                    size: ScreenUtil().setSp(18),
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade700,
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.redo_outlined,
                    color: Colors.grey.shade700,
                    size: ScreenUtil().setSp(18),
                  ),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),

            const Divider(thickness: 1),

            // 3. Most relevant filter
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomText(
                  text: 'Most relevant',
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.bold,
                ),

                Icon(
                  Icons.arrow_drop_down,
                  color: Colors.grey.shade700,
                  size: ScreenUtil().setSp(20),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),

            // 4. Comment Input Bar
            Row(
              children: [
                ClipOval(
                  child: buildAppImage(
                    'assets/images/jb.jpg',
                    width: ScreenUtil().setSp(30),
                    height: ScreenUtil().setSp(30),
                    fallbackIcon: Icons.person_outline,
                  ),
                ),

                SizedBox(width: ScreenUtil().setWidth(8)),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(12),
                      vertical: ScreenUtil().setHeight(8),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                        ),

                        Icon(
                          Icons.sticky_note_2_outlined,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(16),
                        ),

                        SizedBox(width: ScreenUtil().setWidth(6)),

                        Icon(
                          Icons.sentiment_satisfied_alt_outlined,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(16),
                        ),

                        SizedBox(width: ScreenUtil().setWidth(6)),

                        Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(16),
                        ),

                        SizedBox(width: ScreenUtil().setWidth(6)),

                        Icon(
                          Icons.gif_box_outlined,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(16),
                        ),

                        SizedBox(width: ScreenUtil().setWidth(6)),

                        Icon(
                          Icons.face_outlined,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            // 5. View comments footer
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
      ),
    );
  }
}

// Shared image loader for asset and network images.
Widget buildAppImage(
  String? path, {
  double? width,
  double? height,
  IconData fallbackIcon = Icons.image_not_supported_outlined,
}) {
  final imagePath = path?.trim() ?? '';
  if (imagePath.isEmpty) {
    return _postImageFallback(width, height, fallbackIcon);
  }

  final uri = Uri.tryParse(imagePath);
  final isNetworkImage =
      uri != null &&
      (uri.scheme.toLowerCase() == 'http' ||
          uri.scheme.toLowerCase() == 'https') &&
      uri.host.isNotEmpty;
  if (isNetworkImage) {
    return Image.network(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          _postImageFallback(width, height, fallbackIcon),
    );
  }

  return Image.asset(
    imagePath,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) =>
        _postImageFallback(width, height, fallbackIcon),
  );
}

Widget _postImageFallback(
  double? width,
  double? height,
  IconData fallbackIcon,
) {
  return Container(
    width: width,
    height: height,
    color: Colors.grey.shade200,
    alignment: Alignment.center,
    child: Icon(fallbackIcon, color: Colors.grey.shade600),
  );
}