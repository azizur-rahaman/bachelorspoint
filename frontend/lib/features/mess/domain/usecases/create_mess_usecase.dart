import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/mess_entity.dart';
import '../repositories/mess_repository.dart';

class CreateMessUseCase {
  final MessRepository _repository;

  CreateMessUseCase(this._repository);

  Future<Either<Failure, MessEntity>> call(String name, String messId, String password) async {
    return await _repository.createMess(name, messId, password);
  }
}
