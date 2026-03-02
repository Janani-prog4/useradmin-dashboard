import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../../domain/usecases/get_all_users_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final SignUpUseCase signUpUseCase;
  final GetAllUsersUseCase getAllUsersUseCase;

  AuthProvider({
    required this.loginUseCase,
    required this.signUpUseCase,
    required this.getAllUsersUseCase,
  });

  UserEntity? currentUser;
  List<UserEntity> users = [];
  bool isAdmin = false;

  Future<UserEntity?> login(String email, String password) async {
    final user = await loginUseCase.call(email, password);

    currentUser = user;
    isAdmin = user.role == "admin";

    if (isAdmin) {
      await fetchAllUsers();
    }

    notifyListeners();
    return user;
  }

  Future<UserEntity?> signup(String email, String password) async {
    final user = await signUpUseCase.call(email, password, "user");

    currentUser = user;
    isAdmin = false;

    notifyListeners();
    return user;
  }

  Future<void> fetchAllUsers() async {
    users = await getAllUsersUseCase.call();
    notifyListeners();
  }

  Future<void> logout() async {
    currentUser = null;
    isAdmin = false;
    users.clear();
    notifyListeners();
  }
}
