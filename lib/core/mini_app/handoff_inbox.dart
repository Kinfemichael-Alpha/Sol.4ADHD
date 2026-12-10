import 'mini_app_handoff.dart';

class HandoffInbox {
  final Map<String, MiniAppHandoff> _pending = {};

  void send(MiniAppHandoff handoff) => _pending[handoff.toId] = handoff;

  MiniAppHandoff? take(String toId) => _pending.remove(toId);
}
