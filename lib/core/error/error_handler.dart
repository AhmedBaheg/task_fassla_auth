import 'package:dio/dio.dart';

class ErrorHandler implements Exception {
  final String message;
  final int? statusCode;

  ErrorHandler({required this.message, this.statusCode});

  factory ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      return ErrorHandler._fromDioException(error);
    } else {
      return ErrorHandler(message: error.toString());
    }
  }

  factory ErrorHandler._fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ErrorHandler(message: 'انتهت مهلة الاتصال بالخادم');
      case DioExceptionType.sendTimeout:
        return ErrorHandler(message: 'انتهت مهلة إرسال البيانات');
      case DioExceptionType.receiveTimeout:
        return ErrorHandler(message: 'انتهت مهلة استقبال البيانات');
      case DioExceptionType.badCertificate:
        return ErrorHandler(message: 'شهادة الأمان غير صالحة');
      case DioExceptionType.badResponse:
        return ErrorHandler._fromResponse(
          dioException.response?.statusCode,
          dioException.response?.data,
        );
      case DioExceptionType.cancel:
        return ErrorHandler(message: 'تم إلغاء الطلب');
      case DioExceptionType.connectionError:
        return ErrorHandler(message: 'يرجى التحقق من الاتصال بالإنترنت');
      case DioExceptionType.transformTimeout:
        return ErrorHandler(message: 'انتهت مهلة تحويل البيانات');
      case DioExceptionType.unknown:
        return ErrorHandler(message: 'حدث خطأ غير متوقع، يرجى المحاولة لاحقاً');
    }
  }

  factory ErrorHandler._fromResponse(int? statusCode, dynamic response) {
    String message = 'حدث خطأ في الاتصال بالخادم';
    if (response is Map<String, dynamic> && response.containsKey('message')) {
      message = response['message']?.toString() ?? message;
    } else if (statusCode == 400) {
      message = 'طلب غير صالح';
    } else if (statusCode == 401) {
      message = 'غير مصرح بك، يرجى تسجيل الدخول مجدداً';
    } else if (statusCode == 403) {
      message = 'ليس لديك صلاحية للوصول لهذا المحتوى';
    } else if (statusCode == 404) {
      message = 'المورد المطلوب غير موجود';
    } else if (statusCode == 500) {
      message = 'حدث خطأ داخلي في الخادم';
    }
    return ErrorHandler(message: message, statusCode: statusCode);
  }

  @override
  String toString() => message;
}
