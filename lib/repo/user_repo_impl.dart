import 'package:ai39d/model/user_model.dart';
import 'package:ai39d/repo/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepoImpl implements UserRepo {
  // final auth = FirebaseAuth.instance;
  // final db = FirebaseFirestore.instance;

  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  UserRepoImpl({FirebaseFirestore? db, FirebaseAuth? authParams})
    : firestore = db ?? FirebaseFirestore.instance,
      auth = authParams ?? FirebaseAuth.instance;

  late final CollectionReference<Map<String, dynamic>> collection = firestore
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
  Future<List<UserModel>> getAllUser() async {
    final data = await collection.get();

    List<UserModel> allUsers = [];

    for (int i = 0; i < data.docs.length; i++) {
      allUsers.add(UserModel.fromMap(data.docs[i].data()));
    }
    return allUsers;
  }

  @override
  Future<UserModel> getUserByID(String id) async {
    final data = await collection.doc(id).get();
    final user = data.data();
    if (user != null) {
      return UserModel.fromMap(user);
    }
    throw Exception("unable to fetch");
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
