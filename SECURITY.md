# Security status — 1.0.1 development

Not ready for store release. This branch contains initial authorization hardening, not cryptographic authentication.

## Remaining release gates
- Use a reviewed authenticated encrypted transport with independently verified peer identity (no accept-all certificate callbacks), and reject downgrade to plaintext.
- Bind approval to the verified session and transcript; prevent replay and impersonation.
- Expire pending pairing requests and remove stale dialogs; test concurrent connections and reconnects.
- Bound WebSocket frame allocation before decoding, add rate limits, and handle oversized local notes without silently losing sync.
- Verify relay authorization, malformed input, spoofed identity, disconnect, and pairing on all five platforms.
- Run flutter analyze, flutter test and real-device network tests.

Discovery metadata is untrusted. Approved peers can read and relay notes. Do not use sensitive data until the release gates pass.
