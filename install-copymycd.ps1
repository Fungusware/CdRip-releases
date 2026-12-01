# Installs "Copy my CD", the easy version of CdRip. Run in PowerShell:
#   irm https://raw.githubusercontent.com/Fungusware/CdRip-releases/main/install-copymycd.ps1 | iex
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # the progress display makes downloads very slow in Windows PowerShell
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    # One fixed version, checked against its fingerprint before anything in it is run.
    $version = '0.9.4'
    $sha256 = 'FC6979BCA25F44288C9FE80370136588E5658C841C6EB83163CF394943104C17'
    $url = "https://github.com/Fungusware/CdRip-releases/releases/download/copymycd-v$version/CopyMyCD-$version-win-x64.zip"

    if (-not [Environment]::Is64BitOperatingSystem) { throw 'Copy my CD needs 64-bit Windows 10 or 11.' }
    if (Get-Process CopyMyCD -ErrorAction SilentlyContinue) { throw 'Close Copy my CD first, then run this again.' }

    $temp = Join-Path ([IO.Path]::GetTempPath()) "CopyMyCD-install-$([guid]::NewGuid().ToString('N'))"
    New-Item -ItemType Directory $temp | Out-Null
    try {
        $zip = Join-Path $temp 'CopyMyCD.zip'
        Write-Host "Downloading Copy my CD $version (about 53 MB)..."
        Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
        if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $sha256) {
            throw 'The download is damaged or has been changed, so nothing was installed.'
        }
        Write-Host 'Installing. A small window may ask for an email address; you can press Skip.'
        Expand-Archive $zip -DestinationPath $temp
        powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $temp 'CopyMyCD\Install.ps1')
        if ($LASTEXITCODE -ne 0) { throw 'The installation did not finish.' }
    }
    finally { Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue }
}
