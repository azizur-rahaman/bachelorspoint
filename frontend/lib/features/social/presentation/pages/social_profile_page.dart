import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/social/presentation/providers/social_provider.dart';
import 'package:bachelorspoint/features/social/presentation/widgets/follow_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

const String personImage = "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";

class ProfileScreen extends StatefulWidget {
  final String uid;
  const ProfileScreen({super.key, required this.uid});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SocialProvider>().getFeed();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final socialProvider = context.watch<SocialProvider>();
    
    // For now, if it's the current user, we use their auth data
    final isMe = authProvider.user?.id == widget.uid;
    final displayName = isMe ? authProvider.user?.name ?? 'User' : 'User';
    final displayPhoto = isMe ? authProvider.user?.photoUrl ?? personImage : personImage;
    
    final userPosts = socialProvider.posts.where((post) => post.userId == widget.uid).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(displayName),
        centerTitle: false,
      ),
      body: socialProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.grey,
                            backgroundImage: NetworkImage(displayPhoto),
                            radius: 40.w,
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    buildStatColumn(userPosts.length, "posts"),
                                    buildStatColumn(0, "followers"),
                                    buildStatColumn(0, "following"),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    if (isMe)
                                      FollowButton(
                                        text: 'Sign Out',
                                        backgroundColor: ColorManager.primary,
                                        textColor: Colors.white,
                                        borderColor: Colors.grey,
                                        function: () async {
                                          final navigator = Navigator.of(context);
                                          await authProvider.logout();
                                          if (mounted) {
                                            navigator.popUntil((route) => route.isFirst);
                                          }
                                        },
                                      )
                                    else
                                      FollowButton(
                                        text: 'Follow',
                                        backgroundColor: Colors.blue,
                                        textColor: Colors.white,
                                        borderColor: Colors.blue,
                                        function: () {
                                          Fluttertoast.showToast(msg: "Coming Soon...");
                                        },
                                      )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 15.h),
                        child: Text(
                          displayName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: userPosts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 1.5,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final post = userPosts[index];
                    return SizedBox(
                      child: Image(
                        image: NetworkImage(post.postImageUrl),
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                )
              ],
            ),
    );
  }

  Column buildStatColumn(int num, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          num.toString(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
