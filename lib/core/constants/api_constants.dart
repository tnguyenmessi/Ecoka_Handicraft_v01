class ApiConstants {
  // API Gateway Base URL (Ecoka_Handicraft_System/APIGateway)
  // - Chạy API Gateway: dotnet run --launch-profile https
  //   → listen https://localhost:5000 + http://localhost:5212
  // - Emulator Android: 10.0.2.2 = localhost của máy host
  // - Thiết bị thật: dùng IP máy tính (vd: 10.10.105.215)
  // Port 5212 = HTTP (tránh lỗi SSL self-signed trên Android)
  static const String baseUrl = 'http://10.0.2.2:5212';
  // static const String baseUrl = 'http://10.10.105.215:5212'; // Thiết bị thật
  
  // API Endpoints
  static const String auth = '/auth';
  static const String login = '/auth/login';
  static const String register = '/auth/register-customer';
  static const String changePassword = '/auth/change-password';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  
  static const String products = '/products';
  static const String categories = '/categories';
  
  static const String orders = '/customer/orders';
  
  static const String feedbacks = '/feedbacks';
  
  static const String vouchers = '/vouchers';
  
  // Timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
}
