/// Base exception for data-layer failures.
class AppException implements Exception {
  const AppException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => 'AppException(code: $code, message: $message)';
}

/// Thrown when a local database operation fails.
class DatabaseException extends AppException {
  const DatabaseException(super.message, {super.code});
}

/// Thrown when reading or writing local preferences fails.
class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

/// Thrown when backup export/import or file validation fails.
class BackupException extends AppException {
  const BackupException(super.message, {super.code});
}
