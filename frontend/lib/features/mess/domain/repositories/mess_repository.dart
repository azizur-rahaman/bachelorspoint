import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/mess_entity.dart';

abstract class MessRepository {
  Future<Either<Failure, MessEntity>> createMess(String name, String messId, String password);
  Future<Either<Failure, MessEntity>> joinMess(String messId, String password);
  Future<Either<Failure, MessEntity>> getMess(String messId);
}
