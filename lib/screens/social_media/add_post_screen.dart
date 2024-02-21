import 'dart:typed_data';

import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:bachelorspoint/utils/picked_image.dart';
import 'package:bachelorspoint/widgets/submit_btn.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({Key? key}) : super(key: key);

  @override
  _AddPostScreenState createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  Uint8List? _file;
  bool isLoading = false;
  final TextEditingController _descriptionController = TextEditingController();

  _selectImage(BuildContext parentContext) async {
    return showDialog(
      context: parentContext,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Create a Post'),
          children: <Widget>[
            SimpleDialogOption(
                padding: const EdgeInsets.all(20),
                child: const Text('Take a photo'),
                onPressed: () async {
                  Navigator.pop(context);
                  Uint8List file = await pickImage(ImageSource.camera);
                  setState(() {
                    _file = file;
                  });
                }),
            SimpleDialogOption(
                padding: const EdgeInsets.all(20),
                child: const Text('Choose from Gallery'),
                onPressed: () async {
                  Navigator.of(context).pop();
                  Uint8List file = await pickImage(ImageSource.gallery);
                  setState(() {
                    _file = file;
                  });
                }),
            SimpleDialogOption(
              padding: const EdgeInsets.all(20),
              child: const Text("Cancel"),
              onPressed: () {
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }

  void postImage(String uid, String username, String profImage) async {
    setState(() {
      isLoading = true;
    });
    // start the loading
    try {
      // upload to storage and db
      bool result = await FireStoreMethods().uploadPost(
        _descriptionController.text,
        _file!,
        uid,
        username,
        profImage,
      );
      if (result) {
        if (context.mounted) {
          Fluttertoast.showToast(msg: "Sucess", textColor: Colors.green);
        }
        clearImage();
        if(context.mounted){
          Navigator.pop(context);
        }
      }
    } on FirebaseException catch (e){

      Fluttertoast.showToast(msg: e.toString());
    } catch (err) {
      Fluttertoast.showToast(msg: err.toString());
    }
        setState(() {
          isLoading = false;
        });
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
    final UserProvider userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
            appBar: AppBar(
              backgroundColor: ColorManager.thirdColor,
            ),
        
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(top: 20.w, right: 20.w, left: 20.w, bottom: MediaQuery.viewInsetsOf(context).bottom),
                child: Column(
                  children: [
                    isLoading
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
                            hintText: "Write a caption...",
                            border: InputBorder.none),
                        minLines: 2,
                        maxLines: 20,
                        
                      ),
                    ),
                    SizedBox(height: 10.h),
                    SubmitBtnWidget(
                             
                      color: Colors.black, onPressed: isLoading? (){} : () async{
                      if(_file != null && _descriptionController.text.isNotEmpty){
                        postImage(
                        AuthMethods.uid,
                        userProvider.user.name,
                        //! fix user photo error
                        DEFAULT_USER_AVATAR_NETWORK,
                        );
                        
                      }else {
                        Fluttertoast.showToast(msg: "Image or Description is Empty");
                      }
                    }, height: 50.h, width: double.maxFinite, startLoading: isLoading, title: "Post", icon: Icon(FontAwesomeIcons.paperPlane, color: Colors.white, size: 20.sp),)
                  ],
                ),
              ),
            ),
          );
  }

  _buildUploadFileSection(){
    return InkWell(
      onTap: () async{
        Uint8List? _image = await pickImage(ImageSource.gallery);
        setState(() {
          _file = _image;
        });
      },
      child: Container(
          height: 100.h,
          width: double.maxFinite,
        child: DottedBorder(
          dashPattern: [15],
          strokeWidth:2,
          strokeCap: StrokeCap.round,
          radius: Radius.circular(12),
          color: ColorManager.secondary,
          child: 
          ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      child: Container(
        width: double.maxFinite,
        color: Colors.amber,
      child: Center(child: Icon(FontAwesomeIcons.upload, color: Colors.black)),
      ),
        
        ),
          ),
      ),
    );
  }
}
