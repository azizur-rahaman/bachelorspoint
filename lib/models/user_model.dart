import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String name;
  String email;
  String? messId;
  String? photoUrl;


  UserModel({required this.name, required this.email, this.messId, this.photoUrl});


  static UserModel fromSnap(DocumentSnapshot snap){
    
    var snapshot = snap.data() as Map<String,dynamic>;
    return UserModel(name: snapshot['name'], email: snapshot['email'], messId: snapshot['messId'], photoUrl: snapshot['photoUrl']);
  }
  
  Map<String,dynamic> toJson(){
    return {
      'name': name,
      'email': email,
      'messId': messId,
      'photoUrl': photoUrl
    };
  }
}