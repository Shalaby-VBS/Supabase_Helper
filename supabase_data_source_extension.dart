import 'supabase_data_source_enum.dart' show SupabaseDataSource;
import 'supabase_error_model.dart' show SupabaseErrorModel;
import 'supabase_response_code.dart' show SupabaseResponseCode;
import 'supabase_response_message.dart' show SupabaseResponseMessage;

extension SupabaseDataSourceExtension on SupabaseDataSource {
  SupabaseErrorModel getFailure() {
    switch (this) {
      case SupabaseDataSource.AUTH_INVALID_CREDENTIALS:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_INVALID_CREDENTIALS,
          statusCode: SupabaseResponseCode.UNAUTHORIZED,
        );
      case SupabaseDataSource.AUTH_USER_NOT_FOUND:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_USER_NOT_FOUND,
          statusCode: SupabaseResponseCode.NOT_FOUND,
        );
      case SupabaseDataSource.AUTH_EMAIL_NOT_CONFIRMED:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_EMAIL_NOT_CONFIRMED,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.AUTH_WEAK_PASSWORD:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_WEAK_PASSWORD,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.AUTH_SIGNUP_DISABLED:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_SIGNUP_DISABLED,
          statusCode: SupabaseResponseCode.FORBIDDEN,
        );
      case SupabaseDataSource.AUTH_TOO_MANY_REQUESTS:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_TOO_MANY_REQUESTS,
          statusCode: SupabaseResponseCode.TOO_MANY_REQUESTS,
        );
      case SupabaseDataSource.AUTH_INVALID_TOKEN:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_INVALID_TOKEN,
          statusCode: SupabaseResponseCode.UNAUTHORIZED,
        );
      case SupabaseDataSource.AUTH_SESSION_EXPIRED:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.AUTH_SESSION_EXPIRED,
          statusCode: SupabaseResponseCode.UNAUTHORIZED,
        );
      case SupabaseDataSource.POSTGRES_UNIQUE_VIOLATION:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_UNIQUE_VIOLATION,
          statusCode: SupabaseResponseCode.CONFLICT,
        );
      case SupabaseDataSource.POSTGRES_FOREIGN_KEY_VIOLATION:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_FOREIGN_KEY_VIOLATION,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.POSTGRES_NOT_NULL_VIOLATION:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_NOT_NULL_VIOLATION,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.POSTGRES_CHECK_VIOLATION:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_CHECK_VIOLATION,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.POSTGRES_PERMISSION_DENIED:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_PERMISSION_DENIED,
          statusCode: SupabaseResponseCode.FORBIDDEN,
        );
      case SupabaseDataSource.POSTGRES_ROW_LEVEL_SECURITY:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_ROW_LEVEL_SECURITY,
          statusCode: SupabaseResponseCode.FORBIDDEN,
        );
      case SupabaseDataSource.POSTGRES_CONNECTION_ERROR:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.POSTGRES_CONNECTION_ERROR,
          statusCode: SupabaseResponseCode.INTERNAL_SERVER_ERROR,
        );
      case SupabaseDataSource.REALTIME_CONNECTION_ERROR:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.REALTIME_CONNECTION_ERROR,
          statusCode: SupabaseResponseCode.INTERNAL_SERVER_ERROR,
        );
      case SupabaseDataSource.REALTIME_SUBSCRIPTION_ERROR:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.REALTIME_SUBSCRIPTION_ERROR,
          statusCode: SupabaseResponseCode.INTERNAL_SERVER_ERROR,
        );
      case SupabaseDataSource.STORAGE_OBJECT_NOT_FOUND:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.STORAGE_OBJECT_NOT_FOUND,
          statusCode: SupabaseResponseCode.NOT_FOUND,
        );
      case SupabaseDataSource.STORAGE_BUCKET_NOT_FOUND:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.STORAGE_BUCKET_NOT_FOUND,
          statusCode: SupabaseResponseCode.NOT_FOUND,
        );
      case SupabaseDataSource.STORAGE_PERMISSION_DENIED:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.STORAGE_PERMISSION_DENIED,
          statusCode: SupabaseResponseCode.FORBIDDEN,
        );
      case SupabaseDataSource.STORAGE_QUOTA_EXCEEDED:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.STORAGE_QUOTA_EXCEEDED,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.STORAGE_INVALID_FILE_TYPE:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.STORAGE_INVALID_FILE_TYPE,
          statusCode: SupabaseResponseCode.UNPROCESSABLE_ENTITY,
        );
      case SupabaseDataSource.NETWORK_ERROR:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.NETWORK_ERROR,
          statusCode: SupabaseResponseCode.NETWORK_ERROR,
        );
      case SupabaseDataSource.TIMEOUT_ERROR:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.TIMEOUT_ERROR,
          statusCode: SupabaseResponseCode.TIMEOUT,
        );
      case SupabaseDataSource.UNKNOWN_ERROR:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.UNKNOWN_ERROR,
          statusCode: SupabaseResponseCode.UNKNOWN,
        );
      case SupabaseDataSource.DEFAULT:
        return SupabaseErrorModel(
          message: SupabaseResponseMessage.DEFAULT,
          statusCode: SupabaseResponseCode.UNKNOWN,
        );
    }
  }
}
