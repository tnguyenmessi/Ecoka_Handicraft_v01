class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  @override
  String toString() => message;

  factory ApiException.fromDioError(dynamic error) {
    if (error.response != null) {
      final statusCode = error.response.statusCode;
      final data = error.response.data;
      
      String message = 'Đã xảy ra lỗi';
      
      if (data is Map<String, dynamic>) {
        message = data['message'] ?? data['error'] ?? data['title'] ?? data['detail'] ?? message;
        // ASP.NET Core validation errors format
        if (message == 'Đã xảy ra lỗi' && data['errors'] != null) {
          final errors = data['errors'];
          if (errors is Map) {
            final messages = <String>[];
            for (final v in errors.values) {
              if (v is List) {
                for (final item in v) {
                  if (item is String) messages.add(item);
                }
              } else if (v is String) {
                messages.add(v);
              }
            }
            if (messages.isNotEmpty) message = messages.join('. ');
          }
        }
      } else if (data is String && data.isNotEmpty) {
        message = data;
      }
      
      switch (statusCode) {
        case 400:
          message = message.isNotEmpty ? message : 'Yêu cầu không hợp lệ';
          break;
        case 401:
          message = 'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.';
          break;
        case 403:
          message = 'Bạn không có quyền truy cập.';
          break;
        case 404:
          message = 'Không tìm thấy dữ liệu.';
          break;
        case 500:
          message = 'Lỗi máy chủ. Vui lòng thử lại sau.';
          break;
      }
      
      return ApiException(
        message: message,
        statusCode: statusCode,
        data: data,
      );
    }
    
    if (error.type.toString().contains('connectTimeout') ||
        error.type.toString().contains('receiveTimeout')) {
      return ApiException(
        message: 'Không thể kết nối máy chủ. Vui lòng kiểm tra kết nối mạng.',
        statusCode: null,
      );
    }
    
    return ApiException(
      message: 'Đã xảy ra lỗi kết nối. Vui lòng thử lại.',
      statusCode: null,
    );
  }
}

class AuthException implements Exception {
  final String message;

  AuthException(this.message);

  @override
  String toString() => message;
}

class ValidationException implements Exception {
  final String message;
  final Map<String, String>? errors;

  ValidationException({required this.message, this.errors});

  @override
  String toString() => message;
}
