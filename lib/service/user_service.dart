import 'package:dio/dio.dart';
import 'package:takyon_task/model/user_model.dart';

class UserService {
  late Dio dio;

  UserService() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://jsonplaceholder.typicode.com',
      ),
    );
  }

  Future<List<UserModel>> getUsers() async {
    final response = await dio.get('/users');

    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
