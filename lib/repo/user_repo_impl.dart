import 'package:ai39d/model/user_model.dart';
import 'package:ai39d/repo/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepoImpl implements UserRepo {
  final auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;

  String name = "sandis";
  late final CollectionReference<Map<String, dynamic>> collection = db
      .collection("users");

  @override
  Future<void> addUser(String id, UserModel model) {
    return collection.doc(id).set(model.toMap());
  }

  @override
  Future<void> deleteUser(String id) {
    return collection.doc(id).delete();
  }

  @override
  Future<void> editProfile(String id, UserModel model) {
    return collection.doc(id).update(model.toMap());
  }

  @override
  Future<List<UserModel>> getAllUser() {
    // TODO: implement getAllUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> getUserByID(String id) {
    // TODO: implement getUserByID
    throw UnimplementedError();
  }

  @override
  Future<String> login(String email, String password) async {
    final user = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception("login failed");
    }
    return userId;
  }

  @override
  Future<String> register(String email, String password) async {
    final user = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final userId = user.user?.uid;
    if (userId == null) {
      throw Exception("registration failed");
    }
    return userId;
  }

  @override
  Future<void> forgetPassword(String email) {
    return auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> signOut() {
    return auth.signOut();
  }
}
