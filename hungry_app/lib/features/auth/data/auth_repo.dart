import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/core/network/api_exceptions.dart';
import 'package:hungry_app/core/network/api_service.dart';
import 'package:hungry_app/core/utils/pref_helper.dart';
import 'package:hungry_app/features/auth/data/user_model.dart';

class AuthRepo {
  ApiService apiService = ApiService();

  ///Login
  Future<UserModel?> login(String email, String password) async {
    try {
      final response = await apiService.post('/login', {
        'email': email,
        'password': password,
      });

      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final data = response['data'];
        if (code != 200 && code != 201) {
          throw ApiError(message: msg);
        }

        final user = UserModel.fromjson(response['data']);
        if (user.token != null) {
          await PrefHelper().saveToken(user.token!);
        }
        return user;
      } else {
        throw ApiError(message: "Invalid response from server");
      }
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  /// Signup
  Future<UserModel?> signup(String name, String email, String password) async {
    try {
      final response = await apiService.post('/register', {
        'name': name,
        'email': email,
        'password': password,
      });
      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.tryParse(code);
        final data = response['data'];
        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? 'Uknown error occurred');
        }
      }
      final user = UserModel.fromjson(response['data']);
      if (user.token != null) {
        await PrefHelper().saveToken(user.token!);
        return user;
      } else {
        throw ApiError(message: "Invalid response from server");
      }
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  ///getprofile
  Future<UserModel?> getProfileData() async {
    try {
      final response = await apiService.get('/profile');
      return UserModel.fromjson(response['data']);
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  ///Update profile
  Future<UserModel?> updateProfileDate({
    required String name,
    required String email,
    required String address,
    String? visa,
    String? imagepath,
  }) async {
    try {
      final formDate = FormData.fromMap({
        'name': name,
        'email': email,
        'address': address,
        if (visa != null && visa.isNotEmpty) 'visa': visa,
        if (imagepath != null && imagepath.isNotEmpty)
          'image': await MultipartFile.fromFile(
            imagepath,
            filename: "porfile.jpg",
          ),
      });

      final response = await apiService.post('/update-profile', formDate);
      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.tryParse(code);
        final data = response['data'];
        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? 'Uknown error occurred');
        }
        return UserModel.fromjson(data);
      }
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  ///logout
  Future<void> logout() async {
    final response = await apiService.post('/logout', {});
    if (response['data'] != null) {
      throw ApiError(message: "ERORRRRRRRRRRRRRRR");
    }

    await PrefHelper().clearToken();
  }
}
