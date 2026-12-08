import type { APIRoute } from 'astro';
import { getProjectPages, slugOf } from '../lib/projects';

// Elenco delle pagine per i motori di ricerca. I progetti nascosti non compaiono.
export const GET: APIRoute = async ({ site }) => {
  const italian = new Set((await getProjectPages('it')).map(slugOf));
  // Ogni voce è una coppia di pagine equivalenti: inglese e italiano.
  const pairs = [{ en: '/', it: '/it/' }, { en: '/contatti/', it: '/it/contatti/' }];
  for (const project of await getProjectPages('en')) {
    const slug = slugOf(project);
    if (italian.has(slug)) pairs.push({ en: `/projects/${slug}/`, it: `/it/projects/${slug}/` });
  }

  const absolute = (path: string) => new URL(path, site).href;
  const urls = pairs.flatMap((pair) =>
    [pair.en, pair.it].map((path) => `  <url>
    <loc>${absolute(path)}</loc>
    <xhtml:link rel="alternate" hreflang="en" href="${absolute(pair.en)}" />
    <xhtml:link rel="alternate" hreflang="it" href="${absolute(pair.it)}" />
  </url>`)
  );

  return new Response(
    `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">
${urls.join('\n')}
</urlset>
`,
    { headers: { 'Content-Type': 'application/xml; charset=utf-8' } }
  );
};
