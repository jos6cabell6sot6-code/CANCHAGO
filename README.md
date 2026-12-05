# CanchaGO 2.6 · Proyecto final

Guía de instalación local en Windows para demostrar reservas de canchas, adelantos, cobro de saldos y cierre de caja.

## 1. Contenido de la entrega

| Elemento | Contenido |
| --- | --- |
| `CanchaGo/` | Código del sistema, `pom.xml`, Maven Wrapper y script de arranque. |
| `database/CanchaGO.sql` | Único SQL: crea el esquema **canchago**, sus tablas y los datos ficticios de demostración. |
| `README.md` y `README.txt` | Guía completa y guía rápida para abrir sin visor Markdown. |

## 2. Antes de empezar

- Instala **JDK 17**, **MySQL Server 8** y **MySQL Workbench**. Workbench es el cliente; el servicio de MySQL debe estar iniciado y accesible en `localhost:3306`.
- Necesitas Internet en el primer arranque para que Maven Wrapper descargue Maven y las dependencias. No es necesario instalar Maven por separado ni ejecutar un servidor Angular.
- Ten a mano el usuario y la contraseña de **MySQL**. Para importar el SQL, usa una cuenta con permisos para crear bases, tablas y procedimientos. La contraseña de MySQL no es la de las cuentas de la aplicación.
- Si esta PC ya tiene una base llamada **canchago** de otra versión, no ejecutes el SQL sobre ella sin revisar el apartado 7.

## 3. Preparar la base de datos

1. Extrae todo el ZIP en una carpeta local. No abras el proyecto directamente dentro del ZIP.
2. Abre **MySQL Workbench** y conéctate a tu servidor local.
3. Abre `database/CanchaGO.sql` con **File → Open SQL Script**.
4. Deja `SET @cg_modo = 'demo';` al inicio. Quita cualquier selección de texto y ejecuta **todo el script**. Revisa **Action Output** para confirmar que no aparezcan errores.
5. Actualiza **Schemas** y confirma que existe el esquema **canchago**. En una instalación nueva, la consulta de roles incluida al final debe mostrar **1 administrador, 4 cajeros y 15 clientes**. Si quieres comprobarlo por separado, ejecuta esta consulta:

   ```sql
   SELECT rol, COUNT(*) AS cuentas
   FROM canchago.usuarios
   GROUP BY rol;
   ```

   No importes otros SQL ni cambies a `canchago_final`. La carga de datos ficticios se omite si el esquema ya contiene registros en los módulos revisados por el script.

## 4. Iniciar el sistema

1. En el Explorador, entra en la carpeta **CanchaGo**, donde están `pom.xml` e `Iniciar.ps1`. Abre una terminal PowerShell en esa carpeta.
2. Confirma que la terminal ve el JDK y los archivos:

   ```powershell
   java -version
   Get-Item .\pom.xml, .\mvnw.cmd, .\Iniciar.ps1
   ```

3. Inicia en modo de presentación. El permiso de ejecución se aplica solo a ese proceso de PowerShell:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\Iniciar.ps1 -Simulacion
   ```

4. Escribe tu usuario MySQL (o presiona **Enter** para usar `root`) e ingresa su contraseña. La contraseña puede no mostrarse en la terminal.
5. Cuando aparezca **Started CanchaGoApplication**, entra a [http://localhost:8081/](http://localhost:8081/). Mantén la terminal abierta mientras usas el sistema. Para detenerlo, presiona **Ctrl+C**.

## 5. Cuentas de demostración

La contraseña de las cuentas ficticias es **`CanchaGO-Demo2026`**.

| Rol | Correo |
| --- | --- |
| Administrador | `admin@canchago.local` |
| Cajero de Fútbol 7 · Norte | `cajero01@canchago.local` |
| Cajera de Vóley · Central | `cajero03@canchago.local` |
| Cliente | `cliente01@canchago.local` |

**Prueba antes de exponer:** entra como cliente, selecciona un turno libre para mañana y simula un adelanto del 50 %. Confirma que aparece el ticket interno. Luego inicia sesión como cajero de la cancha correspondiente, registra el saldo y verifica que el cliente pueda abrir solo la boleta o factura elegida. Como administrador puedes comparar la agenda y consultar la actividad de los cajeros.

Los pagos y los comprobantes de la demostración son **simulados**. No se conecta a una pasarela real ni se emiten comprobantes tributarios.

## 6. Si algo no arranca

| Mensaje o síntoma | Qué revisar |
| --- | --- |
| `java` no se reconoce | Instala el JDK 17, verifica `JAVA_HOME` y `PATH`, y vuelve a abrir PowerShell. |
| No encuentra `pom.xml`, `mvnw.cmd` o `Iniciar.ps1` | Cambia a la carpeta interna `CanchaGo`. No ejecutes el comando desde la carpeta exterior ni desde el ZIP. |
| Maven no descarga dependencias | Revisa Internet y el error de la terminal; vuelve a ejecutar el mismo comando una vez que haya conexión. |
| `Access denied` | Comprueba el usuario y contraseña en Workbench. Si falla la importación, revisa los permisos de la cuenta para crear el esquema, tablas y procedimientos. |
| `Unknown database 'canchago'` | Ejecuta el SQL completo en la misma conexión local que utilizará la aplicación. |
| `Communications link failure` | Confirma que el servicio de MySQL esté iniciado y escuche en el puerto 3306. |
| El puerto 8081 ya está en uso | Detén la otra instancia de CanchaGO o la aplicación que ocupe ese puerto. Luego vuelve a iniciar. |
| No entran las cuentas de demostración | Confirma los conteos en `canchago.usuarios` y revisa si el script omitió la carga por encontrar datos existentes. No borres datos para forzarla. |

## 7. Si ya tienes datos

- Si tu instalación usaba el esquema **canchago_final**, permanecerá separado: esta entrega apunta a **canchago** y no importa automáticamente datos de otros esquemas.
- Si **canchago** ya contiene datos de una versión anterior, haz un respaldo. Si no sabes si el esquema es compatible con 2.6, usa una instancia de prueba limpia para la presentación.
- Solo para una base compatible procedente de CanchaGO **2.4** con el índice único antiguo de pagos: detén la aplicación, respalda los datos y cambia el modo del mismo SQL a `'actualiza24'`. Esa opción retira el índice antiguo y omite la carga de ejemplo; no migra versiones originales incompatibles.
- Si necesitas una instalación sin cuentas ficticias en una base nueva, cambia el modo a `'vacia'` antes de ejecutar el SQL y arranca con `-CrearAdministrador` en lugar de `-Simulacion`. El script solicitará una contraseña inicial propia.
