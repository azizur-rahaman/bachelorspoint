import 'dart:typed_data';
import 'package:bachelorspoint/models/user_model.dart';
import 'package:bachelorspoint/resources/init_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthMethods {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  static String uid = FirebaseAuth.instance.currentUser!.uid;


  // get user details
  Future<UserModel> getUserDetails() async {
    User currentUser = _auth.currentUser!;

    DocumentSnapshot documentSnapshot =
        await _firestore.collection('users').doc(currentUser.uid).get();

    return UserModel.fromSnap(documentSnapshot);
  }

  // Signing Up User

  Future<bool> signUpUser({
    required String name,
    required String email,
    required String password}) async {
    
    try {
      debugPrint("su: 1");
        // registering user in auth with email and password
        UserCredential cred = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );


 debugPrint("su: 2");
        UserModel user = UserModel(name: name, email: email);

        // adding user in our database
        await _firestore
            .collection("users")
            .doc(cred.user!.uid)
            .set(user.toJson());
             debugPrint("su: 3");
        return true;
    } on FirebaseAuth catch (e){
      Fluttertoast.showToast(msg: e.toString());
    } on FirebaseException catch (e) {
      Fluttertoast.showToast(msg: e.message.toString());
    } catch (err) {
      debugPrint("From Auth methods: $err  <-----");
    }
    return false;
  }

  // logging in user
  Future<bool> loginUser({
    required String email,
    required String password,
    required BuildContext context
  }) async {
    
    try {
      
        // logging in user with email and password
        UserCredential cred = await _auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
        
        debugPrint("userCredential: $cred");
        return true;
  
    } on FirebaseAuthException catch (error){
      Fluttertoast.showToast(msg: error.message.toString());
    } catch (err) {
      debugPrint("error Found on launch: $err");
    }
    return false;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
