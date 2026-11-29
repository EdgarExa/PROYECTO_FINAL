/* Borra el catalogo anterior para poder cargar el nuevo. Ejecutar ANTES de 02_datos_iniciales.sql */
USE AbarrotesExpress;
GO
DELETE FROM dbo.PedidoDetalle;
DELETE FROM dbo.Pedidos;
DELETE FROM dbo.ProductoEspecificaciones;
DELETE FROM dbo.Productos;
DELETE FROM dbo.Categorias;
DBCC CHECKIDENT ('dbo.Categorias', RESEED, 0);
DBCC CHECKIDENT ('dbo.Productos', RESEED, 0);
GO
PRINT N'Catalogo anterior eliminado.';
GO
