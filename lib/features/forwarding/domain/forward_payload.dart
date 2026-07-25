class ForwardPayload {
  final String contactName;
  final String senderNumber;
  final String body;
  final DateTime receivedAt;
  final String? simSlot;
  final int historyId;

  const ForwardPayload({
    required this.contactName,
    required this.senderNumber,
    required this.body,
    required this.receivedAt,
    this.simSlot,
    required this.historyId,
  });
}
