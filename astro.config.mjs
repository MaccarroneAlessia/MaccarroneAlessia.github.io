import { defineConfig } from 'astro/config';
import { readFileSync, rmSync } from 'node:fs';
import { fileURLToPath } from 'node:url';

// Le slide dei progetti nascosti (projects.config.json) non devono finire nel sito.
const removeHiddenSlides = {
  name: 'remove-hidden-slides',
  hooks: {
    'astro:build:done': ({ dir }) => {
      const config = JSON.parse(
        readFileSync(new URL('./src/data/projects.config.json', import.meta.url), 'utf8')
      );
      for (const [slug, visible] of Object.entries(config)) {
        if (visible === false) {
          for (const folder of ['slides', 'documenti']) {
            rmSync(fileURLToPath(new URL(`${folder}/${slug}`, dir)), { recursive: true, force: true });
          }
        }
      }
    },
  },
};

export default defineConfig({
  site: 'https://maccarronealessia.github.io',
  integrations: [removeHiddenSlides],
});
