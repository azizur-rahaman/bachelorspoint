import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String description;
  final String uid;
  final String name;
  final List likes;
  final String postId;
  final DateTime datePublished;
  final String postImageUrl;
  final String postUserProfileImageUrl;

  const PostModel(
      {required this.description,
      required this.uid,
      required this.name,
      required this.likes,
      required this.postId,
      required this.datePublished,
      required this.postImageUrl,
      required this.postUserProfileImageUrl,
      });

  static PostModel fromSnap(DocumentSnapshot snap) {
    var snapshot = snap.data() as Map<String, dynamic>;

    return PostModel(
      description: snapshot["description"],
      uid: snapshot["uid"],
      likes: snapshot["likes"],
      postId: snapshot["postId"],
      datePublished: snapshot["datePublished"],
      name: snapshot["name"],
      postImageUrl: snapshot['postImageUrl'],
      postUserProfileImageUrl: snapshot['postUserProfileImageUrl']
    );
  }

   Map<String, dynamic> toJson() => {
        "description": description,
        "uid": uid,
        "likes": likes,
        "name": name,
        "postId": postId,
        "datePublished": datePublished,
        'postImageUrl': postImageUrl,
        'postUserProfileImageUrl': postUserProfileImageUrl
      };
}
