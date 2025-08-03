class SupabaseErrorModel {
  final String message;
  final int? statusCode;
  const SupabaseErrorModel({required this.message, this.statusCode});

  bool get isAuthError => statusCode == 401;
  bool get isForbiddenError => statusCode == 403;
  bool get isNotFoundError => statusCode == 404;
  bool get isValidationError => statusCode == 422;
  bool get isServerError => statusCode != null && statusCode! >= 500;
  bool get isNetworkError => statusCode != null && statusCode! < 0;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SupabaseErrorModel &&
        other.message == message &&
        other.statusCode == statusCode;
  }

  @override
  int get hashCode => message.hashCode ^ statusCode.hashCode;
}
