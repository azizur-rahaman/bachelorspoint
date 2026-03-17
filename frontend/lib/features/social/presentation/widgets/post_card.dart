import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/social/domain/entities/post_entity.dart';
import 'package:bachelorspoint/features/social/presentation/providers/social_provider.dart';
import 'package:bachelorspoint/core/constants/constants.dart';
import 'package:bachelorspoint/features/social/presentation/widgets/like_animation.dart';
import 'package:bachelorspoint/core/widgets/place_holder_widgets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class PostCard extends StatefulWidget {
  final PostEntity post;
  const PostCard({
    super.key,
    required this.post,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLikeAnimating = false;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final socialProvider = context.read<SocialProvider>();
    final currentUserId = authProvider.user?.id ?? '';
    final isPostedByThisUser = widget.post.userId == currentUserId;
    final isLiked = widget.post.likes.contains(currentUserId);

    return Container(
      margin:
          isPostedByThisUser ? EdgeInsets.only(bottom: 5.h, top: 5.h) : null,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.w),
          color: isPostedByThisUser
              ? ColorManager.primary.withValues(alpha: 0.2)
              : null),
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
                  backgroundImage: NetworkImage(
                      widget.post.postUserProfileImageUrl.isNotEmpty
                          ? widget.post.postUserProfileImageUrl
                          : defaultUserAvatarNetwork),
                ),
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
                          widget.post.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                isPostedByThisUser
                    ? IconButton(
                        onPressed: () {
                          // TODO: Implement delete post in SocialProvider
                          Fluttertoast.showToast(msg: "Coming Soon...");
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
              socialProvider.toggleLike(widget.post.id);
              setState(() {
                isLikeAnimating = true;
              });
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (widget.post.postImageUrl.isNotEmpty)
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.35,
                    width: double.maxFinite,
                    child: CachedNetworkImage(
                        placeholder: (context, url) {
                          return const PlaceHolderWidget();
                        },
                        imageUrl: widget.post.postImageUrl,
                        imageBuilder:
                            (context, ImageProvider<Object> imageProvider) {
                          return DecoratedBox(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: imageProvider, fit: BoxFit.cover),
                            ),
                          );
                        }),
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
                isAnimating: isLiked,
                smallLike: true,
                child: IconButton(
                  icon: isLiked
                      ? const Icon(
                          Icons.favorite,
                          color: Colors.red,
                        )
                      : const Icon(
                          Icons.favorite_border,
                        ),
                  onPressed: () => socialProvider.toggleLike(widget.post.id),
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.comment_outlined,
                ),
                onPressed: () {
                  Fluttertoast.showToast(msg: "Coming Soon...");
                },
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
                    icon: const Icon(Icons.bookmark_border),
                    onPressed: () {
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
                      '${widget.post.likes.length} likes',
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
                            text: widget.post.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' ${widget.post.description}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: Text(
                    DateFormat.yMMMd().format(widget.post.datePublished),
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
