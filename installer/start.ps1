$ErrorActionPreference = 'Stop'
$ProjectDir = Split-Path -Parent $PSScriptRoot
$RuntimeDir = Join-Path $env:LOCALAPPDATA 'Ilustre\runtime'
$NodeDir = Join-Path $RuntimeDir 'node'
$UvDir = Join-Path $RuntimeDir 'uv'
$EnvFile = Join-Path $ProjectDir '.env'
$CacheDir = Join-Path $ProjectDir '.uv-cache'

New-Item -ItemType Directory -Force -Path $RuntimeDir, $NodeDir, $UvDir, $CacheDir | Out-Null
Set-Location $ProjectDir
$env:UV_CACHE_DIR = $CacheDir

if (-not (Test-Path $EnvFile)) {
    Copy-Item (Join-Path $ProjectDir '.env.example') $EnvFile
}

$envText = Get-Content -Raw $EnvFile
if (($envText -notmatch '(?m)^LLM_API_KEY=.+$') -or ($envText -notmatch '(?m)^ZEP_API_KEY=.+$')) {
    Write-Host 'Configure suas chaves NVIDIA e Zep no arquivo .env que será aberto.' -ForegroundColor Yellow
    Start-Process notepad.exe -ArgumentList $EnvFile -Wait
    $envText = Get-Content -Raw $EnvFile
}
if (($envText -notmatch '(?m)^LLM_API_KEY=.+$') -or ($envText -notmatch '(?m)^ZEP_API_KEY=.+$')) {
    Write-Error 'As chaves LLM_API_KEY e ZEP_API_KEY precisam estar preenchidas no arquivo .env.'
    exit 1
}

$NodeExe = Join-Path $NodeDir 'node.exe'
if (-not (Test-Path $NodeExe)) {
    Write-Host 'Baixando Node.js LTS oficial...'
    $release = (Invoke-RestMethod 'https://nodejs.org/dist/index.json' | Where-Object { $_.version -like 'v22.*' -and $_.files -contains 'win-x64-zip' } | Select-Object -First 1).version
    if (-not $release) { throw 'Não foi possível localizar o Node.js LTS.' }
    $zip = Join-Path $RuntimeDir 'node.zip'
    Invoke-WebRequest "https://nodejs.org/dist/$release/node-$release-win-x64.zip" -OutFile $zip
    $unpack = Join-Path $RuntimeDir 'node-unpack'
    Expand-Archive -Force $zip $unpack
    $folder = Get-ChildItem $unpack -Directory | Select-Object -First 1
    Copy-Item (Join-Path $folder.FullName '*') $NodeDir -Recurse -Force
    Remove-Item $zip, $unpack -Recurse -Force
}
$env:Path = "$NodeDir;$env:Path"

$UvExe = Join-Path $UvDir 'uv.exe'
if (-not (Test-Path $UvExe)) {
    Write-Host 'Instalando uv oficial...'
    $env:UV_INSTALL_DIR = $UvDir
    Invoke-RestMethod 'https://astral.sh/uv/install.ps1' | Invoke-Expression
}
if (-not (Test-Path $UvExe)) { throw 'Não foi possível instalar uv.' }
$env:Path = "$UvDir;$env:Path"

if (-not (Test-Path (Join-Path $ProjectDir 'node_modules')) -or -not (Test-Path (Join-Path $ProjectDir 'backend\.venv'))) {
    Write-Host 'Instalando as dependências. A primeira instalação pode levar alguns minutos.'
    npm run setup:all
    if ($LASTEXITCODE -ne 0) { throw 'A instalação das dependências falhou.' }
}

Write-Host 'Abrindo Ilustre Pesquisa de Mercado em http://localhost:3000'
npm run dev
