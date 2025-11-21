/// Clase base para representar fallos en la aplicación
abstract class Failure {
  final String message;
  
  const Failure(this.message);
  
  @override
  String toString() => message;
}

/// Fallo en la conexión de red
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Error de conexión. Verifica tu internet.']);
}

/// Fallo en el servidor (5xx)
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Error del servidor. Intenta más tarde.']);
}

/// Fallo en la solicitud del cliente (4xx)
class ClientFailure extends Failure {
  const ClientFailure([super.message = 'Solicitud inválida.']);
}

/// Fallo en la base de datos local
class DatabaseFailure extends Failure {
  const DatabaseFailure([super.message = 'Error en la base de datos local.']);
}

/// Fallo desconocido
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Error desconocido.']);
}
