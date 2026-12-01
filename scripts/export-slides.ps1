<#
.SYNOPSIS
  Esporta le presentazioni PowerPoint dei progetti come immagini per il sito.

.DESCRIPTION
  Cerca in <Source> (default: la cartella presentazioni/ del sito, ignorata da git)
  \<nome-progetto>\*.pptx (il nome della cartella deve coincidere con lo
  slug del progetto, per esempio cvrp-memetic). Esporta le pagine come JPG in
  public/slides/<slug>/001.jpg, 002.jpg, ... e aggiorna src/data/slides.json.

  Le pagine nascoste in PowerPoint si possono trattare in due modi (vedi -HiddenSlides):
  - Thumbnails (predefinito): compaiono nelle miniature, segnate come nascoste,
    e la presentazione le salta. Chiunque puo' vederle.
  - Exclude: non vengono esportate e non compaiono in nessuna parte del sito.

  Per escludere UNA SINGOLA pagina (nascosta o no), scrivi #nonpubblicare nelle note
  del relatore di quella pagina. L'etichetta segue la pagina anche se la sposti, vale con
  entrambi i modi ed e' sufficiente salvare il .pptx. Se nelle note c'e' un'etichetta che
  inizia con #non ma non e' scritta bene, lo script si ferma senza modificare nulla.

  Vengono esportate solo le immagini delle pagine: le note del relatore, i commenti e il
  file .pptx non finiscono nel sito. Richiede Microsoft PowerPoint installato.

  Protezioni:
  - le slide attuali vengono sostituite solo dopo che tutte le esportazioni sono riuscite;
  - se non trova nessun .pptx, o se manca una presentazione gia' presente nel sito,
    si ferma senza modificare nulla (vedi -RemoveMissing);
  - PowerPoint viene chiuso solo se non era gia' in esecuzione.

.PARAMETER HiddenSlides
  Thumbnails o Exclude. La scelta viene ricordata in slides.json per ogni presentazione:
  alle esportazioni successive resta valida anche senza ripetere il parametro.
  Attenzione: se togli una presentazione con -RemoveMissing, la sua scelta si perde.

.PARAMETER Project
  Limita -HiddenSlides a uno o piu' progetti (slug separati da virgola).
  Senza -Project, -HiddenSlides vale per tutte le presentazioni.

.PARAMETER RemoveMissing
  Toglie dal sito le presentazioni che non sono piu' nella cartella sorgente.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts/export-slides.ps1
  powershell -ExecutionPolicy Bypass -File scripts/export-slides.ps1 -HiddenSlides Exclude -Project mwvc-aco
  powershell -ExecutionPolicy Bypass -File scripts/export-slides.ps1 -HiddenSlides Thumbnails -Project mwvc-aco
  powershell -ExecutionPolicy Bypass -File scripts/export-slides.ps1 -Source "D:\altro\progetti"
  powershell -ExecutionPolicy Bypass -File scripts/export-slides.ps1 -RemoveMissing
#>
param(
  [string]$Source = (Join-Path $PSScriptRoot '..\presentazioni'),
  [string]$OutDir = (Join-Path $PSScriptRoot '..\public\slides'),
  [string]$Manifest = (Join-Path $PSScriptRoot '..\src\data\slides.json'),
  [int]$Width = 1600,
  [ValidateSet('Thumbnails', 'Exclude')]
  [string]$HiddenSlides,
  [string[]]$Project,
  [switch]$RemoveMissing
)

$ErrorActionPreference = 'Stop'

# Testo delle note del relatore. Serve solo a cercare l'etichetta: non viene mai scritto
# in nessun file ne' mostrato a schermo.
function Get-NotesText($slide) {
  if ($slide.HasNotesPage -eq 0) { return '' }
  $parts = foreach ($shape in $slide.NotesPage.Shapes) {
    if ($shape.HasTextFrame -ne 0 -and $shape.TextFrame.HasText -ne 0) { $shape.TextFrame.TextRange.Text }
  }
  return ($parts -join "`n")
}
# Tollera maiuscole e spazi o trattini: #nonpubblicare, #NonPubblicare, # non pubblicare.
$ExcludeTag = '(?i)#\s*non[\s_-]*pubblicare\b'
$SimilarTag = '(?i)#\s*non[\s_-]*pu'

if (-not (Test-Path $Source)) { throw "Cartella sorgente non trovata: $Source" }
$Source = (Resolve-Path $Source).Path
$OutDir = [IO.Path]::GetFullPath($OutDir)
$Manifest = [IO.Path]::GetFullPath($Manifest)

# 1) Cerco le presentazioni PRIMA di toccare qualsiasi file.
$found = [ordered]@{}
foreach ($dir in Get-ChildItem $Source -Directory | Sort-Object Name) {
  $files = @(Get-ChildItem $dir.FullName -Filter *.pptx -File | Where-Object { $_.Name -notlike '~$*' } | Sort-Object Name)
  if ($files.Count -eq 0) { continue }
  if ($files.Count -gt 1) {
    Write-Warning "$($dir.Name): trovati $($files.Count) file .pptx, uso il primo ($($files[0].Name))."
  }
  $found[$dir.Name] = $files[0]
}
if ($found.Count -eq 0 -and -not $RemoveMissing) {
  throw "Nessun file .pptx nelle sottocartelle di $Source. Non ho modificato nulla."
}

# Con "powershell -File" un elenco "a,b" arriva come un'unica stringa: la divido.
$Project = @($Project | ForEach-Object { "$_" -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if ($Project.Count -gt 0 -and -not $HiddenSlides) {
  throw "-Project va usato insieme a -HiddenSlides. Non ho modificato nulla."
}
$unknown = @($Project | Where-Object { -not $found.Contains($_) })
if ($unknown.Count -gt 0) {
  throw "-Project: nessuna presentazione per $($unknown -join ', '). Non ho modificato nulla."
}

# 2) Una presentazione gia' nel sito ma assente nella sorgente non va cancellata per sbaglio.
$published = @()
$previousMode = @{}
if (Test-Path $Manifest) {
  $old = Get-Content $Manifest -Raw | ConvertFrom-Json
  if ($old) {
    foreach ($property in $old.PSObject.Properties) {
      $published += $property.Name
      if ($property.Value.hiddenMode) { $previousMode[$property.Name] = $property.Value.hiddenMode }
    }
  }
}
$missing = @($published | Where-Object { -not $found.Contains($_) })
if ($missing.Count -gt 0 -and -not $RemoveMissing) {
  throw "Queste presentazioni sono nel sito ma non in ${Source}: $($missing -join ', '). Non ho modificato nulla. Rimetti i .pptx nelle loro cartelle, oppure aggiungi -RemoveMissing per toglierle dal sito."
}

# Come trattare le pagine nascoste: parametro, altrimenti la scelta precedente, altrimenti miniature.
$modes = @{}
foreach ($slug in @($found.Keys)) {
  if ($HiddenSlides -and ($Project.Count -eq 0 -or $Project -contains $slug)) { $mode = $HiddenSlides }
  elseif ($previousMode.ContainsKey($slug)) { $mode = $previousMode[$slug] }
  else { $mode = 'Thumbnails' }
  # Un valore sconosciuto non deve far pubblicare per errore le pagine nascoste.
  if (@('thumbnails', 'exclude') -notcontains $mode) {
    throw "${slug}: valore hiddenMode non valido in slides.json ('$mode'). Non ho modificato nulla."
  }
  $modes[$slug] = $mode.ToLowerInvariant()
}

# 3) Esporto in una cartella temporanea: le slide attuali restano intatte finche' non e' tutto pronto.
$staging = Join-Path ([IO.Path]::GetTempPath()) ('export-slides-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force $staging | Out-Null

$decks = [ordered]@{}
try {
  $wasRunning = [bool](Get-Process -Name POWERPNT -ErrorAction SilentlyContinue)
  $app = New-Object -ComObject PowerPoint.Application
  try {
    foreach ($slug in @($found.Keys)) {
      $source_file = $found[$slug]
      $target = Join-Path $staging $slug
      New-Item -ItemType Directory -Force $target | Out-Null

      # Se il file e' gia' aperto, lo uso cosi' com'e' e non lo chiudo.
      $pres = $null
      foreach ($p in $app.Presentations) { if ($p.FullName -eq $source_file.FullName) { $pres = $p } }
      $openedHere = $null -eq $pres
      if ($openedHere) {
        # ReadOnly, senza titolo, senza finestra: il file originale non viene toccato.
        $pres = $app.Presentations.Open($source_file.FullName, -1, 0, 0)
      }
      else {
        Write-Warning "${slug}: il file e' gia' aperto in PowerPoint, esporto la versione aperta (anche le modifiche non salvate)."
      }
      try {
        $ratio = $pres.PageSetup.SlideHeight / $pres.PageSetup.SlideWidth
        $height = [int][Math]::Round($Width * $ratio)
        $mode = $modes[$slug]
        $n = 0
        $hidden = @()
        $excluded = 0
        $tagged = @()
        foreach ($slide in $pres.Slides) {
          $isHidden = $slide.SlideShowTransition.Hidden -ne 0
          # Etichetta nelle note: la pagina non viene esportata, nascosta o no.
          $notes = Get-NotesText $slide
          if ($notes -match $ExcludeTag) { $tagged += $slide.SlideIndex; continue }
          if ($notes -match $SimilarTag) {
            throw "${slug}: nelle note della pagina $($slide.SlideIndex) c'e' un'etichetta scritta male. Scrivi #nonpubblicare. Non ho modificato nulla."
          }
          # Exclude: la pagina nascosta non viene proprio esportata.
          if ($isHidden -and $mode -eq 'exclude') { $excluded++; continue }
          $n++
          $file = Join-Path $target ('{0:D3}.jpg' -f $n)
          # Export disegna solo la pagina: le note del relatore non fanno parte dell'immagine.
          $slide.Export($file, 'JPG', $Width, $height)
          # Thumbnails: il sito la mostra nelle miniature e la presentazione la salta.
          if ($isHidden) { $hidden += $n }
        }
        if ($n -eq 0) { throw "${slug}: non c'e' nessuna pagina da pubblicare. Non ho modificato nulla." }
        $decks[$slug] = [ordered]@{ count = $n; width = $Width; height = $height; hidden = @($hidden); hiddenMode = $mode }
        if ($mode -eq 'exclude') {
          Write-Host "$slug : $n pagine pubblicate, $excluded nascoste ESCLUSE ($($source_file.Name))"
        }
        else {
          Write-Host "$slug : $n pagine, $($hidden.Count) nascoste VISIBILI nelle miniature ($($source_file.Name))"
        }
        if ($tagged.Count -gt 0) {
          Write-Host "$slug : escluse con #nonpubblicare le pagine $($tagged -join ', ') (numeri del PowerPoint)"
        }
      }
      finally { if ($openedHere) { $pres.Close() } }
    }
  }
  finally {
    if (-not $wasRunning -and $app.Presentations.Count -eq 0) { $app.Quit() }
    [void][Runtime.InteropServices.Marshal]::ReleaseComObject($app)
  }

  # Nel sito devono finire solo immagini: niente .pptx, note o altri file.
  $extra = @(Get-ChildItem $staging -Recurse -File | Where-Object { $_.Extension -ne '.jpg' })
  if ($extra.Count -gt 0) { throw "File inattesi nell'esportazione: $($extra.Name -join ', '). Non ho modificato nulla." }

  # 4) Tutto esportato: ora sostituisco le slide e aggiorno l'elenco.
  if (Test-Path $OutDir) { Remove-Item $OutDir -Recurse -Force }
  New-Item -ItemType Directory -Force (Split-Path $OutDir -Parent) | Out-Null
  Copy-Item $staging $OutDir -Recurse

  $json = if ($decks.Count -eq 0) { '{}' } else { $decks | ConvertTo-Json -Depth 4 }
  [IO.File]::WriteAllText($Manifest, $json + "`n", (New-Object Text.UTF8Encoding $false))
  Write-Host "Aggiornato $Manifest ($($decks.Count) presentazioni)"
}
finally {
  if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
}
