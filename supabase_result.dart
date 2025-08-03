import 'supabase_error_model.dart';

abstract class SupabaseResult<T> {
  const SupabaseResult();
}

class Success<T> extends SupabaseResult<T> {
  final T data;
  const Success(this.data);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Success<T> && other.data == data;
  }

  @override
  int get hashCode => data.hashCode;
}

class Failure<T> extends SupabaseResult<T> {
  final SupabaseErrorModel error;
  const Failure(this.error);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Failure<T> && other.error == error;
  }

  @override
  int get hashCode => error.hashCode;
}
