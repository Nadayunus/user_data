import 'package:flutter/material.dart';
import 'package:takyon_task/model/user_model.dart';
import 'package:takyon_task/service/user_service.dart';

class UserController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMsg;
  List<UserModel> users = [];

  final UserService userService = UserService();

  Future<void> getUser() async {
    isLoading = true;
    errorMsg = null;
    notifyListeners();

    try {
      users = await userService.getUsers();
    } catch (e) {
      errorMsg = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
