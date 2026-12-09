IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE TABLE [Clientes] (
        [ClienteId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(100) NOT NULL,
        [Telefono] nvarchar(20) NOT NULL,
        [Direccion] nvarchar(200) NULL,
        CONSTRAINT [PK_Clientes] PRIMARY KEY ([ClienteId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE TABLE [Productos] (
        [ProductoId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(100) NOT NULL,
        [Precio] decimal(18,2) NOT NULL,
        [Stock] int NOT NULL,
        CONSTRAINT [PK_Productos] PRIMARY KEY ([ProductoId]),
        CONSTRAINT [CK_Productos_Precio] CHECK ([Precio] > 0),
        CONSTRAINT [CK_Productos_Stock] CHECK ([Stock] >= 0)
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE TABLE [Ventas] (
        [VentaId] int NOT NULL IDENTITY,
        [ClienteId] int NOT NULL,
        [Fecha] datetime2 NOT NULL,
        CONSTRAINT [PK_Ventas] PRIMARY KEY ([VentaId]),
        CONSTRAINT [FK_Ventas_Clientes_ClienteId] FOREIGN KEY ([ClienteId]) REFERENCES [Clientes] ([ClienteId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE TABLE [DetallesVenta] (
        [DetalleVentaId] int NOT NULL IDENTITY,
        [VentaId] int NOT NULL,
        [ProductoId] int NOT NULL,
        [Cantidad] int NOT NULL,
        [PrecioUnitario] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_DetallesVenta] PRIMARY KEY ([DetalleVentaId]),
        CONSTRAINT [CK_DetallesVenta_Cantidad] CHECK ([Cantidad] > 0),
        CONSTRAINT [FK_DetallesVenta_Productos_ProductoId] FOREIGN KEY ([ProductoId]) REFERENCES [Productos] ([ProductoId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_DetallesVenta_Ventas_VentaId] FOREIGN KEY ([VentaId]) REFERENCES [Ventas] ([VentaId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE INDEX [IX_DetallesVenta_ProductoId] ON [DetallesVenta] ([ProductoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE INDEX [IX_DetallesVenta_VentaId] ON [DetallesVenta] ([VentaId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    CREATE INDEX [IX_Ventas_ClienteId] ON [Ventas] ([ClienteId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125182211_Inicial'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261125182211_Inicial', N'10.0.15');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE TABLE [Categorias] (
        [CategoriaId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(50) NOT NULL,
        [Descripcion] nvarchar(200) NULL,
        CONSTRAINT [PK_Categorias] PRIMARY KEY ([CategoriaId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE TABLE [Empleados] (
        [EmpleadoId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(100) NOT NULL,
        [Dui] char(10) NOT NULL,
        [Cargo] nvarchar(30) NOT NULL,
        [Telefono] nvarchar(20) NULL,
        [FechaIngreso] date NOT NULL,
        [Activo] bit NOT NULL,
        CONSTRAINT [PK_Empleados] PRIMARY KEY ([EmpleadoId]),
        CONSTRAINT [CK_Empleados_Dui] CHECK ([Dui] LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]-[0-9]')
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE TABLE [MetodosPago] (
        [MetodoPagoId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(40) NOT NULL,
        [Descripcion] nvarchar(200) NULL,
        [Activo] bit NOT NULL,
        CONSTRAINT [PK_MetodosPago] PRIMARY KEY ([MetodoPagoId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE TABLE [Proveedores] (
        [ProveedorId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(100) NOT NULL,
        [Contacto] nvarchar(100) NULL,
        [Telefono] nvarchar(20) NOT NULL,
        [Correo] nvarchar(100) NULL,
        [Direccion] nvarchar(200) NULL,
        CONSTRAINT [PK_Proveedores] PRIMARY KEY ([ProveedorId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'CategoriaId', N'Descripcion', N'Nombre') AND [object_id] = OBJECT_ID(N'[Categorias]'))
        SET IDENTITY_INSERT [Categorias] ON;
    EXEC(N'INSERT INTO [Categorias] ([CategoriaId], [Descripcion], [Nombre])
    VALUES (1, N''Arroz, frijol, aceite, azúcar y granos básicos.'', N''Abarrotes''),
    (2, N''Agua, gaseosas, jugos y café.'', N''Bebidas''),
    (3, N''Leche, queso, crema y yogur.'', N''Lácteos''),
    (4, N''Detergentes, jabón y artículos del hogar.'', N''Limpieza'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'CategoriaId', N'Descripcion', N'Nombre') AND [object_id] = OBJECT_ID(N'[Categorias]'))
        SET IDENTITY_INSERT [Categorias] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'MetodoPagoId', N'Activo', N'Descripcion', N'Nombre') AND [object_id] = OBJECT_ID(N'[MetodosPago]'))
        SET IDENTITY_INSERT [MetodosPago] ON;
    EXEC(N'INSERT INTO [MetodosPago] ([MetodoPagoId], [Activo], [Descripcion], [Nombre])
    VALUES (1, CAST(1 AS bit), N''Pago en caja con billetes y monedas.'', N''Efectivo''),
    (2, CAST(1 AS bit), N''Tarjeta de crédito o débito.'', N''Tarjeta''),
    (3, CAST(1 AS bit), N''Transferencia bancaria o pago móvil.'', N''Transferencia'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'MetodoPagoId', N'Activo', N'Descripcion', N'Nombre') AND [object_id] = OBJECT_ID(N'[MetodosPago]'))
        SET IDENTITY_INSERT [MetodosPago] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Clientes_Telefono] ON [Clientes] ([Telefono]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Categorias_Nombre] ON [Categorias] ([Nombre]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Empleados_Dui] ON [Empleados] ([Dui]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE UNIQUE INDEX [IX_MetodosPago_Nombre] ON [MetodosPago] ([Nombre]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Proveedores_Nombre] ON [Proveedores] ([Nombre]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125193217_Beta1Catalogos'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261125193217_Beta1Catalogos', N'10.0.15');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    DECLARE @var nvarchar(max);
    SELECT @var = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Ventas]') AND [c].[name] = N'ClienteId');
    IF @var IS NOT NULL EXEC(N'ALTER TABLE [Ventas] DROP CONSTRAINT ' + @var + ';');
    ALTER TABLE [Ventas] ALTER COLUMN [ClienteId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Ventas] ADD [Anulada] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Ventas] ADD [EmpleadoId] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Ventas] ADD [MetodoPagoId] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Productos] ADD [CategoriaId] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Productos] ADD [Codigo] char(13) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Productos] ADD [ProveedorId] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    CREATE INDEX [IX_Ventas_EmpleadoId] ON [Ventas] ([EmpleadoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    CREATE INDEX [IX_Ventas_Fecha] ON [Ventas] ([Fecha]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    CREATE INDEX [IX_Ventas_MetodoPagoId] ON [Ventas] ([MetodoPagoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    CREATE INDEX [IX_Productos_CategoriaId] ON [Productos] ([CategoriaId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Productos_Codigo] ON [Productos] ([Codigo]) WHERE [Codigo] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    CREATE INDEX [IX_Productos_ProveedorId] ON [Productos] ([ProveedorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    EXEC(N'ALTER TABLE [Productos] ADD CONSTRAINT [CK_Productos_Codigo] CHECK ([Codigo] IS NULL OR ([Codigo] NOT LIKE ''%[^0-9]%'' AND LEN([Codigo]) = 13))');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    EXEC(N'ALTER TABLE [DetallesVenta] ADD CONSTRAINT [CK_DetallesVenta_Precio] CHECK ([PrecioUnitario] > 0)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Productos] ADD CONSTRAINT [FK_Productos_Categorias_CategoriaId] FOREIGN KEY ([CategoriaId]) REFERENCES [Categorias] ([CategoriaId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Productos] ADD CONSTRAINT [FK_Productos_Proveedores_ProveedorId] FOREIGN KEY ([ProveedorId]) REFERENCES [Proveedores] ([ProveedorId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Ventas] ADD CONSTRAINT [FK_Ventas_Empleados_EmpleadoId] FOREIGN KEY ([EmpleadoId]) REFERENCES [Empleados] ([EmpleadoId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    ALTER TABLE [Ventas] ADD CONSTRAINT [FK_Ventas_MetodosPago_MetodoPagoId] FOREIGN KEY ([MetodoPagoId]) REFERENCES [MetodosPago] ([MetodoPagoId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125210412_Beta2ProductosVentas'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261125210412_Beta2ProductosVentas', N'10.0.15');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    ALTER TABLE [DetallesVenta] ADD [DescuentoPorcentaje] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    CREATE TABLE [AjustesInventario] (
        [AjusteInventarioId] int NOT NULL IDENTITY,
        [Fecha] datetime2 NOT NULL,
        [ProductoId] int NOT NULL,
        [EmpleadoId] int NOT NULL,
        [Tipo] nvarchar(10) NOT NULL,
        [Motivo] nvarchar(40) NOT NULL,
        [Cantidad] int NOT NULL,
        [Observacion] nvarchar(200) NULL,
        CONSTRAINT [PK_AjustesInventario] PRIMARY KEY ([AjusteInventarioId]),
        CONSTRAINT [CK_AjustesInventario_Cantidad] CHECK ([Cantidad] > 0),
        CONSTRAINT [CK_AjustesInventario_Tipo] CHECK ([Tipo] IN ('Entrada', 'Salida')),
        CONSTRAINT [FK_AjustesInventario_Empleados_EmpleadoId] FOREIGN KEY ([EmpleadoId]) REFERENCES [Empleados] ([EmpleadoId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_AjustesInventario_Productos_ProductoId] FOREIGN KEY ([ProductoId]) REFERENCES [Productos] ([ProductoId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    CREATE TABLE [Promociones] (
        [PromocionId] int NOT NULL IDENTITY,
        [Nombre] nvarchar(60) NOT NULL,
        [ProductoId] int NULL,
        [CategoriaId] int NULL,
        [Porcentaje] int NOT NULL,
        [FechaInicio] date NOT NULL,
        [FechaFin] date NOT NULL,
        [Activa] bit NOT NULL,
        CONSTRAINT [PK_Promociones] PRIMARY KEY ([PromocionId]),
        CONSTRAINT [CK_Promociones_Destino] CHECK (([ProductoId] IS NOT NULL AND [CategoriaId] IS NULL) OR ([ProductoId] IS NULL AND [CategoriaId] IS NOT NULL)),
        CONSTRAINT [CK_Promociones_Fechas] CHECK ([FechaFin] >= [FechaInicio]),
        CONSTRAINT [CK_Promociones_Porcentaje] CHECK ([Porcentaje] BETWEEN 1 AND 90),
        CONSTRAINT [FK_Promociones_Categorias_CategoriaId] FOREIGN KEY ([CategoriaId]) REFERENCES [Categorias] ([CategoriaId]) ON DELETE CASCADE,
        CONSTRAINT [FK_Promociones_Productos_ProductoId] FOREIGN KEY ([ProductoId]) REFERENCES [Productos] ([ProductoId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    EXEC(N'ALTER TABLE [DetallesVenta] ADD CONSTRAINT [CK_DetallesVenta_Descuento] CHECK ([DescuentoPorcentaje] BETWEEN 0 AND 90)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    CREATE INDEX [IX_AjustesInventario_EmpleadoId] ON [AjustesInventario] ([EmpleadoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    CREATE INDEX [IX_AjustesInventario_ProductoId] ON [AjustesInventario] ([ProductoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    CREATE INDEX [IX_Promociones_CategoriaId] ON [Promociones] ([CategoriaId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    CREATE INDEX [IX_Promociones_ProductoId] ON [Promociones] ([ProductoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125214220_Beta3AjustesPromociones'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261125214220_Beta3AjustesPromociones', N'10.0.15');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE TABLE [Compras] (
        [CompraId] int NOT NULL IDENTITY,
        [Fecha] datetime2 NOT NULL,
        [ProveedorId] int NOT NULL,
        [EmpleadoId] int NOT NULL,
        [NumeroFactura] nvarchar(30) NOT NULL,
        [Observacion] nvarchar(200) NULL,
        [Anulada] bit NOT NULL,
        CONSTRAINT [PK_Compras] PRIMARY KEY ([CompraId]),
        CONSTRAINT [FK_Compras_Empleados_EmpleadoId] FOREIGN KEY ([EmpleadoId]) REFERENCES [Empleados] ([EmpleadoId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Compras_Proveedores_ProveedorId] FOREIGN KEY ([ProveedorId]) REFERENCES [Proveedores] ([ProveedorId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE TABLE [Devoluciones] (
        [DevolucionId] int NOT NULL IDENTITY,
        [Fecha] datetime2 NOT NULL,
        [VentaId] int NOT NULL,
        [EmpleadoId] int NOT NULL,
        [Motivo] nvarchar(40) NOT NULL,
        [Observacion] nvarchar(200) NULL,
        [Reintegrado] bit NOT NULL,
        CONSTRAINT [PK_Devoluciones] PRIMARY KEY ([DevolucionId]),
        CONSTRAINT [FK_Devoluciones_Empleados_EmpleadoId] FOREIGN KEY ([EmpleadoId]) REFERENCES [Empleados] ([EmpleadoId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Devoluciones_Ventas_VentaId] FOREIGN KEY ([VentaId]) REFERENCES [Ventas] ([VentaId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE TABLE [DetallesCompra] (
        [DetalleCompraId] int NOT NULL IDENTITY,
        [CompraId] int NOT NULL,
        [ProductoId] int NOT NULL,
        [Cantidad] int NOT NULL,
        [CostoUnitario] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_DetallesCompra] PRIMARY KEY ([DetalleCompraId]),
        CONSTRAINT [CK_DetallesCompra_Cantidad] CHECK ([Cantidad] > 0),
        CONSTRAINT [CK_DetallesCompra_Costo] CHECK ([CostoUnitario] > 0),
        CONSTRAINT [FK_DetallesCompra_Compras_CompraId] FOREIGN KEY ([CompraId]) REFERENCES [Compras] ([CompraId]) ON DELETE CASCADE,
        CONSTRAINT [FK_DetallesCompra_Productos_ProductoId] FOREIGN KEY ([ProductoId]) REFERENCES [Productos] ([ProductoId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE TABLE [DetallesDevolucion] (
        [DetalleDevolucionId] int NOT NULL IDENTITY,
        [DevolucionId] int NOT NULL,
        [DetalleVentaId] int NOT NULL,
        [Cantidad] int NOT NULL,
        CONSTRAINT [PK_DetallesDevolucion] PRIMARY KEY ([DetalleDevolucionId]),
        CONSTRAINT [CK_DetallesDevolucion_Cantidad] CHECK ([Cantidad] > 0),
        CONSTRAINT [FK_DetallesDevolucion_DetallesVenta_DetalleVentaId] FOREIGN KEY ([DetalleVentaId]) REFERENCES [DetallesVenta] ([DetalleVentaId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_DetallesDevolucion_Devoluciones_DevolucionId] FOREIGN KEY ([DevolucionId]) REFERENCES [Devoluciones] ([DevolucionId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_Compras_EmpleadoId] ON [Compras] ([EmpleadoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_Compras_Fecha] ON [Compras] ([Fecha]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Compras_ProveedorId_NumeroFactura] ON [Compras] ([ProveedorId], [NumeroFactura]) WHERE [Anulada] = 0');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_DetallesCompra_CompraId] ON [DetallesCompra] ([CompraId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_DetallesCompra_ProductoId] ON [DetallesCompra] ([ProductoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_DetallesDevolucion_DetalleVentaId] ON [DetallesDevolucion] ([DetalleVentaId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_DetallesDevolucion_DevolucionId] ON [DetallesDevolucion] ([DevolucionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_Devoluciones_EmpleadoId] ON [Devoluciones] ([EmpleadoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_Devoluciones_Fecha] ON [Devoluciones] ([Fecha]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    CREATE INDEX [IX_Devoluciones_VentaId] ON [Devoluciones] ([VentaId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261125224316_Beta4ComprasDevoluciones'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261125224316_Beta4ComprasDevoluciones', N'10.0.15');
END;

COMMIT;
GO

