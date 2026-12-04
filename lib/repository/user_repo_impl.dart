import 'package:aarogya/model/user_model.dart';
import 'package:aarogya/repository/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepoImpl implements UserRepo{
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<void> addUser(String id, UserModel model) {
    return firestore.collection('users').doc(id).set(model.toMap());
  }

  @override
  Future<void> deleteProfile(String id) {
    return firestore.collection("users").doc(id).delete();
  }

  @override
  Future<void> editProfile(String id, UserModel model) {
    return firestore.collection("users").doc(id).update(model.toMap());
  }

  @override
  Future<void> forgetPassword(String email) {
    return auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<List<UserModel>> getAllUser() async {
    final query = await firestore.collection("users").get();
    final List<UserModel> allUsers =[];
    for (int i = 0;i<query.docs.length;i++){
      allUsers.add(UserModel.fromMap(query.docs[i].data()));
    }
    return allUsers;
  }

  @override
  Future<UserModel> getUserById(String id) async {
    final snapshot = await firestore.collection("users").doc(id).get();
    final data = snapshot.data();
    if (data == null) {
      throw Exception("unable to find");
    }
    return UserModel.fromMap(data);
  }

  @override
  Future<void> logOut() {
    return auth.signOut();
  }

  @override
  Future<String> login(String email, String password) async {
    final user = await auth.signInWithEmailAndPassword(email: email, password: password);
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception("cant login ");
    }
    return userId;
  }

  @override
  Future<String> register(String email, String password) async {
    final user = await auth.createUserWithEmailAndPassword(email: email, password: password);
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception("cant register ");
    }
    return userId;
  }
}