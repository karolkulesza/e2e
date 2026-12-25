import { expect, test } from 'e2e';

test('a menu answers getByRole("button")', async ({ app, screen }) => {
  await app.open();
  await expect(screen.getByRole('button', 'Export')).toBeVisible();
});

test('tap a menu in a list row', async ({ app, screen }) => {
  await app.open();
  await screen.getByTestId('export-menu').tap();
  await screen.getByRole('button', 'As PDF').tap();
  await expect(screen.getByTestId('picked')).toHaveText('pdf');
});

test('tap an icon menu', async ({ app, screen }) => {
  await app.open();
  await screen.getByLabel('Options').tap();
  await screen.getByRole('button', 'By name').tap();
  await expect(screen.getByTestId('picked')).toHaveText('name');
});
