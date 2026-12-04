import 'package:aarogya/model/user_model.dart';
import 'package:aarogya/repository/user_repo.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {

  final UserRepo _userRepo;

  UserViewModel({required UserRepo repo}) : _userRepo = repo;

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _error = "";

  String? get error => _error;

  setError(String? value) {
    _error = value;
    notifyListeners();
  }

  String? _userId = "";

  String? get userId => _userId;

  setUserId(String? value) {
    _userId = value;
    notifyListeners();
  }

  UserModel? _users;

  UserModel? get user => _users;

  List<UserModel> _allusers = [];

  List<UserModel> get allusers => _allusers;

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
  Future<bool> addUser(String email, UserModel user) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.addUser(user.id, user);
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
  Future<bool> deleteProfile(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.deleteProfile(id);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
  Future<void> getAllUser() async {
    setLoading(true);
    setError(null);
    try {
      final data = await _userRepo.getAllUser();
      _allusers = data;
    } on Exception catch (e) {
      setError(e.toString());
      _allusers = [];
    } finally {
      setLoading(false);
    }
  }
}