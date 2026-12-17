$ErrorActionPreference = 'Stop'

try {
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
        Write-Host 'Preencha as chaves NVIDIA e Zep no arquivo .env. Elas ficam somente neste computador.' -ForegroundColor Yellow
        Start-Process notepad.exe -ArgumentList $EnvFile -Wait
        $envText = Get-Content -Raw $EnvFile
    }
    if (($envText -notmatch '(?m)^LLM_API_KEY=.+$') -or ($envText -notmatch '(?m)^ZEP_API_KEY=.+$')) {
        throw 'As chaves LLM_API_KEY e ZEP_API_KEY não foram preenchidas. Abra novamente o atalho depois de configurar o arquivo .env.'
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
        Write-Host 'Instalando dependências. A primeira instalação pode levar alguns minutos.'
        npm run setup:all
        if ($LASTEXITCODE -ne 0) { throw 'A instalação das dependências falhou.' }
    }

    Write-Host 'Iniciando o Ilustre. O navegador abrirá quando o serviço estiver pronto.' -ForegroundColor Green
    $npm = Join-Path $NodeDir 'npm.cmd'
    $server = Start-Process -FilePath $npm -ArgumentList 'run','dev' -WorkingDirectory $ProjectDir -PassThru -WindowStyle Normal
    $deadline = (Get-Date).AddMinutes(5)
    $opened = $false

    while ((Get-Date) -lt $deadline -and -not $server.HasExited) {
        Start-Sleep -Seconds 2
        try {
            $response = Invoke-WebRequest 'http://localhost:3000' -UseBasicParsing -TimeoutSec 3
            if ($response.StatusCode -ge 200 -and $response.StatusCode -lt 500) {
                Start-Process 'http://localhost:3000'
                $opened = $true
                break
            }
        } catch {}
    }

    if (-not $opened) {
        if ($server.HasExited) { throw 'O servidor encerrou antes de iniciar. Confira a janela do servidor para ver o erro.' }
        throw 'O Ilustre não respondeu em http://localhost:3000 depois de 5 minutos.'
    }

    Write-Host 'Ilustre aberto em http://localhost:3000. Deixe a janela do servidor aberta enquanto usa o sistema.' -ForegroundColor Green
    Wait-Process -Id $server.Id
}
catch {
    Write-Host ''
    Write-Host 'Não foi possível iniciar o Ilustre:' -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ''
    Read-Host 'Pressione Enter para fechar esta janela'
    exit 1
}
