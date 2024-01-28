import 'package:cloud_firestore/cloud_firestore.dart';

class MessModel {
  String name;
  String messId;
  List manager;
  List members;

   MessModel({required this.name, required this.messId, required this.manager, required this.members});

  static MessModel fromSnap(DocumentSnapshot snap){
    return MessModel(messId: snap['messId'], name: snap['name'], manager: snap['manager'], members: snap['members']);
  }

    Map<String,dynamic> toJson(){
    return {
      'messId': messId,
      'name':name,
      'manager' : manager,
      'members' : members
    };
  }
}