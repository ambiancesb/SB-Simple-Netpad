import 'dart:convert';

import 'package:netpad/core/models/protocol_message.dart';

class ProtocolCodec {
  static const maxMessageBytes = 1024 * 1024;

  static String encode(ProtocolMessage message) =>
      jsonEncode(message.toJson());

  static ProtocolMessage? decode(String data) {
    try {
      if (data.length > maxMessageBytes || utf8.encode(data).length > maxMessageBytes) return null;
      final json = jsonDecode(data) as Map<String, dynamic>;
      if (json['v'] != 1 || !_valid(json)) return null;
      return ProtocolMessage.fromJson(json);
    } catch (_) {
      return null;
    }
  }
  static bool _valid(Map<String, dynamic> json) {
    bool str(String key, int max, {bool empty = false}) {
      final value = json[key];
      return value is String && value.length <= max && (empty || value.isNotEmpty);
    }
    switch (json['type']) {
      case MessageTypes.pairRequest:
        return str('requestId', 128) && str('fromId', 128) && str('fromName', 256);
      case MessageTypes.pairResponse:
        return str('requestId', 128) && json['accepted'] is bool;
      case MessageTypes.pairComplete:
        return str('sessionToken', 128);
      case MessageTypes.docSnapshot:
      case MessageTypes.docUpdate:
        final revision = json['revision'];
        return revision is int && revision >= 0 &&
            str('text', maxMessageBytes, empty: true) && str('originId', 128);
      case MessageTypes.peerDisconnect:
        return str('peerId', 128);
      default:
        return false;
    }
  }
}
