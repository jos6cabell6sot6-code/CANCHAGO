CANCHAGO 2.6 — GUÍA RÁPIDA DE INSTALACIÓN EN WINDOWS

1. Extrae el ZIP completo. Necesitas JDK 17, MySQL Server 8 iniciado,
   MySQL Workbench e Internet para el primer arranque de Maven.

2. Conéctate en Workbench a localhost:3306. Abre database/CanchaGO.sql
   y ejecuta el archivo entero con el modo 'demo' tal como viene.
   Confirma que aparece el esquema canchago. Si ya tienes una base
   canchago de otra versión, respáldala y revisa el README.md primero.

3. Abre PowerShell dentro de la carpeta CanchaGo (la que tiene pom.xml).
   Ejecuta:
   powershell -NoProfile -ExecutionPolicy Bypass -File .\Iniciar.ps1 -Simulacion

4. Ingresa tu usuario y contraseña de MySQL. Espera a ver
   "Started CanchaGoApplication" y abre http://localhost:8081/.
   Mantén abierta la terminal; para detener el sistema usa Ctrl+C.

5. Cuentas de presentación:
   Administrador: admin@canchago.local
   Cajero:        cajero01@canchago.local
   Cliente:       cliente01@canchago.local
   Contraseña de estas cuentas: CanchaGO-Demo2026

El pago web y los comprobantes son simulados. Para una prueba completa,
solución de errores o actualización de una instalación, abre README.md.
