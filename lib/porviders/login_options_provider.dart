import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';


class LoginOptionsProvider with ChangeNotifier {
  final GoogleSignIn googleSignIn = GoogleSignIn();
  final _firestoreUserCollection =
      FirebaseFirestore.instance.collection("users");
  bool isLoading = false;
  String signUpMethod = "";

  void goToPage({required BuildContext context, required String route}) {
    Navigator.pushNamed(context, route);
  }

  Future<void> signInWithGoogle({required BuildContext context}) async {
    updateIsLoading();
    debugPrint("I am running fro signInWithGoogle ------------>");

    try {
      GoogleSignInAccount? result = await googleSignIn.signIn();

      if (result != null) {
        debugPrint("Logged In Successfull");
        debugPrint("Name: ${result.displayName}");

        // if user is sign in with new email which is not signed in before then
        // user data should be store to firebase firebasestore

        await signInWithCredentialGoogle(googleSignInAccount: result);

        bool isAlreadyRegistered =
            await checkIsEmailAlreadyRegistered(email: result.email);

        if (isAlreadyRegistered) {
          if (context.mounted) {
            //! for already registered user
            getDataFromDocAndInitHive(context: context, email: result.email);
          }
        } else {
          //first of store user data to firebase firestore
          //then -> setPrefs data
          //then -> navigate to home page

          //!! RegisterUser().storeDataToFirestoreAndInitHive(
          //     email: result.email,
          //     fullName: result.displayName.toString(),
          //     profileImage: result.photoUrl,
          //     signupMethod: "Google");

          // if (context.mounted) {
          //   removeAndGoTo(context: context, route: "/navTabControllerPage");
          // }
        }
        updateIsLoading();
      } else {
        updateIsLoading();
        if (context.mounted) {
          Fluttertoast.showToast(msg: "Something went wrong!");
        }
      }
    } catch (error) {
      debugPrint("Error: $error");
      updateIsLoading();
    }
  }

  // Future<void> signInWithFacebook({required BuildContext context}) async {
  //   updateIsLoading();
  //   FacebookAuth facebookAuth = FacebookAuth.instance;
  //   LoginResult result =
  //       await facebookAuth.login(permissions: ['email', 'public_profile']);

  //   if (result.status == LoginStatus.success) {
  //     final AccessToken accessToken = result.accessToken!;

  //     Map<String, dynamic> userData = await facebookAuth.getUserData();

  //     bool isAlreadyRegistered =
  //         await checkIsEmailAlreadyRegistered(email: userData["email"]);
  //     debugPrint("Signing using Credential....");
  //     AuthCredential credential =
  //         FacebookAuthProvider.credential(accessToken.token);

  //     UserCredential userCredential =
  //         await FirebaseAuth.instance.signInWithCredential(credential);

  //     if (isAlreadyRegistered) {
  //       if (context.mounted) {
  //         debugPrint(
  //             "User Credential Facebook Name: ${userCredential.user?.displayName}");

  //         //! for already registered user
  //         getDataFromDocAndInitHive(context: context, email: userData['email']);
  //       }
  //     } else {
  //       //first of store user data to firebase firestore
  //       //then -> setPrefs data
  //       //then -> navigate to home page

  //       RegisterUser().storeDataToFirestoreAndInitHive(
  //           email: userData['email'],
  //           fullName: userData['name'],
  //           profileImage: userData['picture']['data']['url'],
  //           signupMethod: "Google");

  //       if (context.mounted) {
  //         removeAndGoTo(context: context, route: "/navTabControllerPage");
  //       }
  //     }

  //     debugPrint(userData.toString());
  //   } else {
  //     debugPrint(result.status.toString());
  //     debugPrint(result.message);
  //   }

  //   debugPrint(result.toString());

  //   updateIsLoading();
  // }

  // Future<void> signInWithApple({required BuildContext context}) async {
  //   final appleCredential = await SignInWithApple.getAppleIDCredential(scopes: [
  //     AppleIDAuthorizationScopes.email,
  //     AppleIDAuthorizationScopes.fullName
  //   ]);
  //   if (appleCredential.email != null) {
  //     //! sign in first
  //     debugPrint(appleCredential.toString());
  //     AuthCredential credential =
  //         AppleAuthProvider.credential(appleCredential.identityToken!);

  //     UserCredential userCredential =
  //         await FirebaseAuth.instance.signInWithCredential(credential);
  //     debugPrint("After Apple Sign In: $userCredential -------->");

  //     //!
  //     bool isAlreadyRegistered =
  //         await checkIsEmailAlreadyRegistered(email: appleCredential.email!);

  //     if (isAlreadyRegistered) {
  //       if (context.mounted) {
  //         //! for already registered user
  //         getDataFromDocAndInitHive(
  //             context: context, email: appleCredential.email);
  //       }
  //     } else {
  //       //first of store user data to firebase firestore
  //       //then -> setPrefs data
  //       //then -> navigate to home page

  //       RegisterUser().storeDataToFirestoreAndInitHive(
  //           email: appleCredential.email.toString(),
  //           fullName: appleCredential.givenName.toString(),
  //           profileImage: null,
  //           signupMethod: "Google");

  //       if (context.mounted) {
  //         removeAndGoTo(context: context, route: "/navTabControllerPage");
  //       }
  //     }
  //   } else {
  //     if (context.mounted) {
  //       Fluttertoast.showToast(msg: "Something is wrong!");
  //     }
  //   }
  // }

  Future<bool> checkIsEmailAlreadyRegistered({required String email}) async {
    DocumentSnapshot result = await _firestoreUserCollection.doc(email).get();
    return result.exists;
  }

//! Sign in With Credentials

  Future<void> signInWithCredentialGoogle(
      {required GoogleSignInAccount googleSignInAccount}) async {
    GoogleSignInAuthentication authentication =
        await googleSignInAccount.authentication;

    AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: authentication.accessToken,
        idToken: authentication.idToken);

    FirebaseAuth.instance.signInWithCredential(credential);
  }

  getDataFromDocAndInitHive(
      {required BuildContext context, required email}) async {
    DocumentSnapshot<Map<String, dynamic>> result =
        await _firestoreUserCollection.doc(email).get();

    // //initializing to hive...
    // localDatabase.putData({
    //   'full_name': result.data()!['full_name'],
    //   'email': result.data()!['email'],
    //   'profile_image': result.data()!['profile_image'],
    //   'current_track': result.data()!['current_track'],
    //   'focus_time': result.data()!['focus_time'],
    //   'phone_number': result.data()!['phone_number']
    // });

    // //initialize data to the global veriable
    // LocalDatabase.init();
    // debugPrint("Data Initialization success..");
    // if (context.mounted) {
    //   removeAndGoTo(context: context, route: "/navTabControllerPage");
    // }
  }

  updateIsLoading() {
    isLoading = !isLoading;
    notifyListeners();
  }
  // it's not working for firebase firestore [ permission/access ]
}
