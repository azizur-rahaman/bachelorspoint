import 'dart:typed_data';

import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/social/presentation/providers/social_provider.dart';
import 'package:bachelorspoint/core/constants/constants.dart';
import 'package:bachelorspoint/core/utils/image_picker_service.dart';
import 'package:bachelorspoint/core/widgets/submit_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class AddPostPage extends StatefulWidget {
  const AddPostPage({super.key});

  @override
  State<AddPostPage> createState() => _AddPostPageContentState();
}

class _AddPostPageContentState extends State<AddPostPage> {
  Uint8List? _file;
  final TextEditingController _descriptionController = TextEditingController();

  void postMedia(SocialProvider socialProvider, AuthProvider authProvider) async {
    if (_file == null || _descriptionController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Image or Description is Empty");
      return;
    }

    try {
      // 1. Upload image
      final imageUrl = await socialProvider.uploadImage(_file!);
      if (imageUrl == null) {
        Fluttertoast.showToast(msg: "Image upload failed: ${socialProvider.error}");
        return;
      }

      // 2. Create post
      final success = await socialProvider.createPost(
        _descriptionController.text,
        imageUrl,
        authProvider.user?.photoUrl ?? defaultUserAvatarNetwork,
      );

      if (success) {
        if (mounted) {
          Fluttertoast.showToast(msg: "Success", textColor: Colors.green);
          Navigator.pop(context);
        }
      } else {
        Fluttertoast.showToast(msg: "Failed to create post: ${socialProvider.error}");
      }
    } catch (err) {
      Fluttertoast.showToast(msg: err.toString());
    }
  }

  void clearImage() {
    setState(() {
      _file = null;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final socialProvider = context.watch<SocialProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.thirdColor,
        title: const Text("Add Post"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
              top: 20.w,
              right: 20.w,
              left: 20.w,
              bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: Column(
            children: [
              socialProvider.isLoading
                  ? const LinearProgressIndicator()
                  : const Padding(padding: EdgeInsets.only(top: 0.0)),
              const Divider(),
              _file == null
                  ? _buildUploadFileSection()
                  : SizedBox(
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(
                          decoration: BoxDecoration(
                              image: DecorationImage(
                            fit: BoxFit.cover,
                            alignment: FractionalOffset.topCenter,
                            image: MemoryImage(_file!),
                          )),
                        ),
                      ),
                    ),
              SizedBox(height: 10.h),
              SizedBox(
                child: TextField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                      hintText: "Write a caption...", border: InputBorder.none),
                  minLines: 2,
                  maxLines: 20,
                ),
              ),
              SizedBox(height: 10.h),
              SubmitBtnWidget(
                color: Colors.black,
                onPressed: socialProvider.isLoading
                    ? () {}
                    : () => postMedia(socialProvider, authProvider),
                height: 50.h,
                width: double.maxFinite,
                startLoading: socialProvider.isLoading,
                title: "Post",
                icon: FaIcon(FontAwesomeIcons.paperPlane,
                    color: Colors.white, size: 20.sp),
              )
            ],
          ),
        ),
      ),
    );
  }

  InkWell _buildUploadFileSection() {
    return InkWell(
      onTap: () async {
        Uint8List? image = await pickImage(ImageSource.gallery);
        if (image != null) {
          setState(() {
            _file = image;
          });
        }
      },
      child: SizedBox(
        height: 100.h,
        width: double.maxFinite,
        child: DottedBorder(
          options: const RoundedRectDottedBorderOptions(
            dashPattern: [15, 5],
            strokeWidth: 2,
            radius: Radius.circular(12),
            color: ColorManager.secondary,
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            child: Container(
              width: double.maxFinite,
              color: Colors.amber,
              child: const Center(
                  child: FaIcon(FontAwesomeIcons.upload, color: Colors.black)),
            ),
          ),
        ),
      ),
    );
  }
}
