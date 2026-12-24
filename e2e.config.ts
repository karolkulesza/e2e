import type { E2EConfig } from 'e2e';
import { mobile } from '@e2e-dev/mobile';

export default {
  projectId: 'ios-webview-cookies',
  tests: 'tests/*.e2e.ts',
  workers: 1,
  targets: [{ name: 'ios', engine: mobile({ platform: 'ios', device: process.env.IOS_UDID, app: { bundleId: 'dev.example.webcookies' } }) }],
} satisfies E2EConfig;
