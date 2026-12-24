import { test } from '@e2e-dev/mobile';
import { expect } from 'e2e';

test.setup('sign in', { sessions: ['user'] }, async ({ app, screen, session }) => {
  await app.open();
  await screen.getByTestId('sign-in').tap();
  await expect(screen.getByTestId('status')).toHaveText('signed in');
  await session.save('user');
});

test('starts signed in', { session: 'user' }, async ({ app, screen }) => {
  await app.open();
  await expect(screen.getByTestId('status')).toHaveText('signed in');
});
