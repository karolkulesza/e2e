# iOS 26: saved sessions mix up WebView cookies

1. `npm install && app/build.sh`
2. `xcrun simctl install <udid> app/build/WebCookies.app`
3. `node server.mjs &`
4. `IOS_UDID=<udid> npx e2e run`

On iOS 26.5, `restores ada` and `starts signed out without a session` fail. On iOS 18.6 all five tests pass.
