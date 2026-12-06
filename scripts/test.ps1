$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'build.ps1')
$projectRoot = Split-Path $PSScriptRoot -Parent
Push-Location $projectRoot
try {
    $compiler = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\javac.exe' } else { 'javac' }
    $runtime = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\java.exe' } else { 'java' }
    New-Item -ItemType Directory -Path 'build/test-classes' -Force | Out-Null
    $sources = @(Get-ChildItem -LiteralPath 'tests' -Recurse -Filter '*.java' | ForEach-Object FullName)
    & $compiler --release 17 -encoding UTF-8 -cp 'build/classes' -d 'build/test-classes' @sources
    if ($LASTEXITCODE -ne 0) { throw 'Test compilation failed.' }
    & $runtime -cp 'build/classes;build/test-classes' com.transport.security.PasswordHasherTest
    if ($LASTEXITCODE -ne 0) { throw 'Tests failed.' }
} finally { Pop-Location }
