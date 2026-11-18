# Alessia Maccarrone · Portfolio

Il mio portfolio personale: una raccolta dei progetti che ho sviluppato durante gli studi di Informatica,
con un'attenzione particolare a machine learning, deep learning e analisi dei dati.

**Sito online:** https://maccarronealessia.github.io

*Personal portfolio collecting the projects I built during my Computer Science studies, with a focus on machine learning, deep learning and data analysis.*

---

## Cosa c'è nel sito

- **Progetti universitari** ognuno con descrizione, tecnologie, risultati e link al codice.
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
- Uno script **PowerShell** converte i miei PowerPoint in immagini: esporta tutte le pagine, comprese quelle
  nascoste, e lascia fuori le note del relatore.
- **GitHub Actions** compila e pubblica il sito su **GitHub Pages** a ogni push.

## Eseguirlo in locale

Serve Node.js 22 o superiore.

```bash
npm install
npm run dev
```

L'anteprima è su http://localhost:4321. Con `npm run build` il sito completo viene generato in `dist/`.

## Contatti

- [LinkedIn](https://linkedin.com/in/MaccarroneAlessia)
- [GitHub](https://github.com/MaccarroneAlessia)
- maccalessia@gmail.com
