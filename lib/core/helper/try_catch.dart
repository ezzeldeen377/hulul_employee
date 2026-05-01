import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'dart:io';
import 'package:hulul_employee/core/error_handler/exceptions.dart';

Future<T> executeTryCatchData<T>(Future<T> Function() function) async {
  try {
    return await function();
  } on SocketException catch (e) {
    throw NetworkException('Network Error: ${e.message}');
  } on HttpException catch (e) {
    throw ServerException('HTTP Error: ${e.message}');
  } on FormatException catch (e) {
    throw ParseException('Format Error: ${e.message}');
  } on AuthException {
    print("@@@@@@@@@@@@@@@@@");
    rethrow; // Already a known, expected exception
  } on AppException {
    rethrow; // Also custom known exception
  } catch (e, stackTrace) {
    // Log unexpected error with optional stack trace if needed
    print('Unexpected Error: $e');
    print('StackTrace: $stackTrace');

    throw AppException('Unexpected error occurred. Please try again later.');
  }
}
Future<Either<AppException, T>> executeTryCatchRepo<T>(
  Future<T> Function() function,
) async {
  try {
    final result = await function();
    return Right(result);
  } on NetworkException catch (e) {
    return Left(e);
  } on ServerException catch (e) {
    return Left(e);
  } on ClientException catch (e) {
    return Left(e);
  } on ParseException catch (e) {
    return Left(e);
  } on AuthException catch (e) {
    return Left(e);
  } on AppException catch (e) {
    return Left(e); // حتى لو ما ذكرت نوع مخصص
  } catch (e, stackTrace) {
    // في حالة استثناء غير معروف
    print('Unexpected Error: $e');
    print('StackTrace: $stackTrace');
    return Left(AppException('Unexpected error occurred: ${e.toString()}'));
  }
}


String _mapFirebaseError(String code) {
  switch (code) {
    case 'email-already-in-use':
      return 'This email is already registered.';
    case 'invalid-email':
      return 'Invalid email address.';
    case 'invalid-credential':
      return 'Email or password is incorrect.';
    case 'weak-password':
      return 'Password is too weak.';
    case 'user-not-found':
      return 'No user found for this email.';
    case 'wrong-password':
      return 'Incorrect password.';
    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';
    default:
      return 'An error occurred: $code';
  }
}
