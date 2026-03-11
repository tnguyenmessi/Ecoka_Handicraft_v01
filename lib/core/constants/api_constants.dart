class ApiConstants {
  // API Gateway Base URL - IP máy tính (chạy backend Ecoka_Handicraft_System)
  // Port 5212 = HTTP (5000 = HTTPS, certificate chỉ dùng cho localhost)
  static const String baseUrl = 'http://10.10.105.215:5212';
  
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
