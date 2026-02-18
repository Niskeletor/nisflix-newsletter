import { defineConfig } from 'astro/config';

// https://astro.build/config
export default defineConfig({
  site: 'https://newsletter.nisflix.local',
  output: 'static',
  build: {
    format: 'directory',
    assets: '_assets'
  },
  compressHTML: true,
  prefetch: true,
  vite: {
    build: {
      cssMinify: true,
      minify: true
    }
  }
});
