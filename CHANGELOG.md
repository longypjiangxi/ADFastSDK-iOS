# Changelog

## 1.8.1 (2026-12-14)

- Documentation is now in English.
- No changes to SDK behavior.

## 1.8.0 (2026-12-10)

- Install reports from users who allowed tracking are sent to a dedicated tracking domain. All other requests are unchanged. No code changes are needed in your app.
- The privacy manifest declares tracking and the tracking domain.
- Added `ADFastConfig.trackingBaseURL` (default `nil`). You normally leave it unset; when you set `baseURL` for testing, it follows `baseURL`.

## 1.7.1 (2026-12-10)

- Fixed App Store upload validation error ITMS-91064 for apps that integrated 1.7.0.

## 1.7.0 (2026-12-09)

- The SDK is distributed as a prebuilt `ADFastSDK.xcframework`, with Swift Package Manager and CocoaPods support.
- **Behavior change:** `.debug` mode only affects logging and no longer changes the server. The SDK talks to production by default; set `config.baseURL` yourself for testing.
- Removed `ADFastEnvironment.defaultBaseURL`.
