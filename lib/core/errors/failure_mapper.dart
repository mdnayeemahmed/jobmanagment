import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:jobmanagment/core/errors/failures.dart';

/// Runs a data-layer call and converts anything it throws to a typed [Failure].
ResultFuture<T> guard<T>(Future<T> Function() run) async {
  try {
    return Right(await run());
  } catch (e) {
    return Left(mapFailure(e));
  }
}

Failure mapFailure(Object error) {
  if (error is Failure) return error;
  if (error is SocketException || error is TimeoutException) {
    return const NetworkFailure();
  }
  if (error is FirebaseException) {
    // Codes only: messages can contain document paths or e-mail addresses.
    debugPrint('Firebase error: ${error.plugin}/${error.code}');
    return switch (error.code) {
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' ||
      'invalid-login-credentials' => const AuthFailure(FailureCode.invalidCredentials),
      'email-already-in-use' => const AuthFailure(FailureCode.emailInUse),
      'weak-password' => const AuthFailure(FailureCode.weakPassword),
      'invalid-email' => const AuthFailure(FailureCode.invalidEmail),
      'too-many-requests' => const AuthFailure(FailureCode.tooManyRequests),
      'user-disabled' => const AuthFailure(FailureCode.userDisabled),
      'user-token-expired' ||
      'requires-recent-login' ||
      'unauthenticated' => const AuthFailure(FailureCode.sessionExpired),
      'network-request-failed' || 'unavailable' || 'deadline-exceeded' => const NetworkFailure(),
      'permission-denied' => const PermissionFailure(),
      'not-found' => const NotFoundFailure(),
      // The free Firebase plan has daily limits.
      'resource-exhausted' => const QuotaFailure(),
      _ => const UnknownFailure(),
    };
  }
  debugPrint('Unexpected error: ${error.runtimeType}');
  return const UnknownFailure();
}
