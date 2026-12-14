# ADFastSDK for iOS

The ADFast attribution SDK for iOS. It reports the install once the user has responded to the App Tracking Transparency (ATT) prompt, and handles SKAdNetwork registration and conversion value updates automatically.

- Current version: 1.8.1 (see [CHANGELOG.md](CHANGELOG.md))
- Minimum deployment target: iOS 15.0
- Distributed as a prebuilt `ADFastSDK.xcframework` for device and simulator

## 1. Installation

### Swift Package Manager

In Xcode, choose **File → Add Package Dependencies**, enter this repository's URL, select version 1.8.1 or later, and add `ADFastSDK` to your app target.

### CocoaPods

```ruby
pod 'ADFastSDK', :git => 'https://github.com/longypjiangxi/ADFastSDK-iOS.git', :tag => '1.8.1'
```

## 2. Before you start

1. Create your app in the ADFast dashboard. Choose **iOS** as the platform, enter the app's bundle ID as the package name, and enable the app.
2. Get the key pair for this iOS app:
   - **SDK key**: shown in the dashboard.
   - **SDK secret**: provided by ADFast.
   - Test and production environments use different key pairs. Android keys do not work on iOS.
3. Add these keys to your app's `Info.plist`:

| Key | Required | Notes |
|---|---|---|
| `NSUserTrackingUsageDescription` | Yes | The text shown in the ATT prompt. Without it the prompt never appears and the SDK never reports the install. |
| `NSAdvertisingAttributionReportEndpoint` | Yes, if ADFast should receive SKAdNetwork postback copies | Use the endpoint provided by ADFast. |

You do not need `SKAdNetworkItems`. That key is for apps that display ads.

## 3. Usage

### Start the SDK

Call this once in `application(_:didFinishLaunchingWithOptions:)`:

```swift
import ADFastSDK

let config = ADFastConfig(sdkKey: "YOUR_SDK_KEY", sdkSecret: "YOUR_SDK_SECRET")
ADFast.shared.start(config: config)
```

By default the SDK talks to the production environment and prints no logs.

### Testing your integration

To test, turn on debug mode and point the SDK at the test environment. ADFast provides the test environment URL. Keep this code inside `#if DEBUG` so it never ships in a release build:

```swift
#if DEBUG
var config = ADFastConfig(sdkKey: "TEST_SDK_KEY", sdkSecret: "TEST_SDK_SECRET", environment: .debug)
config.baseURL = URL(string: "TEST_ENVIRONMENT_URL")!
#else
var config = ADFastConfig(sdkKey: "YOUR_SDK_KEY", sdkSecret: "YOUR_SDK_SECRET")
#endif
ADFast.shared.start(config: config)
```

| | `.debug` | `.production` (default) |
|---|---|---|
| Logs | Printed by default. Filter the Xcode console by `[ADFast]`. | Off by default |
| Identifier redaction in logs | Off by default | On by default |
| Server | Production, unless you set `baseURL` | Production |

### Showing the ATT prompt

**Option 1: the SDK shows it (default).** The prompt appears about one second after the app becomes active. No extra code is needed.

**Option 2: your app decides when.**

```swift
config.autoRequestTracking = false
ADFast.shared.start(config: config)

// Later, while the app is active, for example in viewDidAppear of your first screen:
ADFast.shared.requestTrackingAuthorization { status in
    // .notDetermined / .restricted / .denied / .authorized
}
```

The SDK reports the install after the user responds, whether they allow or deny tracking.

### API

| API | Description |
|---|---|
| `ADFast.shared.start(config:)` | Starts the SDK. Only the first call in each launch has an effect. |
| `requestTrackingAuthorization(completion:)` | Shows the ATT prompt if the user has not responded yet. The completion handler runs on the main thread. |
| `afid` | The ADFast ID of this install. `nil` before `start`. Use it to link server-side events to the install. |
| `isInstallReported` | Whether this install has been reported successfully. |
| `setDataCollectionEnabled(_:)` | Turns data collection on or off. The setting persists. Pass `false` if the user declines your privacy policy; the SDK then reports nothing. |
| `setLogHandler(_:)` | Receives the SDK's debug logs. Set it before `start`. |
| `ADFast.sdkVersion` | The SDK version. |

### Configuration

| Option | Default | Description |
|---|---|---|
| `sdkKey` / `sdkSecret` (initializer) | None | Your key pair. |
| `environment` (initializer) | `.production` | Run mode. It only affects logging. |
| `baseURL` | Production | Server root URL. Set it only for testing. |
| `trackingBaseURL` | `nil` | Server root URL for install reports from users who allowed tracking. You normally leave this unset; when you set `baseURL`, it follows `baseURL`. |
| `logEnabled` | `true` in debug, `false` in production | Whether to print `[ADFast]` debug logs. |
| `logRedactsIdentifiers` | `false` in debug, `true` in production | Whether identifiers are redacted in logs. |
| `autoRequestTracking` | `true` | Whether the SDK shows the ATT prompt itself. |
| `skanEnabled` | `true` | Whether to use SKAdNetwork. It also has to be enabled for your app on the ADFast side. |
| `userNo` | `nil` | Your own user identifier, up to 128 characters. Sent with the install report when set. |

## 4. Before you release

- The release build uses the production key pair and does not set `config.baseURL`.
- No leftover `config.logEnabled = true` or `config.logRedactsIdentifiers = false`.
- `NSUserTrackingUsageDescription` contains your final text, and `NSAdvertisingAttributionReportEndpoint` is set.
- App Store Connect privacy questionnaire: declare Device ID (IDFA, IDFV) as used for tracking. If you set `userNo`, declare User ID as well.
- The SDK ships its own privacy manifest, which declares tracking and its tracking domain. You do not need to repeat it in your app's privacy manifest.
- Depend on a release version, not on a branch.

## License

Proprietary. All rights reserved.
