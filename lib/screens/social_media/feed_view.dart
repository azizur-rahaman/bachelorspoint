import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/screens/social_media/add_post_screen.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:bachelorspoint/widgets/place_holder_widgets.dart';
import 'package:bachelorspoint/widgets/post_card.dart';
import 'package:bachelorspoint/widgets/story_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


class FeedView extends StatefulWidget {
  const FeedView({Key? key}) : super(key: key);

  @override
  State<FeedView> createState() => _FeedViewState();
}

class _FeedViewState extends State<FeedView> {

  // BannerAd? _bannerAd;

  @override
  void initState() {
    super.initState();

    // _createBannerAd();

  }


  // void _createBannerAd(){
  //     _bannerAd = BannerAd(size: AdSize.banner, adUnitId: testBannerAdUnitId, 
  //     listener: BannerAdListener(
  //       onAdLoaded: (_) => print('Ad loaded.'),
  //       onAdFailedToLoad: (ad, error) => print('Ad failed to load: $error'),
  //     ), request: AdRequest());

  //     _bannerAd?.load();

  // }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
    
      appBar: AppBar(
            backgroundColor: ColorManager.thirdColor,
              centerTitle: false,
              title: SvgPicture.asset(
                'assets/images/bachelorspoint.svg',
                height: 32,
              ),
               actions: [
          IconButton(
            onPressed: () {
              Fluttertoast.showToast(msg: "Coming Soon...");
            },
            icon: const Icon(FontAwesomeIcons.bell)),
          SizedBox(width: 20.w),
          IconButton(
            onPressed: (){
              Fluttertoast.showToast(msg: "Coming Soon...");
            },
            icon: const FaIcon(FontAwesomeIcons.message)),
          SizedBox(width: 20.w),
          ],
            ),
      body: Padding(
        padding: EdgeInsets.only(left: 10.w, right: 10.w),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('posts').snapshots(),
          builder: (context,
              AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return PlaceHolderWidget();
            }
            return _buildPostCardSection(snapshot,width);
          },
        ),
      ),
    
    floatingActionButton: FloatingActionButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPostScreen()));
    },
    child: const Icon(Icons.add, color: Colors.white)
    
    ),
    );
    
  }

  _buildStorySection(){
    return Story();
  }


  _buildPostCardSection(snapshot, width){
    int dataLength = snapshot.data?.docs.length ?? 0;

    return ListView.builder(
            shrinkWrap: false,
            itemCount: dataLength,
            itemBuilder: (ctx, index) {
              
     

              // if(index == 1 && _bannerAd != null) _bannerAddWidget();

              return PostCard(
              snap: snapshot.data!.docs[dataLength - 1 - index].data(),
            );
            }
          );
  }

  // _bannerAddWidget(){
  //   return Container(
  //     color: Colors.red,
            
  //           child: AdWidget(ad: _bannerAd!));
  // }
  
}
