import type { E2EConfig } from 'e2e';
import { mobile } from '@e2e-dev/mobile';

export default {
  projectId: 'ios-session-cookies',
  tests: 'tests/*.e2e.ts',
  targets: [{ name: 'ios', engine: mobile({ platform: 'ios', device: process.env.IOS_UDID, app: { bundleId: 'dev.example.cookies' } }) }],
} satisfies E2EConfig;
