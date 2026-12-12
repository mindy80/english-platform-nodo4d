# Verifica que la publicación inicial contiene el instalador previsto y su ficha firmada.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$zip = Join-Path $PSScriptRoot 'EnglishPlatform-Nodo4D-Windows-x64.zip'
$manifest = Join-Path $PSScriptRoot 'version.n4d'
if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne '9499721b84571c73bda8afde1f9352c06d906835e3f216e24154f3f9c32c64e5') { throw 'ZIP incorrecto.' }
if ((Get-FileHash -LiteralPath $manifest -Algorithm SHA256).Hash -ne '54d74aa87decf8b43387781130c8caa7232eff3d51e525886f3f9f9ac0430fe3') { throw 'Ficha incorrecta.' }
$destino = Join-Path $env:RUNNER_TEMP 'EnglishPlatform-Piloto'
Expand-Archive -LiteralPath $zip -DestinationPath $destino
$exe = Join-Path $destino 'Instalar-EnglishPlatform-Nodo4D.exe'
$meta = [IO.File]::ReadAllBytes($manifest)
Add-Type -TypeDefinition @'
using System.Security.Cryptography;
public static class PilotRSA {
    public static RSA Read(string pem) {
        RSA key = RSA.Create();
        key.ImportFromPem(pem);
        return key;
    }
}
'@
$publica = [PilotRSA]::Read([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'public.pem')))
if ($meta.Length -ne 512 -or !$publica.VerifyData([byte[]]$meta[0..127], [byte[]]$meta[128..511], [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1)) { throw 'Firma inválida.' }
$sha = (Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash
if ($sha -ne [Convert]::ToHexString([byte[]]$meta[32..63]) -or $sha -ne '0e0a3fe572b397046f582392535f8911257e1ca2e396a69cb279817a85876912') { throw 'Instalador incorrecto.' }
if ((Get-Item $exe).Length -ne [BitConverter]::ToUInt64($meta,20)) { throw 'Tamaño incorrecto.' }
Write-Host "Firma y SHA-256 correctos. $sha"

# Prueba los controles Win32 solo en el equipo temporal de GitHub Actions.
if ($env:GITHUB_ACTIONS -ne 'true' -or $env:RUNNER_ENVIRONMENT -ne 'github-hosted') { throw 'La prueba de instalación requiere el entorno temporal de GitHub.' }
Add-Type -TypeDefinition @'
using System;
using System.Text;
using System.Runtime.InteropServices;
public static class EnglishWindow {
 [DllImport("user32.dll",CharSet=CharSet.Unicode)] public static extern IntPtr FindWindowW(string cls, string title);
 [DllImport("user32.dll")] public static extern IntPtr GetDlgItem(IntPtr h, int id);
 [DllImport("user32.dll",CharSet=CharSet.Unicode)] public static extern bool PostMessageW(IntPtr h, uint msg, IntPtr wp, IntPtr lp);
 [DllImport("user32.dll")] public static extern bool IsWindowEnabled(IntPtr h);
}
'@
function Wait-EnglishWindow([string]$title) {
    foreach ($try in 1..80) {
        $handle = [EnglishWindow]::FindWindowW('Nodo4D.EnglishPlatform', $title)
        if ($handle -ne [IntPtr]::Zero) { return $handle }
        Start-Sleep -Milliseconds 250
    }
    throw "Windows no abrió $title"
}
$nombre = 'English Platform Nodo4D'
$proceso = Start-Process -FilePath $exe -PassThru
$instalador = Wait-EnglishWindow "Instalar $nombre"
$boton = [EnglishWindow]::GetDlgItem($instalador,10)
if ($boton -eq [IntPtr]::Zero) { throw 'Falta el botón de instalación.' }
if (![EnglishWindow]::PostMessageW($instalador,273,[IntPtr]10,$boton)) { throw 'No se pudo iniciar la instalación.' }
$app = Wait-EnglishWindow $nombre
$binario = Join-Path $env:LOCALAPPDATA 'Nodo4D\EnglishPlatform\EnglishPlatform.exe'
if ((Get-FileHash -LiteralPath $binario -Algorithm SHA256).Hash -ne $sha) { throw 'El archivo instalado difiere del original.' }
$shell = New-Object -ComObject WScript.Shell
foreach ($carpeta in 'DesktopDirectory','Programs') {
   $ruta = Join-Path ([Environment]::GetFolderPath($carpeta)) ($nombre + '.lnk')
   if (!(Test-Path -LiteralPath $ruta)) { throw "Falta el acceso en $carpeta" }
   $acceso = $shell.CreateShortcut($ruta)
   if ($acceso.TargetPath -ne $binario) { throw "Destino incorrecto en $carpeta" }
   Write-Host "OK. $carpeta"
}
$entrada = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Nodo4DEnglish'
if ($entrada.DisplayName -ne $nombre) { throw 'Falta el registro de desinstalación.' }
if ([EnglishWindow]::GetDlgItem($app,11) -eq [IntPtr]::Zero) { throw 'Falta el botón de instalación local.' }
[void][EnglishWindow]::PostMessageW($app,16,[IntPtr]::Zero,[IntPtr]::Zero)
Write-Host 'Instalación, accesos, registro y apertura en Windows correctos.'
