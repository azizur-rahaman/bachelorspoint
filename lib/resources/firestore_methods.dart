import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class FireStoreMethods {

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
          debugPrint("2 ------>");
          mess.doc(messId).set({
          'name' : name,
          'messId': messId,
          'messPassword': password,
          'members': [],
          'manager': [userId]
          });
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
}