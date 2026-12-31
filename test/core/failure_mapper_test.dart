import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';

void main() {
  FirebaseException firebase(String code) => FirebaseException(plugin: 'test', code: code);

  test('maps Firebase codes to typed failures', () {
    expect(mapFailure(firebase('permission-denied')), const PermissionFailure());
    expect(mapFailure(firebase('unavailable')), const NetworkFailure());
    expect(mapFailure(firebase('not-found')), const NotFoundFailure());
    expect(mapFailure(firebase('resource-exhausted')), const QuotaFailure());
    expect(mapFailure(firebase('email-already-in-use')), const AuthFailure(FailureCode.emailInUse));
    expect(mapFailure(firebase('something-new')), const UnknownFailure());
  });

  test('does not reveal whether an account exists', () {
    expect(mapFailure(firebase('user-not-found')), mapFailure(firebase('wrong-password')));
  });

  test('maps other errors and keeps failures unchanged', () {
    expect(mapFailure(const SocketException('x')), const NetworkFailure());
    expect(mapFailure(StateError('x')), const UnknownFailure());
    const failure = ValidationFailure(FailureCode.jobClosed);
    expect(mapFailure(failure), same(failure));
  });

  test('guard returns the value or the mapped failure', () async {
    expect(await guard(() async => 1), const Right<Failure, int>(1));
    expect(
      await guard<int>(() async => throw firebase('unavailable')),
      const Left<Failure, int>(NetworkFailure()),
    );
  });
}
