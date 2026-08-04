# GAEA AI Neo Station Desktop

Flutter desktop client for the GAEA AI Neo Station handoff and local-resource
workflow. The shared Dart layer is identical on macOS and Windows. Platform
code is limited to the native window and the Local Access transport adapter.

## Implemented development slice

- Safe Web-to-desktop handoff claim against the original office and
  WorkContext.
- Foreground-only folder selection and explicit, expiring least-privilege
  grants.
- Cloud/local grant state merge where either side can deny access.
- Writeback preview, approval/version gate, apply result confirmation,
  conflict handling, and `unknown` no-replay behavior.
- Local audit summaries that contain logical references only.
- gRPC client generated from `contracts/local-access-proto/v1/local_access.proto`.
- Stateful contract fakes for success, denial, cancellation, conflict,
  offline, and unknown-result tests.

The app starts in a visibly labelled contract-Mock mode until Cloud API host,
desktop authentication, signed IPC session issuance, and platform release
configuration are supplied. Mock success is development evidence only.

## Run and verify

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d macos
flutter build macos --debug
flutter build windows --debug # run on Windows
```

Generate protocol clients after changing the proto:

```bash
buf lint
buf generate
```

Verify the Go Local Access service from the repository root:

```bash
cd server
go test -race ./internal/localaccess/...
```

The production Local Access service must listen only on a current-user Unix
domain socket on macOS or a current-SID named pipe on Windows. It must never
open a TCP listener. Signing, notarization, installer/update policy, minimum OS
versions, approved brand/launcher-icon assets, the native selector integration,
and the OS secret-store implementation remain release gates defined by the SDD;
this project does not claim those gates are complete.
