class SupabaseResponseMessage {
  // Auth messages
  static const String AUTH_INVALID_CREDENTIALS = 'Invalid email or password';
  static const String AUTH_USER_NOT_FOUND = 'User not found';
  static const String AUTH_EMAIL_NOT_CONFIRMED =
      'Please confirm your email address';
  static const String AUTH_WEAK_PASSWORD = 'Password is too weak';
  static const String AUTH_SIGNUP_DISABLED = 'Sign up is currently disabled';
  static const String AUTH_TOO_MANY_REQUESTS =
      'Too many requests. Please try again later';
  static const String AUTH_INVALID_TOKEN = 'Invalid or expired token';
  static const String AUTH_SESSION_EXPIRED =
      'Your session has expired. Please sign in again';
  // Database messages
  static const String POSTGRES_UNIQUE_VIOLATION = 'This record already exists';
  static const String POSTGRES_FOREIGN_KEY_VIOLATION =
      'Referenced record does not exist';
  static const String POSTGRES_NOT_NULL_VIOLATION = 'Required field is missing';
  static const String POSTGRES_CHECK_VIOLATION = 'Data validation failed';
  static const String POSTGRES_PERMISSION_DENIED = 'Permission denied';
  static const String POSTGRES_ROW_LEVEL_SECURITY =
      'Access denied by security policy';
  static const String POSTGRES_CONNECTION_ERROR = 'Database connection failed';
  // Realtime messages
  static const String REALTIME_CONNECTION_ERROR = 'Real-time connection failed';
  static const String REALTIME_SUBSCRIPTION_ERROR =
      'Failed to subscribe to real-time updates';
  // Storage messages
  static const String STORAGE_OBJECT_NOT_FOUND = 'File not found';
  static const String STORAGE_BUCKET_NOT_FOUND = 'Storage bucket not found';
  static const String STORAGE_PERMISSION_DENIED = 'Storage access denied';
  static const String STORAGE_QUOTA_EXCEEDED = 'Storage quota exceeded';
  static const String STORAGE_INVALID_FILE_TYPE = 'Invalid file type';
  // Network messages
  static const String NETWORK_ERROR = 'Network connection failed';
  static const String TIMEOUT_ERROR = 'Request timeout';
  static const String UNKNOWN_ERROR = 'An unexpected error occurred';
  static const String DEFAULT = 'Something went wrong';
}
