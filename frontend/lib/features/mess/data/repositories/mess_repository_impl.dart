import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/mess_entity.dart';
import '../../domain/repositories/mess_repository.dart';
import '../datasources/mess_remote_data_source.dart';

class MessRepositoryImpl implements MessRepository {
  final MessRemoteDataSource _remoteDataSource;

  MessRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, MessEntity>> createMess(String name, String messId, String password) async {
    try {
      final result = await _remoteDataSource.createMess(name, messId, password);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessEntity>> joinMess(String messId, String password) async {
    try {
      final result = await _remoteDataSource.joinMess(messId, password);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessEntity>> getMess(String messId) async {
    try {
      final result = await _remoteDataSource.getMess(messId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
