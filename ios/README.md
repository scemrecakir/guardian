# Guardian Baby iOS starter
Native iOS shell targeting iOS 12.0+. It launches the existing HTTPS Guardian Baby service using SFSafariViewController.

IMPORTANT: This is not yet a native WebRTC camera/audio implementation. The supplied Android APK is a WebView wrapper and does not expose the web signaling source/API. iOS 12 WKWebView media capture cannot be assumed to work. A real native two-way camera/audio client requires the actual signaling API contract and compatible native WebRTC SDK. Do not distribute this starter as a verified baby monitor client.

Bundle ID: com.guardian.baby.ios
Minimum iOS: 12.0
Target device: iPhone 5s (ARM64), subject to SDK and dependency compatibility.
A signed installable IPA additionally requires Apple Developer signing assets.