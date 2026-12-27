import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// Relative asset paths ensure the SPA works under any GitHub Pages subpath (https://<user>.github.io/<repo>/)
export default defineConfig({
  base: './',
  plugins: [react()],
  build: {
    outDir: 'dist',
    assetsDir: 'assets',
    sourcemap: false,
  },
});
