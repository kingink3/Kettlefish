import { cpSync, copyFileSync } from 'node:fs';
import { extname } from 'node:path';
import { defineConfig } from 'vite';

export default defineConfig({
  base: './',
  publicDir: false,
  plugins: [{
    name: 'kettlefish-static-files',
    apply: 'build',
    closeBundle() {
      cpSync('assets', 'dist/assets', {
        recursive: true,
        filter: (source) => ['', '.webp'].includes(extname(source)),
      });
      for (const locale of ['en', 'uk']) {
        copyFileSync('public/story.' + locale + '.json', 'dist/story.' + locale + '.json');
      }
    },
  }],
});
