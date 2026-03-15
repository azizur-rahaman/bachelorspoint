// import 'package:bachelorspoint/models/notification_model.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/foundation.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// class RequestNotificationProvider with ChangeNotifier {
//   List<RequestNotificationModel> requestList = [];
  
    
//   Future<void> refreshMessModel() async{

//     String uid = FirebaseAuth.instance.currentUser!.uid;
//     FirebaseFirestore firestore = FirebaseFirestore.instance;
//     DocumentSnapshot userDocSnap = await firestore.collection('users').doc(uid).get();
    
//     if(userDocSnap.exists){
//         String? messId = userDocSnap['messId'];
//         DocumentReference messRef = firestore.collection('messList').doc(messId);


//         if(messId == null) return; // if messId not found on users doc

//         QuerySnapshot? requestSnap = await messRef.collection('userRequest').get();

//           debugPrint("from request: $requestSnap");

//         if(requestSnap.docs.isNotEmpty){
//             for(int i=0; i < requestSnap.docChanges.length; i++){

//               RequestNotificationModel pm = RequestNotificationModel.fromSnap(requestSnap.docs[i]);
//               requestList.add(pm);

//             }
//         }
        
//         notifyListeners();
//     }else if(userDocSnap.exists == false){
//       Fluttertoast.showToast(msg: 'UserId is not Registered!');
//     }
//   }

// }