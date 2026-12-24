import { test } from '@e2e-dev/mobile';
import { expect } from 'e2e';

test('storage.clear() empties the App Group', async ({ app, context, screen }) => {
  await app.open();
  await screen.getByText('Sign in').tap();
  await expect(screen.getByText('Group defaults: ada')).toBeVisible();
  await expect(screen.getByText('Group file: ada')).toBeVisible();

  await context.storage.clear();
  await app.open();
  await expect.soft(screen.getByText('Group defaults: nobody')).toBeVisible();
  await expect.soft(screen.getByText('Group file: nobody')).toBeVisible();
});

for (let i = 1; i <= 5; i++) {
  test(`storage.clear() right after sign-in clears UserDefaults, run ${i}`, async ({ app, context, screen }) => {
    await app.open({ launchArguments: ['--sign-in'] });
    await context.storage.clear();
    await app.open();
    await expect(screen.getByText('App defaults: nobody')).toBeVisible();
  });
}
