[CmdletBinding()]
param([switch]$CrearAdministrador, [switch]$Simulacion)

$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $PSScriptRoot
try {
    $usuario = Read-Host 'Usuario de MySQL (Enter para root)'
    if ([string]::IsNullOrWhiteSpace($usuario)) { $usuario = 'root' }
    $clave = Read-Host 'Contrasena de MySQL (no la de CanchaGO)' -AsSecureString
    $env:SPRING_DATASOURCE_USERNAME = $usuario
    $env:SPRING_DATASOURCE_PASSWORD = [System.Net.NetworkCredential]::new('', $clave).Password
    if ($CrearAdministrador) {
        $inicial = Read-Host 'Nueva clave del administrador CanchaGO (minimo 12 caracteres)' -AsSecureString
        if ($inicial.Length -lt 12) { throw 'La clave inicial debe tener al menos 12 caracteres' }
        $env:CANCHAGO_ADMIN_PASSWORD = [System.Net.NetworkCredential]::new('', $inicial).Password
    }
    if ($Simulacion) { $env:CANCHAGO_DEMO = 'true' }
    $env:SPRING_PROFILES_ACTIVE = 'local'
    & .\mvnw.cmd spring-boot:run
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} finally {
    Remove-Item Env:SPRING_DATASOURCE_PASSWORD,Env:CANCHAGO_ADMIN_PASSWORD,Env:CANCHAGO_DEMO,Env:SPRING_PROFILES_ACTIVE -ErrorAction SilentlyContinue
    Pop-Location
}
