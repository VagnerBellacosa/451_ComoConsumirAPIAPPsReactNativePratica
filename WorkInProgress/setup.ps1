$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$target = Join-Path (Split-Path $PSScriptRoot -Parent) 'legends-mobile'
if (Test-Path $target) { throw 'A pasta legends-mobile já existe. Renomeie-a antes de continuar.' }
npx.cmd create-expo-app@latest $target --template blank
if ($LASTEXITCODE -ne 0) { throw 'Falha ao criar Expo' }
Set-Location $target
npx.cmd expo install @react-navigation/native @react-navigation/native-stack @react-navigation/bottom-tabs react-native-screens react-native-safe-area-context @react-native-async-storage/async-storage
if ($LASTEXITCODE -ne 0) { throw 'Falha nas dependências' }
Copy-Item "$PSScriptRoot/App.js" . -Force
Copy-Item "$PSScriptRoot/README.md" . -Force
foreach ($folder in @('src','tests','docs','.github')) { Copy-Item "$PSScriptRoot/$folder" . -Recurse -Force }
node --test tests/domain.test.cjs
if ($LASTEXITCODE -ne 0) { throw 'Falha nos testes' }
Write-Host 'Execute npx expo start na pasta legends-mobile'
