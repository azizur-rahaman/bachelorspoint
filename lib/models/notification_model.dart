import 'package:cloud_firestore/cloud_firestore.dart';

class RequestNotificationModel{
  String userName;
  String? photoUrl;
  String userId;
  String messId;
  String userEmail;
  String requestedTo;
  num amount;

  RequestNotificationModel({required this.userName, this.photoUrl, required this.userId, required this.messId, required this.userEmail, required this.requestedTo, required this.amount});

  static RequestNotificationModel fromSnap(DocumentSnapshot snap){
    return RequestNotificationModel(userName: snap['name'], photoUrl: snap['photoUrl'],  userId: snap['userId'], messId: snap['messId'], userEmail: snap['email'], requestedTo: snap['requestedTo'], amount: snap['amount']);
  }

  Map<String,dynamic> toJson(){
    return {
      'name':userName,
      'photoUrl':photoUrl,
      'userId':userId,
      'messId':messId,
      'email':userEmail,
      'requestedTo':requestedTo,
      'amount':amount
    };
  }
}