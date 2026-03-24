import 'package:equatable/equatable.dart';

import '../../l10n/app_localizations.dart';

abstract class Failure extends Equatable {
  const Failure();
}

class ServerFailure extends Failure {
  final String message;
  const ServerFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

class OfflineFailure extends Failure {
  const OfflineFailure();
  @override
  List<Object?> get props => [];
}

class EmptyCacheFailure extends Failure {
  const EmptyCacheFailure();
  @override
  List<Object?> get props => [];
}

class CacheFailure extends Failure {
  const CacheFailure();
  @override
  List<Object?> get props => [];
}

class UnExpectedFailure extends Failure {
  final String message;
  const UnExpectedFailure({required this.message});
  @override
  List<Object?> get props => [message];
}

class ServerDownFailure extends Failure {
  const ServerDownFailure();
  @override
  List<Object?> get props => [];
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure();
  @override
  List<Object?> get props => [];
}

class FailureMessage {
  static String mapFailureToMessage(Failure failure, AppLocalizations? l10n) {
    if (l10n == null) return "An error occurred";
    
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is OfflineFailure) {
      return l10n.offlineFailureMessage;
    } else if (failure is EmptyCacheFailure) {
      return l10n.emptyCacheFailureMessage;
    } else if (failure is ServerDownFailure) {
      return l10n.serverDownFailureMessage;
    } else if (failure is UnauthorizedFailure) {
      return l10n.unauthorizedFailureMessage;
    } else if (failure is UnExpectedFailure) {
      return failure.message;
    } else {
      return l10n.unexpectedErrorMessage;
    }
  }
}
