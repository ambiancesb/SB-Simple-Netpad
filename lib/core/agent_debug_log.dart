/// Retained as a compatibility shim for legacy call sites. Never records or transmits note content.
void agentDebugLog({
  required String location,
  required String message,
  required String hypothesisId,
  Map<String, Object?> data = const {},
}) {}
