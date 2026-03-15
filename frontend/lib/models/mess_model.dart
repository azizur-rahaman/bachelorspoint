import 'package:cloud_firestore/cloud_firestore.dart';

class MessModel {
  String name;
  String messId;
  String messPassword;
  num totalDeposit;
  num totalMeal;
  num totalBazar;
  List manager;
  List members;

   MessModel({required this.name, required this.messId, required this.messPassword, required this.totalDeposit, required this.totalMeal, required this.totalBazar, required this.manager, required this.members});

  static MessModel fromSnap(DocumentSnapshot snap){
    return MessModel(messId: snap['messId'], name: snap['name'], messPassword: snap['messPassword'], totalDeposit: snap['totalDeposit'], totalMeal: snap['totalMeal'], totalBazar: snap['totalBazar'], manager: snap['manager'], members: snap['members']);
  }

    Map<String,dynamic> toJson(){
    return {
      'messId': messId,
      'name':name,
      'messPassword': messPassword,
      'totalDeposit': totalDeposit,
      'totalMeal': totalMeal,
      'totalBazar': totalBazar,
      'manager' : manager,
      'members' : members
    };
  }
}