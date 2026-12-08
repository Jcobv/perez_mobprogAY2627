import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/Avengers.jpg'),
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
                        CircleAvatar(
                          radius: 50,
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/ME.jpg',
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              alignment: const Alignment(0, -0.09),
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
                      text: 'Ron Jacob Perez',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '700K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '100',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        NewsFeedCard(
          userName: 'Ron Jacob Perez',
          postContent: 'NU ALLSTARS 2026',
          numOfLikes: 57,
          date: 'June 12',
          hasImage: true,
          imagePath: 'assets/images/NU ALLSTAR.jpg',
          profileImagePath: 'assets/images/ME.jpg',
        ),
        NewsFeedCard(
          userName: 'Ron Jacob Perez',
          postContent: 'WCE NIKE 2025',
          numOfLikes: 100,
          date: 'October 7',
          hasImage: true,
          imagePath: 'assets/images/WCE Nike.jpg',
          profileImagePath: 'assets/images/ME.jpg',
        ),
        NewsFeedCard(
          userName: 'Ron Jacob Perez',
          postContent: 'CHAMPIONS TRIWIZARD TOURNAMENT: KAHIT ANO NA',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imagePath: 'assets/images/Kahit ano na.jpg',
          profileImagePath: 'assets/images/ME.jpg',
        ),
        NewsFeedCard(
          userName: 'Ron Jacob Perez',
          postContent: 'CRG CHAMPIONS',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imagePath: 'assets/images/WCE Nike2.jpg',
          profileImagePath: 'assets/images/ME.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Lives in',
          post: 'Quezon City',
          description: 'Philippines',
          icon: Icon(Icons.location_on, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'From',
          post: 'Manila',
          description: 'Philippines',
          icon: Icon(Icons.home, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Birthday',
          post: 'November 7',
          description: 'Date of birth',
          icon: Icon(Icons.cake, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Gender',
          post: 'Male',
          description: 'About me',
          icon: Icon(Icons.person, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Education',
          post: 'National University Philippines',
          description: 'August 4, 2024 - Present',
          imageUrl: 'assets/images/NU.png',
        ),
        CustomInformation(
          name: 'Instagram',
          post: '@rjay_cob',
          description: 'Contact info',
          icon: Icon(Icons.alternate_email, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Instagram',
          post: '@supr.boyy',
          description: 'Contact info',
          icon: Icon(Icons.alternate_email, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    final List<String> photos = [
      'assets/images/ME.jpg',
      'assets/images/CYAN.jpg',
      'assets/images/NU ALLSTAR.jpg',
      'assets/images/WCE Nike.jpg',
      'assets/images/Kahit ano na.jpg',
      'assets/images/WCE Nike2.jpg',
      'assets/images/Papoy.jpg',
      'assets/images/Avengers.jpg',
    ];

    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, i) {
        return Image(
          image: smartImage(photos[i]),
          fit: BoxFit.cover,
        );
      },
    );
  }
}
