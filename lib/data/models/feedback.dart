class Feedback {
  final int feedbackId;
  final String? customerId;
  final String? productId;
  final String? username;
  final int rating;
  final String? comment;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? status;

  Feedback({
    required this.feedbackId,
    this.customerId,
    this.productId,
    this.username,
    required this.rating,
    this.comment,
    required this.createdAt,
    this.updatedAt,
    this.status,
  });

  factory Feedback.fromJson(Map<String, dynamic> json) {
    return Feedback(
      feedbackId: json['feedbackId'] ?? json['feedbackID'] ?? 0,
      customerId: json['customerId'],
      productId: json['productId'],
      username: json['username'],
      rating: json['rating'] ?? 0,
      comment: json['comment'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt']) 
          : null,
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'feedbackId': feedbackId,
      'customerId': customerId,
      'productId': productId,
      'username': username,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'status': status,
    };
  }
}
