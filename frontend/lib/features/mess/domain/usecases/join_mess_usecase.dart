import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/mess_entity.dart';
import '../repositories/mess_repository.dart';

class JoinMessUseCase {
  final MessRepository _repository;

  JoinMessUseCase(this._repository);

  Future<Either<Failure, MessEntity>> call(String messId, String password) async {
    return await _repository.joinMess(messId, password);
  }
}
