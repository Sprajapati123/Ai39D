import 'package:ai39d/model/user_model.dart';
import 'package:ai39d/repo/user_repo.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({required UserRepo userRepo}) : _userRepo = userRepo;



  String? _error = "";

  String? get error => _error;

  bool? _loading = false;

  bool? get loading => _loading;

  setError(String? msg) {
    _error = msg;
    notifyListeners();
  }

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _userId = "";

  String? get userId => _userId;

  setUserId(String? id) {
    _userId = id;
  }

  UserModel? _users;

  UserModel? get users => _users;

  List<UserModel>? _allUsers = [];

  List<UserModel>? get allUsers => _allUsers;

  //authentication
  Future<bool> login(String email, String password) async {
    setLoading(true);
    setError(null);
    try {
      final uid = await _userRepo.login(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String email, String password) async {
    setLoading(true);
    setError(null);
    try {
      final uid = await _userRepo.register(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> forgetPassword(String email) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.forgetPassword(email);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> signOut() async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.signOut();

      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  //firestore
  Future<bool> addUser(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.addUser(id, model);

      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProfile(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.editProfile(id, model);

      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteUser(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.deleteUser(id);

      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getUserByID(String id) async {
    setLoading(true);
    setError(null);
    try {
      final data = await _userRepo.getUserByID(id);
      _users = data;
      notifyListeners();
    } on Exception catch (e) {
      setError(e.toString());
      _users = null;
      notifyListeners();
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllUser() async {
    setLoading(true);
    setError(null);
    try {
      final data = await _userRepo.getAllUser();
      _allUsers = data;
      notifyListeners();
    } on Exception catch (e) {
      setError(e.toString());
      _allUsers = [];
      notifyListeners();
    } finally {
      setLoading(false);
    }
  }
}
