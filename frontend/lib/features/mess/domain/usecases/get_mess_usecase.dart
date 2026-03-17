import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/mess_entity.dart';
import '../repositories/mess_repository.dart';

class GetMessUseCase {
  final MessRepository _repository;

  GetMessUseCase(this._repository);

  Future<Either<Failure, MessEntity>> call(String messId) async {
    return await _repository.getMess(messId);
  }
}
