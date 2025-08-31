class MyException implements Exception {
  String message;
  String title;

  MyException({required this.message, required this.title});

  @override
  String toString() {
    return '$title: $message';
  }
}
class NoInternetException extends MyException {
  NoInternetException({required String msg,}) : super(message:msg, title: 'No Internet');
}
class ServerException extends MyException {
  ServerException({required String msg,}) : super(message: msg, title: 'Server Error');
}
class TimeOutException extends MyException {
  TimeOutException({required String msg,}) : super(message: msg, title: 'Time Out');
}
class FetchDataException extends MyException {
  FetchDataException({required String msg,}) : super(message: msg, title: 'Fetch Data Error');
}
class BadRequestException extends MyException {
  BadRequestException({required String msg,}) : super(message:msg, title: 'Bad Request');
}
class UnauthorizedException extends MyException {
  UnauthorizedException({required String msg,})
      : super(message: msg, title: 'Unauthorized');
}
class NotFoundException extends MyException {
  NotFoundException({required String msg,}) : super(message: msg, title: 'Not Found');
}
class MethodNotAllowedException extends MyException {
  MethodNotAllowedException({required String msg,})
      : super(message:msg, title: 'Method Not Allowed');
}