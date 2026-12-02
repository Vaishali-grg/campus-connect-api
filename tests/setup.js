import fs from 'fs';

// Load .env if it exists. In CI, the variables come from the workflow instead.
if (fs.existsSync('.env')) {
  process.loadEnvFile('.env');
}