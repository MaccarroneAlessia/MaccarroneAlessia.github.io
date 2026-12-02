import { getCollection, type CollectionEntry } from 'astro:content';
import config from '../data/projects.config.json';
import slides from '../data/slides.json';
import inProgress from '../data/in-progress.json';
import documents from '../data/documents.json';
import type { Lang } from '../i18n';

// hidden: numeri (da 1) delle pagine nascoste in PowerPoint e mostrate solo nelle miniature.
// hiddenMode: scelta usata da scripts/export-slides.ps1; con 'exclude' le nascoste non esistono nel sito.
export type Deck = {
  count: number; width: number; height: number;
  hidden?: number[]; hiddenMode?: 'thumbnails' | 'exclude';
};

export const slugOf = (entry: CollectionEntry<'projects'>) => entry.id.split('/')[1];

// Un progetto è visibile se in projects.config.json non è impostato a false.
export const isVisible = (slug: string) =>
  (config as Record<string, boolean>)[slug] !== false;

// Un progetto è "in corso" se il suo slug è elencato in src/data/in-progress.json.
export const isInProgress = (slug: string) => (inProgress as string[]).includes(slug);

export async function getVisibleProjects(lang: Lang) {
  const all = await getCollection('projects');
  return all
    .filter((p) => p.id.startsWith(`${lang}/`) && isVisible(slugOf(p)))
    .sort((a, b) => a.data.order - b.data.order);
}

// Un progetto "in arrivo" ha solo la scheda in home, a meno che abbia già immagini da mostrare.
export const hasPage = (p: CollectionEntry<'projects'>) => !p.data.comingSoon || p.data.brand.length > 0;

export const getProjectPages = async (lang: Lang) =>
  (await getVisibleProjects(lang)).filter(hasPage);

// Relazioni PDF pubblicate nel sito (elenco creato da scripts/export-documents.ps1).
export type Doc = { file: string; preview: string; pages: number; width: number; height: number };
export const getDocuments = (slug: string): Doc[] => (documents as Record<string, Doc[]>)[slug] ?? [];

export const getDeck =(slug: string): Deck | undefined =>
  (slides as Record<string, Deck>)[slug];
