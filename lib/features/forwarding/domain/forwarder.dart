import 'forward_payload.dart';

class ForwardResult {
  final String method;
  final bool success;
  final String? errorMessage;
  final String? destinationNumber;

  const ForwardResult({
    required this.method,
    required this.success,
    this.errorMessage,
    this.destinationNumber,
  });

  String get statusLabel => success ? 'sent' : 'failed';
}

class Forwarder {
  final String name;

  const Forwarder(this.name);

  Future<ForwardResult> send(ForwardPayload payload) {
    throw UnimplementedError('${name}Forwarder.send() not implemented');
  }
}
