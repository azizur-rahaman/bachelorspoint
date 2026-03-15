import 'package:bachelorspoint/models/personal_info_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PersonalInfoProvider with ChangeNotifier{
  List<PersonalInfoModel> _infoModel = [];
  PersonalInfoModel _currentUserInfo = PersonalInfoModel();

  
  List<PersonalInfoModel> get infoList => _infoModel;
  PersonalInfoModel get currentUserInfo => _currentUserInfo;
  
  set makeNull(dynamic data){
    _infoModel = [];
    _currentUserInfo = PersonalInfoModel();
  }

  Future<void> refreshMessModel() async{

    String uid = FirebaseAuth.instance.currentUser!.uid;
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    DocumentSnapshot userDocSnap = await firestore.collection('users').doc(uid).get();
    
    if(userDocSnap.exists){
        String? messId = userDocSnap['messId'];
        DocumentReference messRef = firestore.collection('messList').doc(messId);


        if(messId == null) return; // if messId not found on users doc

        QuerySnapshot? personalInfoSnap = await messRef.collection('userPersonalInfoList').get();

          debugPrint("from PersonalInfoModel: $personalInfoSnap");

        if(personalInfoSnap.docs.isNotEmpty){
            for(int i=0; i < personalInfoSnap.docChanges.length; i++){
              if(personalInfoSnap.docs[i].id == uid){
                  _currentUserInfo = PersonalInfoModel.fromJson(personalInfoSnap.docs[i]);
                  continue;
              }
              
              PersonalInfoModel pm = PersonalInfoModel.fromJson(personalInfoSnap.docs[i]);
              _infoModel.add(pm);
            }
        }
        
        debugPrint(_infoModel.toString());
        debugPrint(_currentUserInfo.toString());

        notifyListeners();
    }else if(userDocSnap.exists == false){
      Fluttertoast.showToast(msg: 'UserId is not Registered!');
    }
  }

}
