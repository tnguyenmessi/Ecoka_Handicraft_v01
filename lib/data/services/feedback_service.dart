import '../../core/constants/api_constants.dart';
import '../models/feedback.dart';
import 'api_client.dart';

class FeedbackService {
  final ApiClient _apiClient = ApiClient();

  Future<List<Feedback>> getAllFeedbacks() async {
    final response = await _apiClient.get(ApiConstants.feedbacks);
    
    final data = response.data;
    if (data is List) {
      return data.map((json) => Feedback.fromJson(json)).toList();
    } else if (data['data'] is List) {
      final List<dynamic> feedbacksJson = data['data'] ?? [];
      return feedbacksJson.map((json) => Feedback.fromJson(json)).toList();
    }
    return [];
  }

  Future<List<Feedback>> getFeedbacksByProduct(String productId) async {
    final response = await _apiClient.get(
      '${ApiConstants.feedbacks}/filter',
      queryParameters: {'productId': productId},
    );
    
    final data = response.data;
    if (data is List) {
      return data.map((json) => Feedback.fromJson(json)).toList();
    } else if (data['data'] is List) {
      final List<dynamic> feedbacksJson = data['data'] ?? [];
      return feedbacksJson.map((json) => Feedback.fromJson(json)).toList();
    }
    return [];
  }

  Future<Feedback> createFeedback({
    required String productId,
    required int rating,
    String? comment,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.feedbacks,
      data: {
        'productId': productId,
        'rating': rating,
        'comment': comment,
      },
    );
    
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return Feedback.fromJson(data);
    } else if (data['data'] is Map<String, dynamic>) {
      return Feedback.fromJson(data['data']);
    }
    throw Exception('Không thể tạo đánh giá');
  }

  Future<Feedback> updateFeedback(int feedbackId, {
    int? rating,
    String? comment,
  }) async {
    final response = await _apiClient.put(
      '${ApiConstants.feedbacks}/$feedbackId',
      data: {
        if (rating != null) 'rating': rating,
        if (comment != null) 'comment': comment,
      },
    );
    
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return Feedback.fromJson(data);
    } else if (data['data'] is Map<String, dynamic>) {
      return Feedback.fromJson(data['data']);
    }
    throw Exception('Không thể cập nhật đánh giá');
  }

  Future<void> deleteFeedback(int feedbackId) async {
    await _apiClient.delete('${ApiConstants.feedbacks}/$feedbackId');
  }
}
