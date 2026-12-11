import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:netpad/services/protocol_codec.dart';

void main() {
  test('rejects wrong version, unknown types and malformed payloads', () {
    for (final value in [
      {'v': 2, 'type': 'pair_request'},
      {'v': 1, 'type': 'unknown'},
      {'v': 1, 'type': 'pair_response', 'requestId': 'r', 'accepted': 'yes'},
      {'v': 1, 'type': 'doc_update', 'revision': -1, 'text': '', 'originId': 'a'},
      {'v': 1, 'type': 'peer_disconnect', 'peerId': ''},
    ]) {
      expect(ProtocolCodec.decode(jsonEncode(value)), isNull);
    }
  });
  test('rejects oversized messages', () {
    expect(ProtocolCodec.decode(List.filled(ProtocolCodec.maxMessageBytes + 1, 'a').join()), isNull);
  });
  test('accepts well formed document update', () {
    expect(ProtocolCodec.decode('{"v":1,"type":"doc_update","revision":1,"text":"hello","originId":"a"}'), isNotNull);
  });
}
