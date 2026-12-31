import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

/// Every reason an operation can fail. The UI turns a code into localized text,
/// so nothing below the presentation layer produces user-facing messages.
enum FailureCode {
  network,
  permissionDenied,
  notFound,
  quotaReached,
  unknown,
  // authentication
  invalidCredentials,
  emailInUse,
  weakPassword,
  invalidEmail,
  tooManyRequests,
  userDisabled,
  sessionExpired,
  // validation and business rules
  invalidInput,
  jobClosed,
  alreadyApplied,
  emailNotVerified,
  cvRequired,
  cvUnsupportedType,
  cvTooLarge,
  cvEmpty,
  imageTooLarge,
  interviewInPast,
  interviewPlaceRequired,
  deadlineInPast,
  deadlineBeforeOpening,
  notificationsDenied,
}

sealed class Failure extends Equatable implements Exception {
  const Failure(this.code);
  final FailureCode code;

  @override
  List<Object?> get props => [code];
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super(FailureCode.network);
}

class AuthFailure extends Failure {
  const AuthFailure(super.code);
}

class PermissionFailure extends Failure {
  const PermissionFailure([super.code = FailureCode.permissionDenied]);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure() : super(FailureCode.notFound);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.code);
}

class QuotaFailure extends Failure {
  const QuotaFailure() : super(FailureCode.quotaReached);
}

class UnknownFailure extends Failure {
  const UnknownFailure() : super(FailureCode.unknown);
}

typedef ResultFuture<T> = Future<Either<Failure, T>>;
