import 'dart:typed_data';

import 'package:bachelorspoint/models/mess_model.dart';
import 'package:bachelorspoint/models/personal_info_model.dart';
import 'package:bachelorspoint/models/post.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/resources/storage_methods.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class FireStoreMethods {
  FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String userId = FirebaseAuth.instance.currentUser!.uid;
  DocumentReference<Map<String,dynamic>> userDocSnap = FirebaseFirestore.instance.collection('users').doc(FirebaseAuth.instance.currentUser!.uid);
  CollectionReference mess = FirebaseFirestore.instance.collection("messList");


  
Future<bool> joinMess({required String messId, required String password})async{
    DocumentSnapshot docSnap = await mess.doc(messId).get();

      DocumentSnapshot userSnap = await userDocSnap.get();

    if(docSnap.exists && userSnap['messId'] == null){
      if(docSnap['messPassword'] == password){
  
          await mess.doc(messId).update({
            'members' : FieldValue.arrayUnion([userId]),
          });

          await userDocSnap.update({
            'messId': messId,
          });

        Fluttertoast.showToast(msg: "Success", textColor: Colors.green);
        return true;
      }else {
        Fluttertoast.showToast(msg: "Password is not valid !");
      }    
    }else if(userSnap['messId'] != null){
      Fluttertoast.showToast(msg: "You are already member of a Mess");
    }else {
      Fluttertoast.showToast(msg: "No Mess exist with this ID");
    }
    return false;

  }

Future<bool> createMess({required String name, required String messId, required String password, required BuildContext context})async{
    
    MessProvider messProvider = Provider.of<MessProvider>(context, listen: false);
    DocumentSnapshot docSnap = await mess.doc(messId).get();
    
    
    if(messId.isEmpty){
      Fluttertoast.showToast(msg: "Empty Id");
    }else if(docSnap.exists){
      Fluttertoast.showToast(msg: "Mess Id already taken");
    }else {
      try{
        debugPrint("1 ------>");
          DocumentSnapshot? userSnap = await userDocSnap.get();
          if(userSnap['messId'] != null){
              Fluttertoast.showToast(msg: "This User is already enrolled in a Mess");
              return false;
          }

          
          MessModel _messModel = MessModel(name: name, messId: messId, totalDeposit: 0, totalMeal: 0, totalBazar: 0, manager: [userId], members: []);

          debugPrint("2 ------>");

          await mess.doc(messId).set(_messModel.toJson()); // set data to firebase

          debugPrint("3 ------>");
          userDocSnap.update({
            'messId': messId,
          });
          debugPrint("4 ------>");
          await messProvider.refreshMessModel();
          debugPrint("5 ------>");
          Fluttertoast.showToast(msg: "Success", textColor: Colors.green, backgroundColor: null);
          return true;
      } on FirebaseException catch (e){
        Fluttertoast.showToast(msg: e.message.toString());
      } catch (error){
        debugPrint("error found from -> CreateMess\n error: $error    <----");
      }
    }

  return false;

  }

Future<bool> addBazar({required num bazar, required BuildContext context}) async{

  final messProvider = Provider.of<MessProvider>(context, listen: false);
  DocumentSnapshot userSnap = await userDocSnap.get();

  try{
    
    String messId = userSnap['messId'];

    DocumentReference refMess = mess.doc(messId);
    DocumentSnapshot messDocSnap = await refMess.get();

    num alreadyBazarHave = 0.0;

    if(messDocSnap.exists){
        alreadyBazarHave = await messDocSnap['totalBazar'];
    }

    if(messDocSnap.exists){  // Info exist then update
      await refMess.update({
        'totalBazar' : alreadyBazarHave + bazar,
      });
    }
    
      messProvider.refreshMessModel();
      Fluttertoast.showToast(msg: "success", textColor: Colors.green);
      return true;

  } on FirebaseException catch (e){
    Fluttertoast.showToast(msg: e.toString());
  }catch (error){
    Fluttertoast.showToast(msg: error.toString());
  }

  return true;

}

Future<bool> addOffMeal({required num offMeal, required BuildContext context}) async{

  final messProvider = Provider.of<MessProvider>(context, listen: false);
  DocumentSnapshot userSnap = await userDocSnap.get();

  try{
    
    String messId = userSnap['messId'];

    DocumentReference refMess = mess.doc(messId);
    DocumentSnapshot messDocSnap = await refMess.get();

    num alreadyBazarHave = 0.0;

    if(messDocSnap.exists){
        alreadyBazarHave = await messDocSnap['nowMealOff'];
    }

    if(messDocSnap.exists){  // Info exist then update
      await refMess.update({
        'nowMealOff' : alreadyBazarHave + offMeal,
        'nowMealOffEndTime': Timestamp.now()
      });
    }
    
      messProvider.refreshMessModel();
      Fluttertoast.showToast(msg: "success", textColor: Colors.green);
      return true;

  } on FirebaseException catch (e){
    Fluttertoast.showToast(msg: e.toString());
  }catch (error){
    Fluttertoast.showToast(msg: error.toString());
  }

  return true;

}



Future<bool> addMeal({required double meal, required BuildContext context}) async{

  final messProvider = Provider.of<MessProvider>(context, listen: false);
  final personalInfoProvider = Provider.of<MessProvider>(context, listen: false);
  DocumentSnapshot userSnap = await userDocSnap.get();

  try{
    
    String messId = userSnap['messId'];

    DocumentReference refMess = mess.doc(messId);
    DocumentReference refPersonalInfo = refMess.collection("userPersonalInfoList").doc(userId);
    DocumentSnapshot snapPersonalInfo = await refPersonalInfo.get();

    num alreadyMealHave = 0.0;

    if(snapPersonalInfo.exists){
        alreadyMealHave = await snapPersonalInfo['meal'];
    }

    if(snapPersonalInfo.exists){  // Info exist then update
      await refPersonalInfo.update({
        'meal' : alreadyMealHave + meal,
        'lastMealAddDate' : DateTime.now(),
      });
    }else { // if not exist that means he/she is new, so set the value
        PersonalInfoModel _personalInfoModel = PersonalInfoModel(
          deposit: 0, lastDepositDate: Timestamp.now(), meal: meal, lastMealAddDate: Timestamp.now()
        );
        await refPersonalInfo.set(
          _personalInfoModel.toJson()
        );
    }

      // updating messInfo
      DocumentSnapshot snap = await refMess.get();
      num alreadyTotalDeposit = snap['totalMeal'] ?? 0;

      await refMess.update({
        'totalMeal' : alreadyTotalDeposit + meal,
      });

      messProvider.refreshMessModel();
      personalInfoProvider.refreshMessModel();
      Fluttertoast.showToast(msg: "success", textColor: Colors.green);
      return true;
  } on FirebaseException catch (e){
    Fluttertoast.showToast(msg: e.toString());
  }catch (error){
    Fluttertoast.showToast(msg: error.toString());
  }

  return true;

}

Future<bool> addDeposit({required num deposit, required BuildContext context}) async{
  
  final messProvider = Provider.of<MessProvider>(context, listen: false);
  final personalInfoProvider = Provider.of<MessProvider>(context, listen: false);
  DocumentSnapshot userSnap = await userDocSnap.get();

  try{
    
    String messId = userSnap['messId'];

    DocumentReference refMess = mess.doc(messId);
    DocumentReference refPersonalInfo = refMess.collection("userPersonalInfoList").doc(userId);
    DocumentSnapshot snapPersonalInfo = await refPersonalInfo.get();

    num alreadyMealHave = 0.0;

    if(snapPersonalInfo.exists){
        alreadyMealHave = await snapPersonalInfo['meal'];
    }

    if(snapPersonalInfo.exists){  // Info exist then update
      await refPersonalInfo.update({
        'deposit' : alreadyMealHave + deposit,
        'lastDepositDate' : DateTime.now(),
      });
    }else { // if not exist that means he/she is new, so set the value
        PersonalInfoModel _personalInfoModel = PersonalInfoModel(
          deposit: deposit, lastDepositDate: Timestamp.now(), meal: 0, lastMealAddDate: Timestamp.now()
        );
        await refPersonalInfo.set(
          _personalInfoModel.toJson()
        );
    }

      // updating messInfo
      DocumentSnapshot snap = await refMess.get();
      num alreadyTotalDeposit = snap['totalDeposit'] ?? 0;

      await refMess.update({
        'totalDeposit' : alreadyTotalDeposit + deposit,
      });

      messProvider.refreshMessModel();
      personalInfoProvider.refreshMessModel();
      Fluttertoast.showToast(msg: "success", textColor: Colors.green);
      return true;
  } on FirebaseException catch (e){
    Fluttertoast.showToast(msg: e.toString());
  }catch (error){
    Fluttertoast.showToast(msg: error.toString());
  }

  return true;
}






//? For social media




  Future<bool> uploadPost(String description, Uint8List file, String uid,
      String username, String profImage) async {
    // asking uid here because we dont want to make extra calls to firebase auth when we can just get from our state management
    bool result = false;
    debugPrint("starting uploading image");
    try {
      debugPrint("1");
      String photoUrl =
          await StorageMethods().uploadImageToStorage('posts', file, true);
          debugPrint("2");

      String postId = const Uuid().v1(); // creates unique id based on time
      PostModel post = PostModel(
        description: description,
        uid: uid,
        name: username,
        likes: [],
        postId: postId,
        datePublished: DateTime.now(),
        postImageUrl: photoUrl,
        postUserProfileImageUrl: profImage,
      );
      debugPrint("3");
      _firestore.collection('posts').doc(postId).set(post.toJson());
      result = true;

    }on FirebaseException catch (error){
      Fluttertoast.showToast(msg: error.message.toString());
    } catch (err) {
      Fluttertoast.showToast(msg: err.toString());
    }
    debugPrint("Error");
    return result;
  }

  Future<String> likePost(String postId, String uid, List likes) async {
    String res = "Some error occurred";
    try {
      if (likes.contains(uid)) {
        // if the likes list contains the user uid, we need to remove it
        _firestore.collection('posts').doc(postId).update({
          'likes': FieldValue.arrayRemove([uid])
        });
      } else {
        // else we need to add uid to the likes array
        _firestore.collection('posts').doc(postId).update({
          'likes': FieldValue.arrayUnion([uid])
        });
      }
      res = 'success';
    } catch (err) {
      res = err.toString();
    }
    return res;
  }

  // Post comment
  Future<String> postComment(String postId, String text, String uid,
      String name, String profilePic) async {
    String res = "Some error occurred";
    try {
      if (text.isNotEmpty) {
        // if the likes list contains the user uid, we need to remove it
        String commentId = const Uuid().v1();
        _firestore
            .collection('posts')
            .doc(postId)
            .collection('comments')
            .doc(commentId)
            .set({
          'profilePic': profilePic,
          'name': name,
          'uid': uid,
          'text': text,
          'commentId': commentId,
          'datePublished': DateTime.now(),
        });
        res = 'success';
      } else {
        res = "Please enter text";
      }
    } catch (err) {
      res = err.toString();
    }
    return res;
  }

  // Delete Post
  Future<String> deletePost(String postId) async {
    String res = "Some error occurred";
    try {
      await _firestore.collection('posts').doc(postId).delete();
      res = 'success';
    } catch (err) {
      res = err.toString();
    }
    return res;
  }

  Future<void> followUser(String uid, String followId) async {
    try {
      DocumentSnapshot snap =
          await _firestore.collection('users').doc(uid).get();
      List following = (snap.data()! as dynamic)['following'];

      if (following.contains(followId)) {
        await _firestore.collection('users').doc(followId).update({
          'followers': FieldValue.arrayRemove([uid])
        });

        await _firestore.collection('users').doc(uid).update({
          'following': FieldValue.arrayRemove([followId])
        });
      } else {
        await _firestore.collection('users').doc(followId).update({
          'followers': FieldValue.arrayUnion([uid])
        });

        await _firestore.collection('users').doc(uid).update({
          'following': FieldValue.arrayUnion([followId])
        });
      }
    } catch (e) {
      if (kDebugMode) print(e.toString());
    }
  }

}