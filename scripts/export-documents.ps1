<#
.SYNOPSIS
  Prepara le anteprime delle relazioni PDF da mostrare sul sito.

.DESCRIPTION
  Legge public/documenti/<slug>/*.pdf: sono le copie DA PUBBLICARE (l'intero PDF sara'
  visibile a chiunque). Per ognuna crea l'immagine della prima pagina con lo stesso
  nome (.jpg) e aggiorna src/data/documents.json. La pagina del progetto mostra
  l'anteprima; con un clic si apre il PDF.

  Non richiede programmi aggiuntivi: usa il lettore PDF di Windows.
  I PDF che Windows non riesce ad aprire senza password vengono rifiutati. Attenzione:
  un PDF con sole restrizioni sui permessi si apre e viene accettato, quindi controlla
  sempre il contenuto prima di pubblicarlo. Se un file ha problemi, non viene
  modificato nulla. Non usare qui gli originali privati di public/relazioni/.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts/export-documents.ps1
#>
param(
  [string]$Source = (Join-Path $PSScriptRoot '..\public\documenti'),
  [string]$Manifest = (Join-Path $PSScriptRoot '..\src\data\documents.json'),
  [string]$Projects = (Join-Path $PSScriptRoot '..\src\content\projects\it'),
  [int]$Width = 600
)

$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName System.Runtime.WindowsRuntime
Add-Type -AssemblyName System.Drawing
$null = [Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime]
$null = [Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType = WindowsRuntime]
$null = [Windows.Storage.Streams.InMemoryRandomAccessStream, Windows.Storage.Streams, ContentType = WindowsRuntime]

# Le funzioni di Windows sono asincrone: queste due righe permettono di attenderle.
$methods = [System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 }
$asTaskResult = $methods | Where-Object { $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' } | Select-Object -First 1
$asTaskAction = $methods | Where-Object { $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction' } | Select-Object -First 1
function Wait-Result($operation, [Type]$type) {
  $task = $asTaskResult.MakeGenericMethod($type).Invoke($null, @($operation))
  $task.Wait()
  return $task.Result
}
function Wait-Action($action) { $asTaskAction.Invoke($null, @($action)).Wait() }

function Save-FirstPage([string]$pdfPath, [string]$jpgPath) {
  $file = Wait-Result ([Windows.Storage.StorageFile]::GetFileFromPathAsync($pdfPath)) ([Windows.Storage.StorageFile])
  $pdf = Wait-Result ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($file)) ([Windows.Data.Pdf.PdfDocument])
  $page = $pdf.GetPage(0)
  try {
    $options = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $options.DestinationWidth = [uint32]$Width
    $stream = New-Object Windows.Storage.Streams.InMemoryRandomAccessStream
    Wait-Action ($page.RenderToStreamAsync($stream, $options))
    $reader = [System.IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($stream.GetInputStreamAt(0))
    $image = [System.Drawing.Image]::FromStream($reader)
    $bitmap = New-Object System.Drawing.Bitmap($image.Width, $image.Height)
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    $graphics.Clear([System.Drawing.Color]::White)
    $graphics.DrawImage($image, 0, 0, $image.Width, $image.Height)
    $bitmap.Save($jpgPath, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $result = @{ pages = [int]$pdf.PageCount; width = $bitmap.Width; height = $bitmap.Height }
    $graphics.Dispose(); $bitmap.Dispose(); $image.Dispose(); $stream.Dispose()
    return $result
  }
  finally { $page.Dispose() }
}

if (-not (Test-Path $Source)) { New-Item -ItemType Directory -Force $Source | Out-Null }
$Source = (Resolve-Path $Source).Path
$Manifest = [IO.Path]::GetFullPath($Manifest)

$staging = Join-Path ([IO.Path]::GetTempPath()) ('export-documents-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force $staging | Out-Null
$documents = [ordered]@{}
$ready = @()
try {
  foreach ($dir in Get-ChildItem $Source -Directory | Sort-Object Name) {
    $pdfs = @(Get-ChildItem $dir.FullName -Filter *.pdf -File | Sort-Object Name)
    if ($pdfs.Count -eq 0) { continue }
    $slug = $dir.Name
    if (-not (Test-Path (Join-Path $Projects "$slug.md"))) {
      throw "La cartella '$slug' non corrisponde a nessun progetto. Non ho modificato nulla."
    }
    $items = @()
    foreach ($pdf in $pdfs) {
      if ($pdf.Name -cnotmatch '^[a-z0-9][a-z0-9-]*\.pdf$') {
        throw "$slug\$($pdf.Name): usa un nome in minuscolo, con trattini e senza spazi (es. relazione.pdf). Non ho modificato nulla."
      }
      $jpgName = $pdf.BaseName + '.jpg'
      $temp = Join-Path $staging "$slug--$jpgName"
      try { $info = Save-FirstPage $pdf.FullName $temp }
      catch { throw "$slug\$($pdf.Name): non riesco ad aprirlo (richiede una password o e' danneggiato?). Non ho modificato nulla." }
      $ready += @{ temp = $temp; final = (Join-Path $dir.FullName $jpgName) }
      $items += [ordered]@{ file = $pdf.Name; preview = $jpgName; pages = $info.pages; width = $info.width; height = $info.height }
      Write-Host "$slug : $($pdf.Name), $($info.pages) pagine. L'INTERO PDF sara' pubblico."
    }
    $documents[$slug] = @($items)
  }

  # Anteprime di PDF che non ci sono piu': le tolgo (solo quelle create da questo script).
  if (Test-Path $Manifest) {
    $old = Get-Content $Manifest -Raw | ConvertFrom-Json
    foreach ($property in @($old.PSObject.Properties)) {
      foreach ($item in @($property.Value)) {
        $folder = Join-Path $Source $property.Name
        $previous = Join-Path $folder $item.preview
        if ((Test-Path $previous) -and -not (Test-Path (Join-Path $folder $item.file))) { Remove-Item $previous }
      }
    }
  }
  foreach ($entry in $ready) { Copy-Item $entry.temp $entry.final -Force }
  $json = if ($documents.Count -eq 0) { '{}' } else { $documents | ConvertTo-Json -Depth 5 }
  [IO.File]::WriteAllText($Manifest, $json + "`n", (New-Object Text.UTF8Encoding $false))
  Write-Host "Aggiornato $Manifest ($($ready.Count) documenti)"
}
finally {
  if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
}
