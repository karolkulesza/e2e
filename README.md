# iOS session loses a cookie set just before `session.save()`

```bash
npm install
app/build.sh
xcrun simctl install <udid> app/build/CookieApp.app
node server.mjs &
IOS_UDID=<udid> npx e2e run
```

`starts signed in` fails: the restored app is signed out.
