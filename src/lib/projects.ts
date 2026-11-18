import { getCollection, type CollectionEntry } from 'astro:content';
import config from '../data/projects.config.json';
import slides from '../data/slides.json';
import type { Lang } from '../i18n';

export type Deck = { count: number; width: number; height: number };

export const slugOf = (entry: CollectionEntry<'projects'>) => entry.id.split('/')[1];

// Un progetto è visibile se in projects.config.json non è impostato a false.
export const isVisible = (slug: string) =>
  (config as Record<string, boolean>)[slug] !== false;

export async function getVisibleProjects(lang: Lang) {
  const all = await getCollection('projects');
  return all
    .filter((p) => p.id.startsWith(`${lang}/`) && isVisible(slugOf(p)))
    .sort((a, b) => a.data.order - b.data.order);
}

export const getDeck = (slug: string): Deck | undefined =>
  (slides as Record<string, Deck>)[slug];
