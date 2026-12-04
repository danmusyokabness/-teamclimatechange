import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
export default defineConfig({ site: 'https://teamclimatechange.org', integrations: [sitemap({ filter: (p) => !p.includes('/admin') })] });
