import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../Models/user_model.dart';
class FirebaseService {
  static Future<UserCredential> register(String email, String password) async {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    return userCredential;
  }

  static Future<UserCredential> login(String email, String password) async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    return userCredential;
  }

  static Future<void> addUsertofirestore(UserModel user) {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<Map<String, dynamic>> userCollection = db.collection(
      UserModel.collectionName,
    );
    DocumentReference<Map<String, dynamic>> userDocument = userCollection.doc(
      user.id,
    );
    return userDocument.set(user.toJson());
  }

  static Future<UserModel> getuserFromFirestore(String id) async {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<Map<String, dynamic>> userCollection = db.collection(
      UserModel.collectionName,
    );
    DocumentReference<Map<String, dynamic>> userDocument = userCollection.doc(
      id,
    );
    DocumentSnapshot<Map<String, dynamic>> docSnapshot = await userDocument
        .get();
    var json = docSnapshot.data();
    return UserModel.fromJson(json!);
  }


}