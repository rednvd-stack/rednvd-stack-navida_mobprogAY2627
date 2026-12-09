import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(200),
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos/seed/navida_cover/800/400',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 46,
                            backgroundImage: NetworkImage(
                              'https://picsum.photos/seed/navida_avatar/300/300',
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Alfred Navida',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '2.4K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '318',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonType: 'elevated',
                          buttonName: _isFollowing ? 'Following' : 'Follow',
                          fontColor: Colors.black,
                          onPressed: () {
                            setState(() {
                              _isFollowing = !_isFollowing;
                            });
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          fontColor: Colors.black,
                          outlineColor: FB_DARK_PRIMARY,
                          onPressed: () {},
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    TabBar(
                      indicatorColor: FB_DARK_PRIMARY,
                      labelColor: FB_DARK_PRIMARY,
                      unselectedLabelColor: Colors.grey,
                      tabs: [
                        Tab(
                          child: CustomText(
                            text: 'Posts',
                            fontSize: ScreenUtil().setSp(14),
                            color: FB_DARK_PRIMARY,
                          ),
                        ),
                        Tab(
                          child: CustomText(
                            text: 'About',
                            fontSize: ScreenUtil().setSp(14),
                            color: FB_DARK_PRIMARY,
                          ),
                        ),
                        Tab(
                          child: CustomText(
                            text: 'Photos',
                            fontSize: ScreenUtil().setSp(14),
                            color: FB_DARK_PRIMARY,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: ScreenUtil().setHeight(520),
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return SingleChildScrollView(
      child: Column(
        children: const [
          PostCard(
            userName: 'Alfred Navida',
            postContent:
                'Quiet foggy morning surrounded by trees before heading to class.',
            numOfLikes: 128,
            date: 'December 5',
            imageUrl: 'https://picsum.photos/seed/navida_post1/600/400',
            profileImageUrl: 'https://picsum.photos/seed/navida_avatar/300/300',
          ),
          PostCard(
            userName: 'Alfred Navida',
            postContent:
                'Taking a slow walk down this quiet cobblestone alley.',
            numOfLikes: 94,
            date: 'December 3',
            imageUrl: 'https://picsum.photos/seed/navida_post2/600/400',
            profileImageUrl: 'https://picsum.photos/seed/navida_avatar/300/300',
          ),
          PostCard(
            userName: 'Alfred Navida',
            postContent:
                'Throwback owl shot from my gallery—still looks sharp.',
            numOfLikes: 76,
            date: 'November 29',
            imageUrl: 'assets/images/download.jpg',
            profileImageUrl: 'assets/images/download.jpg',
          ),
        ],
      ),
    );
  }

  Widget _about() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const CustomInformation(
            name: 'Studies at',
            post: 'National University Manila',
            description: 'BSIT',
            imageUrl: 'assets/images/NUCCITLogo_Black.png',
          ),
          CustomInformation(
            name: 'Lives in',
            post: 'Manila, Philippines',
            description: '',
            icon: Icon(
              Icons.location_on,
              size: ScreenUtil().setSp(28),
              color: FB_DARK_PRIMARY,
            ),
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    const List<String> photoUrls = [
      'https://picsum.photos/seed/navida_gal1/400/400',
      'https://picsum.photos/seed/navida_gal2/400/400',
      'https://picsum.photos/seed/navida_gal3/400/400',
      'https://picsum.photos/seed/navida_gal4/400/400',
      'https://picsum.photos/seed/navida_gal5/400/400',
      'https://picsum.photos/seed/navida_gal6/400/400',
    ];

    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: photoUrls.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            photoUrls[index],
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[300],
              child: const Icon(Icons.broken_image, color: Colors.grey),
            ),
          ),
        );
      },
    );
  }
}