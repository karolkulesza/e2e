import { test } from '@e2e-dev/mobile';
import { expect } from 'e2e';

test('storage.clear() signs the user out', async ({ app, context, screen }) => {
  await app.open();
  await screen.getByText('Sign in').tap();
  await expect(screen.getByText('Group defaults: ada')).toBeVisible();
  await expect(screen.getByText('Group file: ada')).toBeVisible();

  await context.storage.clear();
  await app.open();
  await expect.soft(screen.getByText('App defaults: nobody')).toBeVisible();
  await expect.soft(screen.getByText('Group defaults: nobody')).toBeVisible();
  await expect.soft(screen.getByText('Group file: nobody')).toBeVisible();
});
