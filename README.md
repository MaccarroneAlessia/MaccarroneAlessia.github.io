# Alessia Maccarrone · Portfolio

Il mio portfolio personale: una raccolta dei miei progetti universitari e personali,
con un'attenzione particolare a machine learning, deep learning e analisi dei dati.

**Sito online:** https://maccarronealessia.github.io

*Personal portfolio collecting my university and personal projects, with a focus on machine learning, deep learning and data analysis.*

---

## Cosa c'è nel sito

- **Progetti universitari e personali** in due sezioni, con descrizione, tecnologie e, quando disponibili, link a codice e relazioni.
- **Presentazioni** dei progetti consultabili pagina per pagina o a schermo intero, direttamente dal sito.
- **Due lingue**, italiano e inglese, con selettore nell'intestazione.
- Tema chiaro e scuro in base alle impostazioni del dispositivo e layout responsive.

## Come l'ho costruito

Volevo un sito leggero e veloce, senza framework pesanti, in cui aggiungere un progetto significasse
scrivere un file di testo. Per questo:

- **[Astro](https://astro.build)** e TypeScript generano pagine statiche; non c'è codice che gira sul server.
- Ogni progetto è un file **Markdown** per lingua, validato da uno schema, e un file di configurazione
  decide quali progetti sono visibili.
- Il visualizzatore delle presentazioni è in **JavaScript** puro, senza librerie.
- Uno script **PowerShell** converte i miei PowerPoint in immagini: le pagine nascoste si possono mostrare solo
  nelle miniature oppure escludere, e le note del relatore restano fuori dal sito.
- **GitHub Actions** compila e pubblica il sito su **GitHub Pages** a ogni push.

## Eseguirlo in locale

Serve Node.js 22 o superiore.

```bash
npm install
npm run dev
```

L'anteprima è su http://localhost:4321. Con `npm run build` il sito completo viene generato in `dist/`.

## Contatti

- [LinkedIn](https://www.linkedin.com/in/alessia-maccarrone/)
- [GitHub](https://github.com/MaccarroneAlessia)
- maccalessia@gmail.com
