# Base de datos de Monitor

- **Motor:** SQL Server (LocalDB en desarrollo)
- **Nombre:** `MonitorVentasDb`
- **Tablas:** 14, normalizadas a 3FN (ver el diagrama ER en el `README.md` principal)
- **Script:** `MonitorVentasDb.sql` (crea todas las tablas, índices, restricciones y datos iniciales)

## Dos formas de tener la base de datos

### Opción A: automática (la más simple)
Abrir `MonitorVentas.slnx` en Visual Studio y presionar **F5**.
Al iniciar, el sistema aplica las migraciones y crea la base `MonitorVentasDb` solo.

### Opción B: con el script SQL
1. Abrir SQL Server Management Studio (o Azure Data Studio) y conectarse al servidor.
2. Crear la base de datos vacía:
   ```sql
   CREATE DATABASE MonitorVentasDb;
   ```
3. Seleccionarla y ejecutar el archivo `MonitorVentasDb.sql`.
4. Si el servidor no es LocalDB, ajustar `DefaultConnection` en `appsettings.json`.

El script es idempotente: se puede ejecutar más de una vez sin duplicar nada.

## Datos iniciales
Se cargan solos 3 métodos de pago (Efectivo, Tarjeta, Transferencia) y las categorías básicas.
Para ver reportes y la IA con historial: **Asistente IA → Datos de demostración**.
Para dejar el sistema vacío: **Inicio → Restablecer sistema...**
