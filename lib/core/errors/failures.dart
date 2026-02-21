abstract class Failure {
  final String message;
  
  const Failure(this.message);
  
  @override
  String toString() => message;
}

class ServerFailure extends Failure {
  final int? statusCode;
  
  const ServerFailure(String message, [this.statusCode]) : super(message);
  
  @override
  String toString() => 'ServerFailure: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
}

class NetworkFailure extends Failure {
  const NetworkFailure(String message) : super(message);
  
  @override
  String toString() => 'NetworkFailure: $message';
}
