/* =====================================================================
   Abarrotes Express - Script 1: estructura de la base de datos
   Ejecutar en SQL Server Management Studio (SSMS) con una conexion que
   tenga permisos de administrador (por ejemplo Autenticacion de Windows).
   ===================================================================== */

IF DB_ID(N'AbarrotesExpress') IS NULL
    CREATE DATABASE AbarrotesExpress;
GO

USE AbarrotesExpress;
GO

/* ---------- Tablas ---------- */

IF OBJECT_ID(N'dbo.Categorias', N'U') IS NULL
CREATE TABLE dbo.Categorias (
    Id      INT IDENTITY(1,1) PRIMARY KEY,
    Nombre  NVARCHAR(60) NOT NULL UNIQUE
);
GO

IF OBJECT_ID(N'dbo.Usuarios', N'U') IS NULL
CREATE TABLE dbo.Usuarios (
    Id            INT IDENTITY(1,1) PRIMARY KEY,
    Nombre        NVARCHAR(60)  NOT NULL,
    Apellido      NVARCHAR(60)  NOT NULL,
    Correo        NVARCHAR(120) NOT NULL UNIQUE,
    PasswordHash  NVARCHAR(100) NOT NULL,          -- hash bcrypt, nunca la contrasena
    FechaRegistro DATETIME2     NOT NULL DEFAULT SYSDATETIME()
);
GO

IF OBJECT_ID(N'dbo.Productos', N'U') IS NULL
CREATE TABLE dbo.Productos (
    Id           INT IDENTITY(1,1) PRIMARY KEY,
    CategoriaId  INT           NOT NULL REFERENCES dbo.Categorias(Id),
    Nombre       NVARCHAR(100) NOT NULL UNIQUE,
    Descripcion  NVARCHAR(500) NOT NULL,
    Marca        NVARCHAR(60)  NOT NULL,
    Precio       DECIMAL(10,2) NOT NULL CHECK (Precio >= 0),      -- pesos mexicanos
    Descuento    DECIMAL(5,2)  NOT NULL DEFAULT 0 CHECK (Descuento BETWEEN 0 AND 100),
    Existencias  INT           NOT NULL DEFAULT 0 CHECK (Existencias >= 0),
    Calificacion DECIMAL(3,2)  NOT NULL DEFAULT 0,
    ImagenUrl    NVARCHAR(300) NULL,
    Activo       BIT           NOT NULL DEFAULT 1
);
GO

IF OBJECT_ID(N'dbo.ProductoEspecificaciones', N'U') IS NULL
CREATE TABLE dbo.ProductoEspecificaciones (
    Id          INT IDENTITY(1,1) PRIMARY KEY,
    ProductoId  INT           NOT NULL REFERENCES dbo.Productos(Id) ON DELETE CASCADE,
    Nombre      NVARCHAR(60)  NOT NULL,
    Valor       NVARCHAR(200) NOT NULL,
    Orden       INT           NOT NULL DEFAULT 0
);
GO

IF OBJECT_ID(N'dbo.Pedidos', N'U') IS NULL
CREATE TABLE dbo.Pedidos (
    Id         INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId  INT           NOT NULL REFERENCES dbo.Usuarios(Id),
    Folio      NVARCHAR(30)  NOT NULL UNIQUE,
    Total      DECIMAL(12,2) NOT NULL,
    Fecha      DATETIME2     NOT NULL DEFAULT SYSDATETIME(),
    Estado     NVARCHAR(20)  NOT NULL DEFAULT N'Registrado'
);
GO

IF OBJECT_ID(N'dbo.PedidoDetalle', N'U') IS NULL
CREATE TABLE dbo.PedidoDetalle (
    Id              INT IDENTITY(1,1) PRIMARY KEY,
    PedidoId        INT           NOT NULL REFERENCES dbo.Pedidos(Id) ON DELETE CASCADE,
    ProductoId      INT           NOT NULL REFERENCES dbo.Productos(Id),
    Cantidad        INT           NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario  DECIMAL(10,2) NOT NULL,
    Subtotal        DECIMAL(12,2) NOT NULL
);
GO

/* ---------- Inicio de sesion que usa el backend (autenticacion SQL) ---------- */
USE master;
GO
IF NOT EXISTS (SELECT 1 FROM sys.sql_logins WHERE name = N'abarrotes_app')
    CREATE LOGIN abarrotes_app WITH PASSWORD = N'Abarrotes#2026', CHECK_POLICY = OFF;
GO

USE AbarrotesExpress;
GO
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'abarrotes_app')
    CREATE USER abarrotes_app FOR LOGIN abarrotes_app;
GO
ALTER ROLE db_datareader ADD MEMBER abarrotes_app;
ALTER ROLE db_datawriter ADD MEMBER abarrotes_app;
GO

PRINT N'Estructura creada correctamente.';
GO
