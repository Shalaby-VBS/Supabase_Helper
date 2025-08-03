class SupabaseResponseCode {
  // Auth error codes
  static const String AUTH_INVALID_CREDENTIALS = 'invalid_credentials';
  static const String AUTH_USER_NOT_FOUND = 'user_not_found';
  static const String AUTH_EMAIL_NOT_CONFIRMED = 'email_not_confirmed';
  static const String AUTH_WEAK_PASSWORD = 'weak_password';
  static const String AUTH_SIGNUP_DISABLED = 'signup_disabled';
  static const String AUTH_TOO_MANY_REQUESTS = 'too_many_requests';
  static const String AUTH_INVALID_TOKEN = 'invalid_token';
  static const String AUTH_SESSION_EXPIRED = 'session_expired';
  // PostgreSQL error codes
  static const String POSTGRES_UNIQUE_VIOLATION = '23505';
  static const String POSTGRES_FOREIGN_KEY_VIOLATION = '23503';
  static const String POSTGRES_NOT_NULL_VIOLATION = '23502';
  static const String POSTGRES_CHECK_VIOLATION = '23514';
  static const String POSTGRES_PERMISSION_DENIED = '42501';
  // HTTP status codes
  static const int UNAUTHORIZED = 401;
  static const int FORBIDDEN = 403;
  static const int NOT_FOUND = 404;
  static const int CONFLICT = 409;
  static const int UNPROCESSABLE_ENTITY = 422;
  static const int TOO_MANY_REQUESTS = 429;
  static const int INTERNAL_SERVER_ERROR = 500;
  // Local status codes
  static const int TIMEOUT = -1;
  static const int NETWORK_ERROR = -2;
  static const int UNKNOWN = -3;
}
