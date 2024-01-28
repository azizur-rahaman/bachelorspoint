import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserModel {
  String name;
  String email;
  String? messid;
  String? photoUrl;


  UserModel({required this.name, required this.email, this.messid, this.photoUrl});


  static UserModel fromSnap(DocumentSnapshot snap){
    
    var snapshot = snap.data() as Map<String,dynamic>;
    return UserModel(name: snapshot['name'], email: snapshot['email'], messid: snapshot['messId'], photoUrl: snapshot['photoUrl']);
  }
  
  Map<String,dynamic> toJson(){
    return {
      'name': name,
      'email': email,
      'messId': messid,
      'photoUrl': photoUrl
    };
  }
}