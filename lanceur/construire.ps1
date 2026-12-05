# Construit le lanceur des programmes exportés (BlocStudioLanceur.exe),
# puis le recopie, encodé en base64, dans js/lanceur-data.js pour que
# BlocStudio puisse l'utiliser sans serveur (y compris ouvert en file://).
#
# Utilisation : powershell -ExecutionPolicy Bypass -File lanceur\construire.ps1
# Aucun outil à installer : le compilateur C# fait partie de Windows.

$ErrorActionPreference = 'Stop'
$ici = $PSScriptRoot
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$sdk = Join-Path $ici 'sdk'
$icone = Join-Path $ici 'icone.ico'
$exe = Join-Path $ici 'BlocStudioLanceur.exe'

if (-not (Test-Path $icone)) { & (Join-Path $ici 'creer-icone.ps1') -Sortie $icone }

& $csc /nologo /target:winexe /platform:x64 /optimize+ "/out:$exe" "/win32icon:$icone" `
  "/reference:$sdk\Microsoft.Web.WebView2.Core.dll" `
  "/reference:$sdk\Microsoft.Web.WebView2.WinForms.dll" `
  /reference:System.Windows.Forms.dll /reference:System.Drawing.dll `
  "/resource:$sdk\Microsoft.Web.WebView2.Core.dll,Microsoft.Web.WebView2.Core.dll" `
  "/resource:$sdk\Microsoft.Web.WebView2.WinForms.dll,Microsoft.Web.WebView2.WinForms.dll" `
  "/resource:$sdk\WebView2Loader.dll,WebView2Loader.dll" `
  (Join-Path $ici 'Lanceur.cs')
if ($LASTEXITCODE -ne 0) { throw "La compilation du lanceur a échoué." }

$base64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($exe))
$js = "// Généré par lanceur/construire.ps1 — ne pas modifier à la main.`n" +
      "window.BlocStudioLanceur = '$base64';`n"
[IO.File]::WriteAllText((Join-Path $ici '..\js\lanceur-data.js'), $js, (New-Object Text.UTF8Encoding $false))

"Lanceur construit : $exe ($((Get-Item $exe).Length) octets)"

# BlocStudio lui-même en application Windows, à la racine. Les fichiers de l'éditeur
# (après la mise à jour de js/lanceur-data.js ci-dessus) y sont intégrés dans site.zip :
# le .exe peut être distribué seul.
$racine = (Resolve-Path (Join-Path $ici '..')).Path
$zip = Join-Path $env:TEMP "blocstudio-site-$PID.zip"
Add-Type -AssemblyName System.IO.Compression
$fichiers = @('index.html', 'LICENSE', 'LOGICIELS-TIERS.md' | ForEach-Object { Get-Item (Join-Path $racine $_) })
$fichiers += 'css', 'js', 'lib' | ForEach-Object { Get-ChildItem (Join-Path $racine $_) -Recurse -File }
$date = [DateTimeOffset]::new(2000, 1, 1, 0, 0, 0, [TimeSpan]::Zero) # même contenu → même zip → pas de nouvelle extraction
$flux = [IO.File]::Create($zip)
$archive = New-Object IO.Compression.ZipArchive($flux, [IO.Compression.ZipArchiveMode]::Create)
foreach ($f in $fichiers | Sort-Object FullName) {
  $nom = $f.FullName.Substring($racine.Length + 1).Replace('\', '/')
  $entree = $archive.CreateEntry($nom, [IO.Compression.CompressionLevel]::Optimal)
  $entree.LastWriteTime = $date
  $sortie = $entree.Open()
  $octets = [IO.File]::ReadAllBytes($f.FullName)
  $sortie.Write($octets, 0, $octets.Length)
  $sortie.Dispose()
}
$archive.Dispose()
$flux.Dispose()
"Fichiers de l'éditeur intégrés : $($fichiers.Count) fichiers, $((Get-Item $zip).Length) octets compressés"

$studio = Join-Path $ici '..\BlocStudio.exe'
& $csc /nologo /target:winexe /platform:x64 /optimize+ "/out:$studio" "/win32icon:$icone" `
  "/reference:$sdk\Microsoft.Web.WebView2.Core.dll" `
  "/reference:$sdk\Microsoft.Web.WebView2.WinForms.dll" `
  /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:System.Web.Extensions.dll `
  /reference:System.IO.Compression.dll "/resource:$zip,site.zip" `
  "/resource:$sdk\Microsoft.Web.WebView2.Core.dll,Microsoft.Web.WebView2.Core.dll" `
  "/resource:$sdk\Microsoft.Web.WebView2.WinForms.dll,Microsoft.Web.WebView2.WinForms.dll" `
  "/resource:$sdk\WebView2Loader.dll,WebView2Loader.dll" `
  (Join-Path $ici 'Studio.cs')
$code = $LASTEXITCODE
Remove-Item $zip
if ($code -ne 0) { throw "La compilation de BlocStudio.exe a échoué." }
"BlocStudio construit : $((Resolve-Path $studio).Path) ($((Get-Item $studio).Length) octets)"
