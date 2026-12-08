// Categorie di filtro della home, ricavate dai tag di ogni progetto.
// Non modifica le schede: serve solo a mostrare i pulsanti di filtro.
export const FILTER_KEYS = ['ml', 'medical', 'bio', 'opt', 'cloud', 'web', 'data'] as const;
export type FilterKey = (typeof FILTER_KEYS)[number];

const RULES: Record<FilterKey, string[]> = {
  ml: ['Machine Learning', 'Deep Learning', 'Transfer Learning', 'PyTorch', 'scikit-learn', 'Transformers', 'Vision Transformer', 'NLP', 'Explainable AI'],
  medical: ['Medical Imaging'],
  bio: ['Bioinformatics', 'Salmon', 'Snakemake'],
  opt: ['Metaheuristics', 'Optimization', 'Ant Colony Optimization', 'ILP'],
  cloud: ['Kubernetes', 'Terraform', 'AWS', 'Ansible', 'CI/CD', 'Docker', 'GitHub Actions'],
  web: ['Web', 'Web Development', 'Android', 'Mobile', 'Laravel', 'PHP', 'Next.js', 'React', 'Firebase', 'Spring Boot', 'Streamlit'],
  data: ['Data Mining', 'Data analysis', 'SQL', 'Database Design', 'Network analysis', 'NumPy', 'Statistics', 'Clustering', 'ER / UML'],
};

export function categoriesOf(tags: string[]): FilterKey[] {
  return FILTER_KEYS.filter((key) => tags.some((tag) => RULES[key].includes(tag)));
}
