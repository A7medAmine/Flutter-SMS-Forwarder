import 'forward_payload.dart';

enum ForwardResult { success, pending, failed }

class Forwarder {
  final String name;

  const Forwarder(this.name);

  Future<ForwardResult> send(ForwardPayload payload) {
    throw UnimplementedError('${name}Forwarder.send() not implemented yet (Phase 3)');
  }
}
