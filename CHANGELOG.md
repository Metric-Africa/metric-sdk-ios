# Changelog

All notable changes to the **MetricSDK** project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.3.2] - 2026-12-06

### Changed
- **Documentation**: Added an API credential security warning to the README and the Example app. Clients are advised not to hardcode `clientKey` / `secretKey` in source or version control, to fetch them from their authenticated backend at runtime (best practice), or at minimum to inject them via CI/CD build-time secrets (noting these remain embedded in the shipped IPA).

---

## [1.3.1] - 2026-12-03

### Added
- **Structured, PII-Safe SDK Logging**: Added `MetricLogLevel` (`.none`, `.error`, `.warning`, `.info`, `.debug`), `MetricLogCategory`, and optional `MetricLogHandler` on `MetricSDKConfiguration` backed by Apple's unified logging (`os.Logger` under subsystem `africa.metric.MetricSDK`).
- **Step-by-Step Lifecycle Breadcrumbs**: Instrumented SDK initialization, token verification, capture mode/engine selection (`IDLive`, `OZ`, `iProov`, `OS`), initiation, upload/IAD liveness check, status polling, and completion with sanitized, zero-PII messages (`.info` default).
- **Logging & PII Safety Unit Tests**: Added `MetricLoggerTests` verifying log level filtering, URL query-string stripping, outcome payload redaction, thread safety, and end-to-end PII/credential non-leakage.

### Removed
- **Raw Network Response Dumps**: Removed all raw `NETWORK API RESPONSE`, `FORM DATA API RESPONSE`, and `CHECK CAPTURE LIVENESS RESPONSE` console prints (URLs with query tokens and raw JSON/PII) as well as stray debug `print(...)` statements across the SDK.

### Fixed
- **Legacy NFC Logger Defaults & Thread Safety**: Defaulted legacy NFC `Log.logLevel` to `.none`, prevented `PassportReader.init` from resetting `Log.logLevel` back to `.info`, and synchronized `Log`'s shared `DateFormatter` and stored log buffer.

---

## [1.3.0] - 2026-12-02

### Added
- **IDLiveFace Liveness & IAD Support**: Integrated `IDLiveFaceCamera`, `IDLiveFaceDetection`, and `IDLiveFaceIAD` frameworks for front-camera liveness capture and injection-attack detection (`check-capture-liveness`).
- **Retryable Failure Handling**: Added optional retry support to `VerificationFailureViewController` for recoverable capture failures.
- **Combined Initialization Overload**: Added `Metric.initialize(clientKey:secretKey:environment:)` to configure API credentials and target environment together.
- **Unit Tests**: Added comprehensive Swift Testing coverage for credential management, view models, coordinator routing, and SDK dismissal.

### Changed
- **In-Memory Credential Store**: Replaced Keychain persistence for SDK API credentials with a thread-safe in-memory `MetricCredentialStore` so switching keys always takes effect immediately without stale keys surviving across launches.
- **Coordinator Architecture Refactor**: Introduced `VerificationFlowCoordinator`, `VerificationSession`, and modular view models (`TokenVerificationViewModel`, `CameraModesViewModel`, `ImageUploadViewModel`), replacing blocking `Thread.sleep` polling with main-thread timers.
- **SPM Packaging**: Updated `build.sh` and `release.sh` to package and publish `IDLiveFaceCamera`, `IDLiveFaceDetection`, and `IDLiveFaceIAD` XCFrameworks alongside `MetricSDK` in the public `MetricSDKSPM` wrapper package.

### Fixed
- **Environment Switching**: Changed `Constant.baseUrl` from a `static let` to a computed `static var` so switching between `.sandbox` and `.production` takes effect immediately.
- **Stuck Blur Overlay on Dismissal**: Fixed dismissal paths in `LaunchMetricSDK`, `CameraSelectionViewController`, success/failure screens, and iProov/OZ loaders so `LaunchMetricSDK`'s blur overlay is always cleared cleanly without dismissing host-app modals.
- **HTTP 401 Hanging Requests**: Ensured `NetworkManager` invokes its completion handler on HTTP `401` responses instead of leaving loaders stuck indefinitely.

---

## [1.2.2] - 2026-10-04

### Added
- **SwiftUI Integration**: The SDK now includes a built-in `.metricVerification` view modifier for seamless integration into SwiftUI architectures. No need to build custom `UIViewControllerRepresentable` wrappers.

---

## [1.2.1] - 2026-10-03

### Added
- **Swift Package Manager support**: The SDK can now be installed via SPM from `https://github.com/Metric-Africa/metric-sdk-ios`. Add the **`MetricSDKSPM`** package product to your app target. Code is unchanged: continue to use `import MetricSDK`.
- iProov (`11.0.3`) and OZ Liveness SDK (`8.7.0`, including on-device resources) are resolved and embedded automatically when installing via SPM.

### Changed
- Minimum iOS deployment target is iOS 15.0+ when installing via Swift Package Manager (CocoaPods remains iOS 13.0+).
- Distribution is now built as an `XCFramework` zip via `build.sh`, which also outputs the SPM checksum.
- Documentation: README updated with SPM installation instructions.

### Deprecated
- CocoaPods will not receive further updates. The latest CocoaPods release remains `1.1.0`. Please migrate to Swift Package Manager.

### Notes
- `1.2.0` was an interim release of the SPM packaging and is superseded by `1.2.1`. Use `1.2.1` or later.

---

## [1.1.0] - 2026-05-20

### Removed
- **OpenSSL Dependency**: Completely removed `OpenSSL-Universal` and its accompanying static/dynamic libraries (`OpenSSL.xcframework`) from the codebase, resolving security and vulnerability issues.

### Changed
- **NFC Cryptography Stubs**: Stubbed out OpenSSL-dependent functions (`aesMAC`, `oidToBytes`, and public key parsing in `DataGroup15` / `NFCPassportModel`) to safely bypass OpenSSL without breaking the core SDK compile targets.
- **Example App Embedding**: Explicitly added `iProov.xcframework` and `OZLivenessSDK.xcframework` to the **Embed Frameworks** build phase of the `Example` app target to resolve dynamic link (`dyld`) runtime launching crashes.

### Fixed
- **Error Redeclaration**: Resolved the conflict of the `OpenSSLError` enum redeclaration in `NFCPassportReaderError.swift` and `OpenSSLUtils.swift`.
- **Project Configuration Cleanliness**: Purged lingering build configurations, header, and runtime search paths (`LD_RUNPATH_SEARCH_PATHS`) associated with `OpenSSL-Universal`.

---

## [1.0.701] - 2026-02-15

### Fixed
- Minor bug fixes.

---

## [1.0.700] - 2026-01-08

### Changed
- Minor improvements and user interface changes.

---

## [1.0.600] - 2025-12-08

### Changed
- Minor improvements and user interface changes.

---

## [1.0.5057] - 2024-12-08

### Added
- Extended and basic data modes for additional information on the verification success screen.

---

## [1.0.505] - 2024-07-30

### Added
- Extra error display dialog for invalid sessions.

### Changed
- Verification success screen no longer displays personal details.

### Fixed
- Minor internal improvements.

---

## [1.0.503] - 2024-05-24

### Added
- Added `PrivacyInfo` privacy manifest file.
- Added sheet detailing selfie taking tips.
- Support for more vendors.

### Changed
- Dropped minimum iOS deployment target to iOS 12.X+.

### Fixed
- Minor internal improvements.

---

## [1.0.502] - 2024-05-18

### Added
- Added sheet detailing selfie taking tips.
- Support for more vendors.

### Changed
- Dropped minimum iOS deployment target to iOS 12.X+.

---

## [1.0.401] - 2024-03-19

### Changed
- Minor user interface changes.

---

## [1.0.4] - 2024-02-02

### Changed
- Minor enhancements and user interface polish.

---

## [1.0.3] - 2024-01-09

### Added
- Added the ability to `POST` the generated token directly to a custom URL.
- Added exception handling for `null` cases in `successHandler` and `errorHandler`.

---

## [1.0.2] - 2024-01-01

### Added
- Added CocoaPods support for integration.

### Changed
- Reorganized the directory structure of bindings to make installation simpler.

---

## [1.0.0] - 2023-12-16

### Added
- Initial release of MetricSDK.
