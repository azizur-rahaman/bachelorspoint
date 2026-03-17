import '../../../../core/api/api_client.dart';
import '../models/mess_model.dart';

abstract class MessRemoteDataSource {
  Future<MessModel> createMess(String name, String messId, String password);
  Future<MessModel> joinMess(String messId, String password);
  Future<MessModel> getMess(String messId);
}

class MessRemoteDataSourceImpl implements MessRemoteDataSource {
  final ApiClient _apiClient;

  MessRemoteDataSourceImpl(this._apiClient);

  @override
  Future<MessModel> createMess(String name, String messId, String password) async {
    final response = await _apiClient.post('/mess/create', data: {
      'name': name,
      'messId': messId,
      'messPassword': password,
    });
    return MessModel.fromJson(response.data);
  }

  @override
  Future<MessModel> joinMess(String messId, String password) async {
    final response = await _apiClient.post('/mess/join', data: {
      'messId': messId,
      'messPassword': password,
    });
    return MessModel.fromJson(response.data);
  }

  @override
  Future<MessModel> getMess(String messId) async {
    final response = await _apiClient.get('/mess/$messId');
    return MessModel.fromJson(response.data);
  }
}
