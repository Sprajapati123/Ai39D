import 'package:ai39d/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class UserRepo {

  //authentication
  Future<String> login(String email,String password);
  Future<String> register(String email,String password);
  Future<void> forgetPassword(String email);
  Future<void> signOut();
  //firestore
  Future<void> addUser(String id, UserModel model);
  Future<void> editProfile(String id, UserModel model);
  Future<void> deleteUser(String id);
  Future<UserModel> getUserByID(String id);
  Future<List<UserModel>> getAllUser();

}