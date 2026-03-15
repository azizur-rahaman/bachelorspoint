import 'package:bachelorspoint/models/mess_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class MessProvider with ChangeNotifier {
  MessModel _messModel = MessModel(messId: '', name: '', messPassword: '', totalDeposit: 0, totalMeal: 0, totalBazar: 0, manager: [], members: []);


  MessModel get messModel => _messModel;


  Future<void> refreshMessModel() async{

    String uid = FirebaseAuth.instance.currentUser!.uid;
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    DocumentSnapshot userDocSnap = await firestore.collection('users').doc(uid).get();
    
    if(userDocSnap.exists){
        String? messId = userDocSnap['messId'];

        if(messId == null) return; // if messId not found on users doc

        DocumentSnapshot messDocSnap = await firestore.collection('messList').doc(messId).get();
        _messModel = MessModel.fromSnap(messDocSnap);
        notifyListeners();
    }else if(userDocSnap.exists == false){
      Fluttertoast.showToast(msg: 'UserId is not Registered!');
    }
  }

}