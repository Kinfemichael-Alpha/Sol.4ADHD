class MiniAppHandoff {
  const MiniAppHandoff({
    required this.fromId,
    required this.toId,
    required this.payload,
  });

  final String fromId;
  final String toId;
  final String payload;
}
