import { setTimeout as sleep } from 'node:timers/promises';
import { test } from '@e2e-dev/mobile';
import { expect } from 'e2e';

for (const user of ['ada', 'bob']) {
  test.setup(`sign in as ${user}`, { sessions: [user] }, async ({ app, screen, session }) => {
    await app.open();
    await screen.getByText(`Sign in as ${user}`).tap();
    await expect(screen.getByText(`signed in as ${user}`)).toBeVisible();
    await sleep(5_000); // give WebKit time to write the cookie to disk
    await session.save(user);
  });
}

test('restores ada', { session: 'ada' }, async ({ app, screen }) => {
  await app.open();
  await expect(screen.getByText('signed in as ada')).toBeVisible();
});

test('restores bob', { session: 'bob' }, async ({ app, screen }) => {
  await app.open();
  await expect(screen.getByText('signed in as bob')).toBeVisible();
});

test('starts signed out without a session', async ({ app, screen }) => {
  await app.open();
  await expect(screen.getByText('signed out')).toBeVisible();
});
