import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/social/presentation/providers/social_provider.dart';
import 'package:bachelorspoint/features/social/presentation/pages/add_post_page.dart';
import 'package:bachelorspoint/core/widgets/place_holder_widgets.dart';
import 'package:bachelorspoint/features/social/presentation/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SocialProvider>().getFeed();
    });
  }

  @override
  Widget build(BuildContext context) {
    final socialProvider = context.watch<SocialProvider>();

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
              icon: const FaIcon(FontAwesomeIcons.bell)),
          SizedBox(width: 20.w),
          IconButton(
              onPressed: () {
                Fluttertoast.showToast(msg: "Coming Soon...");
              },
              icon: const FaIcon(FontAwesomeIcons.message)),
          SizedBox(width: 20.w),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: socialProvider.isLoading && socialProvider.posts.isEmpty
            ? const PlaceHolderWidget()
            : RefreshIndicator(
                onRefresh: () => socialProvider.getFeed(),
                child: _buildPostCardSection(socialProvider),
              ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const AddPostPage()));
          },
          child: const Icon(Icons.add, color: Colors.white)),
    );
  }

  Widget _buildPostCardSection(SocialProvider socialProvider) {
    if (socialProvider.posts.isEmpty && !socialProvider.isLoading) {
      return Center(
        child: Text("No posts yet", style: TextStyle(fontSize: 16.sp)),
      );
    }

    return ListView.builder(
        itemCount: socialProvider.posts.length,
        itemBuilder: (ctx, index) {
          return PostCard(
            post: socialProvider.posts[index],
          );
        });
  }
}
