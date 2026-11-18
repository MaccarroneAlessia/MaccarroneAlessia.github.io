import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

const projects = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/projects' }),
  schema: z.object({
    title: z.string(),
    summary: z.string(),
    course: z.string().optional(),
    tags: z.array(z.string()),
    repo: z.string().url(),
    demo: z.string().url().optional(),
    order: z.number(),
  }),
});

export const collections = { projects };
