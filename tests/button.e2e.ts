import { test } from '@e2e-dev/mobile';
import { expect } from 'e2e';

test.beforeEach(async ({ app }) => app.open({ restart: true }));

for (const name of ['Sign in', 'Padded']) {
  test(`tap ${name}`, async ({ screen }) => {
    await screen.getByRole('button', name).tap();
    await expect(screen.getByTestId('last')).toHaveText(`pressed ${name}`);
  });
}

test('tap a swipe action', async ({ screen }) => {
  await screen.getByRole('listitem').nth(1).swipe({ direction: 'right' });
  await screen.getByRole('button', 'Archive').tap();
  await expect(screen.getByTestId('last')).toHaveText('pressed Archive');
});
