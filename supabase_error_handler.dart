import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_data_source_enum.dart' show SupabaseDataSource;
import 'supabase_error_model.dart' show SupabaseErrorModel;
import 'supabase_response_code.dart' show SupabaseResponseCode;
import 'supabase_response_message.dart' show SupabaseResponseMessage;

class SupabaseErrorHandler implements Exception {
  late SupabaseErrorModel supabaseErrorModel;

  SupabaseErrorHandler._handle(dynamic error) {
    if (error is AuthException) {
      supabaseErrorModel = _handleAuthError(error);
    } else if (error is PostgrestException) {
      supabaseErrorModel = _handlePostgrestError(error);
    } else if (error is StorageException) {
      supabaseErrorModel = _handleStorageError(error);
    } else {
      // Default error
      supabaseErrorModel = SupabaseDataSource.DEFAULT.getFailure();
    }
  }

  static SupabaseErrorModel handle(dynamic error) {
    final handler = SupabaseErrorHandler._handle(error);
    return handler.supabaseErrorModel;
  }

  static SupabaseErrorModel _handleAuthError(AuthException error) {
    final message = error.message.toLowerCase();
    if (message.contains('invalid login credentials') ||
        message.contains('invalid email or password')) {
      return SupabaseDataSource.AUTH_INVALID_CREDENTIALS.getFailure();
    } else if (message.contains('user not found')) {
      return SupabaseDataSource.AUTH_USER_NOT_FOUND.getFailure();
    } else if (message.contains('email not confirmed') ||
        message.contains('confirm your email')) {
      return SupabaseDataSource.AUTH_EMAIL_NOT_CONFIRMED.getFailure();
    } else if (message.contains('password') && message.contains('weak')) {
      return SupabaseDataSource.AUTH_WEAK_PASSWORD.getFailure();
    } else if (message.contains('signup') && message.contains('disabled')) {
      return SupabaseDataSource.AUTH_SIGNUP_DISABLED.getFailure();
    } else if (message.contains('too many requests') ||
        message.contains('rate limit')) {
      return SupabaseDataSource.AUTH_TOO_MANY_REQUESTS.getFailure();
    } else if (message.contains('invalid') && message.contains('token')) {
      return SupabaseDataSource.AUTH_INVALID_TOKEN.getFailure();
    } else if (message.contains('session') &&
        (message.contains('expired') || message.contains('invalid'))) {
      return SupabaseDataSource.AUTH_SESSION_EXPIRED.getFailure();
    } else {
      return SupabaseErrorModel(
        message: error.message,
        statusCode: SupabaseResponseCode.UNAUTHORIZED,
      );
    }
  }

  static SupabaseErrorModel _handlePostgrestError(PostgrestException error) {
    final code = error.code;
    final message = error.message.toLowerCase();
    if (code == SupabaseResponseCode.POSTGRES_UNIQUE_VIOLATION ||
        message.contains('duplicate') ||
        message.contains('already exists')) {
      return SupabaseDataSource.POSTGRES_UNIQUE_VIOLATION.getFailure();
    } else if (code == SupabaseResponseCode.POSTGRES_FOREIGN_KEY_VIOLATION) {
      return SupabaseDataSource.POSTGRES_FOREIGN_KEY_VIOLATION.getFailure();
    } else if (code == SupabaseResponseCode.POSTGRES_NOT_NULL_VIOLATION ||
        message.contains('null value')) {
      return SupabaseDataSource.POSTGRES_NOT_NULL_VIOLATION.getFailure();
    } else if (code == SupabaseResponseCode.POSTGRES_CHECK_VIOLATION) {
      return SupabaseDataSource.POSTGRES_CHECK_VIOLATION.getFailure();
    } else if (code == SupabaseResponseCode.POSTGRES_PERMISSION_DENIED ||
        message.contains('permission denied')) {
      return SupabaseDataSource.POSTGRES_PERMISSION_DENIED.getFailure();
    } else if (message.contains('row level security') ||
        message.contains('rls')) {
      return SupabaseDataSource.POSTGRES_ROW_LEVEL_SECURITY.getFailure();
    } else if (message.contains('connection') && message.contains('failed')) {
      return SupabaseDataSource.POSTGRES_CONNECTION_ERROR.getFailure();
    } else {
      return SupabaseErrorModel(
        message: error.message,
        statusCode: error.code != null ? int.tryParse(error.code!) : null,
      );
    }
  }

  static SupabaseErrorModel _handleStorageError(StorageException error) {
    final message = error.message.toLowerCase();
    if (message.contains('object not found') ||
        message.contains('file not found')) {
      return SupabaseDataSource.STORAGE_OBJECT_NOT_FOUND.getFailure();
    } else if (message.contains('bucket not found')) {
      return SupabaseDataSource.STORAGE_BUCKET_NOT_FOUND.getFailure();
    } else if (message.contains('permission denied') ||
        message.contains('access denied')) {
      return SupabaseDataSource.STORAGE_PERMISSION_DENIED.getFailure();
    } else if (message.contains('quota') && message.contains('exceeded')) {
      return SupabaseDataSource.STORAGE_QUOTA_EXCEEDED.getFailure();
    } else if (message.contains('invalid file type') ||
        message.contains('file type')) {
      return SupabaseDataSource.STORAGE_INVALID_FILE_TYPE.getFailure();
    } else {
      return SupabaseErrorModel(
        message: error.message,
        statusCode: error.statusCode != null
            ? int.tryParse(error.statusCode!)
            : null,
      );
    }
  }
}
