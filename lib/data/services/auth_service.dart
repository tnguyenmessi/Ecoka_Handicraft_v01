import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import 'api_client.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();

  Future<LoginResponse> login(String username, String password) async {
    final response = await _apiClient.post(
      ApiConstants.login,
      data: {
        'username': username,
        'password': password,
      },
    );
    
    final data = response.data;
    if ((data['success'] ?? data['succeeded']) == true) {
      final loginResponse = LoginResponse.fromJson(data['data']);
      return loginResponse;
    } else {
      throw Exception(data['message'] ?? 'Đăng nhập thất bại');
    }
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
    required String fullName,
    String? phone,
    String? address,
    DateTime? dateOfBirth,
    String? gender,
  }) async {
    // Backend expects [FromForm] - send as FormData
    final formData = {
      'username': username,
      'email': email,
      'password': password,
      'fullName': fullName,
      if (phone != null && phone.isNotEmpty) 'phone': phone,
      if (address != null && address.isNotEmpty) 'address': address,
      if (dateOfBirth != null) 'dateOfBirth': dateOfBirth.toIso8601String(),
      if (gender != null && gender.isNotEmpty) 'gender': gender,
    };
    final response = await _apiClient.post(
      ApiConstants.register,
      data: FormData.fromMap(formData),
    );
    
    final data = response.data;
    if ((data['success'] ?? data['succeeded']) != true) {
      throw Exception(data['message'] ?? 'Đăng ký thất bại');
    }
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.changePassword,
      data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );
    
    final data = response.data;
    if ((data['success'] ?? data['succeeded']) != true) {
      throw Exception(data['message'] ?? 'Đổi mật khẩu thất bại');
    }
  }

  Future<void> forgotPassword(String email) async {
    final response = await _apiClient.post(
      ApiConstants.forgotPassword,
      data: {'email': email},
    );
    
    final data = response.data;
    if ((data['success'] ?? data['succeeded']) != true) {
      throw Exception(data['message'] ?? 'Gửi yêu cầu thất bại');
    }
  }

  Future<void> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.resetPassword,
      data: {
        'email': email,
        'token': token,
        'newPassword': newPassword,
      },
    );
    
    final data = response.data;
    if ((data['success'] ?? data['succeeded']) != true) {
      throw Exception(data['message'] ?? 'Đặt lại mật khẩu thất bại');
    }
  }
}

class LoginResponse {
  final String accessToken;

  LoginResponse({required this.accessToken});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['accessToken'] ?? '',
    );
  }
}
