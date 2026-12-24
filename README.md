# iOS: context.storage.clear() keeps the app's App Group data

1. `npm install && app/build.sh`
2. `xcrun simctl install <udid> app/build/GroupLogin.app`
3. `IOS_UDID=<udid> npx e2e run`

The app saves the signed-in user in its own `UserDefaults`, in its App Group's `UserDefaults` and in a file in the App Group container. After `context.storage.clear()`, only the first one is gone. Even that one can stay when the app wrote it just before the call, so its test runs five times.
