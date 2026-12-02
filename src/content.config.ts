import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

const projects = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/projects' }),
  schema: z.object({
    title: z.string(),
    summary: z.string(),
    course: z.string().optional(),
    tags: z.array(z.string()),
    category: z.enum(['university', 'personal']).default('university'),
    comingSoon: z.boolean().default(false), // "in arrivo": solo la scheda in home, senza pagina
    repo: z.string().url().optional(), // assente se il codice non è pubblico
    demo: z.string().url().optional(),
    // Immagini di brand identity (file in public/brand/<slug>/), mostrate nella pagina del progetto.
    brand: z.array(z.object({ src: z.string().startsWith('/brand/'), alt: z.string().min(1) })).default([]),
    instagram: z.string().url().optional(), // pagine social del progetto: il pulsante compare solo se c'è l'indirizzo
    tiktok: z.string().url().optional(),
    report: z.string().url().optional(), // report o relazione pubblicata in un repo
    presentation: z.string().url().optional(), // presentazione nel repo: usata solo se non ci sono slide nel sito
    order: z.number(),
  }),
});

export const collections = { projects };
