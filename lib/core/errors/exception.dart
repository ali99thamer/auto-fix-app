class ServerException implements Exception {
  final String message;
  const ServerException({required this.message});
}

class UnexpectedException implements Exception {
  final String message;
  const UnexpectedException({required this.message});
}

class OfflineException implements Exception {}

class EmptyCacheException implements Exception {
  final String message;
  const EmptyCacheException({this.message = "Empty Cache Exception"});
}

class ServerDownException implements Exception {}

class UnauthorizedException implements Exception {}
