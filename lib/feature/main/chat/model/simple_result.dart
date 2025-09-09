import '../../../../core/constants/error_firebase_codes.dart';

class SimpleResult<T> {
  final bool isSuccess;
  final ErrorFirebaseCodes? errorCode;
  final String? errorMessage;
  final dynamic content;
  final T? data;

  SimpleResult({required this.isSuccess, this.errorCode, this.errorMessage, this.content, this.data});
}

abstract class GenericResponse<T> {
  T fromJson(Map<String, dynamic> json);
}
