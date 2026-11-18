<#
.SYNOPSIS
  Esporta le presentazioni PowerPoint dei progetti come immagini per il sito.

.DESCRIPTION
  Cerca in <Source>\<nome-progetto>\*.pptx (il nome della cartella deve coincidere con lo
  slug del progetto, per esempio cvrp-memetic). Per ogni presentazione esporta TUTTE le
  pagine, comprese quelle nascoste, come JPG in public/slides/<slug>/001.jpg, 002.jpg, ...
  e aggiorna src/data/slides.json.

  Vengono esportate solo le immagini delle pagine: le note del relatore e il file .pptx
  non finiscono mai nel sito. Richiede Microsoft PowerPoint installato.

.EXAMPLE
  powershell -File scripts/export-slides.ps1
  powershell -File scripts/export-slides.ps1 -Source "D:\altro\progetti"
#>
param(
  [string]$Source = (Join-Path $PSScriptRoot '..\..\MaccarroneAlessia\progetti'),
  [string]$OutDir = (Join-Path $PSScriptRoot '..\public\slides'),
  [string]$Manifest = (Join-Path $PSScriptRoot '..\src\data\slides.json'),
  [int]$Width = 1600
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path $Source)) { throw "Cartella sorgente non trovata: $Source" }
$Source = (Resolve-Path $Source).Path
$OutDir = [IO.Path]::GetFullPath($OutDir)
$Manifest = [IO.Path]::GetFullPath($Manifest)

if (Test-Path $OutDir) { Remove-Item $OutDir -Recurse -Force }
New-Item -ItemType Directory -Force $OutDir | Out-Null

$decks = [ordered]@{}
$app = New-Object -ComObject PowerPoint.Application

try {
  foreach ($dir in Get-ChildItem $Source -Directory | Sort-Object Name) {
    $files = @(Get-ChildItem $dir.FullName -Filter *.pptx -File | Where-Object { $_.Name -notlike '~$*' } | Sort-Object Name)
    if ($files.Count -eq 0) { continue }
    if ($files.Count -gt 1) {
      Write-Warning "$($dir.Name): trovati $($files.Count) file .pptx, uso il primo ($($files[0].Name))."
    }

    $slug = $dir.Name
    $target = Join-Path $OutDir $slug
    New-Item -ItemType Directory -Force $target | Out-Null

    # ReadOnly, senza titolo, senza finestra: il file originale non viene toccato.
    $pres = $app.Presentations.Open($files[0].FullName, -1, 0, 0)
    try {
      $ratio = $pres.PageSetup.SlideHeight / $pres.PageSetup.SlideWidth
      $height = [int][Math]::Round($Width * $ratio)
      $n = 0
      foreach ($slide in $pres.Slides) {
        $n++
        $file = Join-Path $target ('{0:D3}.jpg' -f $n)
        $slide.Export($file, 'JPG', $Width, $height)
      }
      $decks[$slug] = [ordered]@{ count = $n; width = $Width; height = $height }
      Write-Host "$slug : $n pagine ($($files[0].Name))"
    }
    finally { $pres.Close() }
  }
}
finally {
  $app.Quit()
  [void][Runtime.InteropServices.Marshal]::ReleaseComObject($app)
}

$json = if ($decks.Count -eq 0) { '{}' } else { $decks | ConvertTo-Json -Depth 4 }
[IO.File]::WriteAllText($Manifest, $json + "`n", (New-Object Text.UTF8Encoding $false))
Write-Host "Aggiornato $Manifest ($($decks.Count) presentazioni)"
