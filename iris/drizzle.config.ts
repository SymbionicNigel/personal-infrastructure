import { config as loadEnv } from 'dotenv';
import { defineConfig } from 'drizzle-kit';

if (!process.env.DATABASE_URL) {
  loadEnv({ path: '/compose/.env.iris.typegen', quiet: true });
}

const url = process.env.DATABASE_URL;
if (!url) throw new Error('DATABASE_URL is required');

export default defineConfig({
  dialect: 'postgresql',
  dbCredentials: { url },
  out: 'app/generated',
  schemaFilter: ['astarte'],
});
