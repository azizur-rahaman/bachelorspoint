import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../../core/utils/local_storage_service.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final SignupUseCase _signupUseCase;
  final LogoutUseCase _logoutUseCase;
  final LocalStorageService _localStorageService; // Added LocalStorageService field

  AuthProvider({
    required LoginUseCase loginUseCase,
    required SignupUseCase signupUseCase,
    required LogoutUseCase logoutUseCase,
    required LocalStorageService localStorageService, // Added LocalStorageService to constructor
  })  : _loginUseCase = loginUseCase,
        _signupUseCase = signupUseCase,
        _logoutUseCase = logoutUseCase,
        _localStorageService = localStorageService; // Initialized LocalStorageService

  UserEntity? _user;
  bool _isLoading = false;

  UserEntity? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> checkAuth() async {
    final token = await _localStorageService.getToken();
    if (token != null) {
      // TODO: Fetch user profile from backend to verify token and get latest data
      // For now, we'll assume valid if token exists, or we could decode user data from storage
      final userData = await _localStorageService.getUserData();
      if (userData != null) {
        // Parse userData and set _user
        // _user = ...
      }
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await _loginUseCase(email, password);

    return result.fold(
      (failure) {
        _isLoading = false;
        Fluttertoast.showToast(msg: failure.message);
        notifyListeners();
        return false;
      },
      (user) {
        _user = user;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  Future<bool> signup(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await _signupUseCase(name, email, password);

    return result.fold(
      (failure) {
        _isLoading = false;
        Fluttertoast.showToast(msg: failure.message);
        notifyListeners();
        return false;
      },
      (user) {
        _user = user;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  Future<void> logout() async {
    await _logoutUseCase();
    _user = null;
    notifyListeners();
  }
}
