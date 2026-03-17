import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../domain/entities/mess_entity.dart';
import '../../domain/usecases/create_mess_usecase.dart';
import '../../domain/usecases/join_mess_usecase.dart';
import '../../domain/usecases/get_mess_usecase.dart';

class MessProvider extends ChangeNotifier {
  final CreateMessUseCase _createMessUseCase;
  final JoinMessUseCase _joinMessUseCase;
  final GetMessUseCase _getMessUseCase;

  MessProvider({
    required CreateMessUseCase createMessUseCase,
    required JoinMessUseCase joinMessUseCase,
    required GetMessUseCase getMessUseCase,
  })  : _createMessUseCase = createMessUseCase,
        _joinMessUseCase = joinMessUseCase,
        _getMessUseCase = getMessUseCase;

  MessEntity? _mess;
  bool _isLoading = false;

  MessEntity? get mess => _mess;
  bool get isLoading => _isLoading;

  Future<bool> createMess(String name, String messId, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await _createMessUseCase(name, messId, password);

    return result.fold(
      (failure) {
        _isLoading = false;
        Fluttertoast.showToast(msg: failure.message);
        notifyListeners();
        return false;
      },
      (mess) {
        _mess = mess;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  Future<bool> joinMess(String messId, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await _joinMessUseCase(messId, password);

    return result.fold(
      (failure) {
        _isLoading = false;
        Fluttertoast.showToast(msg: failure.message);
        notifyListeners();
        return false;
      },
      (mess) {
        _mess = mess;
        _isLoading = false;
        notifyListeners();
        return true;
      },
    );
  }

  Future<void> getMess(String messId) async {
    _isLoading = true;
    notifyListeners();

    final result = await _getMessUseCase(messId);

    result.fold(
      (failure) {
        _isLoading = false;
        Fluttertoast.showToast(msg: failure.message);
      },
      (mess) {
        _mess = mess;
        _isLoading = false;
      },
    );
    notifyListeners();
  }
}
