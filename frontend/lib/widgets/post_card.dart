import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/screens/social_media/comments_screen.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:bachelorspoint/widgets/like_animation.dart';
import 'package:bachelorspoint/widgets/place_holder_widgets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class PostCard extends StatefulWidget {
  final Map<String, dynamic> snap;
  const PostCard({
    super.key,
    required this.snap,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  int commentLen = 0;
  bool isLikeAnimating = false;

  String? profileImageLink;

  @override
  void initState() {
    super.initState();
    fetchProfileImageLink();
    fetchCommentLen();
  }

Future<void> fetchProfileImageLink()async{
  DocumentSnapshot docSnpa = await FirebaseFirestore.instance.collection('users').doc(widget.snap['uid']).get();
  profileImageLink = docSnpa['photoUrl'];
  
}

  Future<void> fetchCommentLen() async {
    try {
      QuerySnapshot snap = await FirebaseFirestore.instance
          .collection('posts')
          .doc(widget.snap['postId'])
          .collection('comments')
          .get();

          setState(() {
              commentLen = snap.docs.length;
          });
          
    } catch (err) {
      debugPrint("----> Error Found From fectchCommentLen(): $err");
    }

  }

  Future<void> deletePost(String postId) async {
    try {
      await FireStoreMethods().deletePost(postId);
    } catch (err) {
      debugPrint("----> Error Found From deletePost(): $err");
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isPostedByThisUser = widget.snap['uid'] == AuthMethods.uid;

    return Container(
      margin: isPostedByThisUser? EdgeInsets.only(bottom: 5.h, top: 5.h) : null,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
        color: isPostedByThisUser? ColorManager.primary.withValues(alpha: 0.2): null
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10.h,
      ),
      child: Column(
        children: [
          // HEADER SECTION OF THE POST
          Container(
            padding: EdgeInsets.symmetric(
              vertical: 4.h,
              horizontal: 16.w,
            ).copyWith(right: 0),
            child: Row(
              children: [

                 CircleAvatar(
                      radius: 16.w,
                      backgroundImage: NetworkImage(profileImageLink ?? defaultUserAvatarNetwork),
                    ),

                // CachedNetworkImage(
                //   placeholder: (context, url) {
                //     return SizedBox(
                //       height: 160.h,
                //       width: double.maxFinite,
                //       child: const PlaceHolderWidget());
                //   },
                //   imageUrl: widget.snap['postUserProfileImageUrl'].toString(),
                //   imageBuilder: (context, imageProvider) {
                    
                //    return CircleAvatar(
                //       radius: 16.w,
                //       backgroundImage: imageProvider
                //     );
                //   },
                //   ),

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 8.w,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.snap['name'].toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                widget.snap['uid'].toString() == AuthMethods.uid
                    ? IconButton(
                        onPressed: () {
                          showDialog(
                            useRootNavigator: false,
                            context: context,
                            builder: (context) {
                              return Dialog(
                                child: ListView(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 16.h),
                                    shrinkWrap: true,
                                    children: [
                                      'Delete',
                                    ]
                                        .map(
                                          (e) => InkWell(
                                              child: Padding(
                                                padding:
                                                     EdgeInsets.symmetric(
                                                        vertical: 12.h,
                                                        horizontal: 16.w),
                                                child: Text(e),
                                              ),
                                              onTap: () {
                                                deletePost(
                                                  widget.snap['postId']
                                                      .toString(),
                                                );
                                                // remove the dialog box
                                                Navigator.of(context).pop();
                                              }),
                                        )
                                        .toList()),
                              );
                            },
                          );
                        },
                        icon: const Icon(Icons.more_vert),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          // IMAGE SECTION OF THE POST
          GestureDetector(
            onDoubleTap: () {
              FireStoreMethods().likePost(
                widget.snap['postId'].toString(),
                AuthMethods.uid,
                widget.snap['likes'],
              );
              setState(() {
                isLikeAnimating = true;
              });
            },
            child: Stack(
              alignment: Alignment.center,
              children: [

//! Post Image Section

                 SizedBox(
                      height: MediaQuery.of(context).size.height * 0.35,
                      width: double.maxFinite,
                   child: CachedNetworkImage(
                    placeholder: (context, url) {
                      return const PlaceHolderWidget();
                    },
                    imageUrl: widget.snap['postImageUrl'].toString(),
                    imageBuilder: (context, ImageProvider<Object> imageProvider) {
                      
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                          ),
                        );
                    }
                    ),
                 ),
  

                
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: isLikeAnimating ? 1 : 0,
                  child: LikeAnimation(
                    isAnimating: isLikeAnimating,
                    duration: const Duration(
                      milliseconds: 400,
                    ),
                    onEnd: () {
                      setState(() {
                        isLikeAnimating = false;
                      });
                    },
                    child: Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 100.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // LIKE, COMMENT SECTION OF THE POST
          Row(
            children: <Widget>[
              LikeAnimation(
                isAnimating: widget.snap['likes'].contains(AuthMethods.uid),
                smallLike: true,
                child: IconButton(
                  icon: widget.snap['likes'].contains(AuthMethods.uid)
                      ? const Icon(
                          Icons.favorite,
                          color: Colors.red,
                        )
                      : const Icon(
                          Icons.favorite_border,
                        ),
                  onPressed: () => FireStoreMethods().likePost(
                    widget.snap['postId'].toString(),
                    AuthMethods.uid,
                    widget.snap['likes'],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.comment_outlined,
                ),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CommentsScreen(
                      postId: widget.snap['postId'].toString(),
                    ),
                  ),
                ),
              ),
              IconButton(
                  icon: const Icon(
                    Icons.send,
                  ),
                  onPressed: () {
                    Fluttertoast.showToast(msg: "Coming Soon...");
                  }),
              Expanded(
                  child: Align(
                alignment: Alignment.bottomRight,
                child: IconButton(
                    icon: const Icon(Icons.bookmark_border), onPressed: () {
                      Fluttertoast.showToast(msg: "Coming Soon...");
                    }),
              ))
            ],
          ),
          //DESCRIPTION AND NUMBER OF COMMENTS
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DefaultTextStyle(
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(fontWeight: FontWeight.w800),
                    child: Text(
                      '${widget.snap['likes'].length} likes',
                      style: Theme.of(context).textTheme.bodyMedium,
                    )),
                Padding(
                  padding: EdgeInsets.only(
                    top: 8.h,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(color: ColorManager.primary),
                        children: [
                          TextSpan(
                            text: widget.snap['name'].toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' ${widget.snap['description']}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                InkWell(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Text(
                      'View all $commentLen comments',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorManager.secondary,
                      ),
                    ),
                  ),
                  onTap: () {
                    
                    Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => CommentsScreen(
                        postId: widget.snap['postId'].toString(),
                      ),
                      ),
                    );

                  }
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: Text(
                    DateFormat.yMMMd()
                        .format(widget.snap['datePublished'].toDate()),
                    style: const TextStyle(
                      color: ColorManager.secondary,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
