/* Catalogo inicial de la tienda de abarrotes. Ejecutar despues de 01_crear_base_de_datos.sql */
USE AbarrotesExpress;
GO
SET NOCOUNT ON;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Categorias)
BEGIN
INSERT INTO dbo.Categorias (Nombre) VALUES (N'Salchichonería'), (N'Lácteos y cremas'), (N'Limpieza'), (N'Plásticos y desechables'), (N'Latas y conservas'), (N'Gelatinas y postres'), (N'Dulces y botanas'), (N'Pastas y sopas'), (N'Condimentos y salsas'), (N'Especias'), (N'Refrescos'), (N'Bebidas y jugos'), (N'Abarrotes básicos');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Productos)
BEGIN
DECLARE @p1 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Jamón de pavo 250 g',N'Jamón de pavo rebanado, bajo en grasa.',N'Zwan',62,0,34,4.23,N'/imagenes/jamon-de-pavo-250-g.png');
SET @p1=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p1,N'Marca',N'Zwan',1),
(@p1,N'Contenido',N'250 g',2),
(@p1,N'País de origen',N'México',3),
(@p1,N'Tipo',N'Pavo cocido',4),
(@p1,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p1,N'Caducidad aproximada',N'21 días',6);
DECLARE @p2 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Jamón de cerdo 250 g',N'Jamón cocido de cerdo rebanado.',N'Fud',58,0,24,4.7,N'/imagenes/jamon-de-cerdo-250-g.png');
SET @p2=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p2,N'Marca',N'Fud',1),
(@p2,N'Contenido',N'250 g',2),
(@p2,N'País de origen',N'México',3),
(@p2,N'Tipo',N'Cerdo cocido',4),
(@p2,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p2,N'Caducidad aproximada',N'21 días',6);
DECLARE @p3 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Salchicha tipo viena 500 g',N'Salchichas tipo viena de pavo y cerdo.',N'San Rafael',49,0,61,4.44,N'/imagenes/salchicha-tipo-viena-500-g.png');
SET @p3=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p3,N'Marca',N'San Rafael',1),
(@p3,N'Contenido',N'500 g',2),
(@p3,N'País de origen',N'México',3),
(@p3,N'Piezas',N'Aprox. 20',4),
(@p3,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p3,N'Caducidad aproximada',N'30 días',6);
DECLARE @p4 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Salchicha de pavo 1 kg',N'Salchicha de pavo para asar o hervir.',N'Kir',89,10,42,3.84,N'/imagenes/salchicha-de-pavo-1-kg.png');
SET @p4=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p4,N'Marca',N'Kir',1),
(@p4,N'Contenido',N'1 kg',2),
(@p4,N'País de origen',N'México',3),
(@p4,N'Piezas',N'Aprox. 40',4),
(@p4,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p4,N'Caducidad aproximada',N'30 días',6);
DECLARE @p5 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Chorizo de cerdo 400 g',N'Chorizo curado de cerdo.',N'Zwan',68,5,68,3.88,N'/imagenes/chorizo-de-cerdo-400-g.png');
SET @p5=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p5,N'Marca',N'Zwan',1),
(@p5,N'Contenido',N'400 g',2),
(@p5,N'País de origen',N'México',3),
(@p5,N'Sabor',N'Picante suave',4),
(@p5,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p5,N'Caducidad aproximada',N'25 días',6);
DECLARE @p6 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Mortadela 250 g',N'Mortadela rebanada con trozos de pimiento.',N'Fud',38,0,85,4.27,N'/imagenes/mortadela-250-g.png');
SET @p6=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p6,N'Marca',N'Fud',1),
(@p6,N'Contenido',N'250 g',2),
(@p6,N'País de origen',N'México',3),
(@p6,N'Tipo',N'Embutido cocido',4),
(@p6,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p6,N'Caducidad aproximada',N'21 días',6);
DECLARE @p7 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Tocino ahumado 250 g',N'Tocino ahumado rebanado.',N'San Rafael',74,10,30,4.84,N'/imagenes/tocino-ahumado-250-g.png');
SET @p7=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p7,N'Marca',N'San Rafael',1),
(@p7,N'Contenido',N'250 g',2),
(@p7,N'País de origen',N'México',3),
(@p7,N'Proceso',N'Ahumado',4),
(@p7,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p7,N'Caducidad aproximada',N'30 días',6);
DECLARE @p8 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Salami 200 g',N'Salami rebanado de curación seca.',N'Kir',66,10,22,4.43,N'/imagenes/salami-200-g.png');
SET @p8=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p8,N'Marca',N'Kir',1),
(@p8,N'Contenido',N'200 g',2),
(@p8,N'País de origen',N'México',3),
(@p8,N'Tipo',N'Curado',4),
(@p8,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p8,N'Caducidad aproximada',N'45 días',6);
DECLARE @p9 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Queso de puerco 250 g',N'Queso de puerco rebanado.',N'Zwan',44,5,21,4.87,N'/imagenes/queso-de-puerco-250-g.png');
SET @p9=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p9,N'Marca',N'Zwan',1),
(@p9,N'Contenido',N'250 g',2),
(@p9,N'País de origen',N'México',3),
(@p9,N'Tipo',N'Embutido cocido',4),
(@p9,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p9,N'Caducidad aproximada',N'21 días',6);
DECLARE @p10 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Salchichonería'),N'Longaniza 400 g',N'Longaniza de cerdo para freír.',N'Fud',59,0,86,4.74,N'/imagenes/longaniza-400-g.png');
SET @p10=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p10,N'Marca',N'Fud',1),
(@p10,N'Contenido',N'400 g',2),
(@p10,N'País de origen',N'México',3),
(@p10,N'Sabor',N'Especiado',4),
(@p10,N'Conservación',N'Refrigerado 1 a 4 C',5),
(@p10,N'Caducidad aproximada',N'20 días',6);
DECLARE @p11 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Leche entera 1 L',N'Leche entera ultrapasteurizada.',N'Alpura',27,0,68,3.96,N'/imagenes/leche-entera-1-l.png');
SET @p11=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p11,N'Marca',N'Alpura',1),
(@p11,N'Contenido',N'1 L',2),
(@p11,N'País de origen',N'México',3),
(@p11,N'Tipo',N'Entera',4),
(@p11,N'Conservación',N'Lugar fresco, refrigerar al abrir',5),
(@p11,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p12 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Leche deslactosada 1 L',N'Leche deslactosada ultrapasteurizada.',N'Lala',29,0,88,4.14,N'/imagenes/leche-deslactosada-1-l.png');
SET @p12=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p12,N'Marca',N'Lala',1),
(@p12,N'Contenido',N'1 L',2),
(@p12,N'País de origen',N'México',3),
(@p12,N'Tipo',N'Deslactosada',4),
(@p12,N'Conservación',N'Lugar fresco, refrigerar al abrir',5),
(@p12,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p13 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Crema ácida 450 ml',N'Crema ácida para antojitos y guisos.',N'Nestlé',39,0,28,4.44,N'/imagenes/crema-acida-450-ml.png');
SET @p13=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p13,N'Marca',N'Nestlé',1),
(@p13,N'Contenido',N'450 ml',2),
(@p13,N'País de origen',N'México',3),
(@p13,N'Grasa',N'25 %',4),
(@p13,N'Conservación',N'Refrigerado 4 C',5),
(@p13,N'Caducidad aproximada',N'30 días',6);
DECLARE @p14 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Crema para batir 250 ml',N'Crema para batir y repostería.',N'Philadelphia',45,0,62,3.91,N'/imagenes/crema-para-batir-250-ml.png');
SET @p14=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p14,N'Marca',N'Philadelphia',1),
(@p14,N'Contenido',N'250 ml',2),
(@p14,N'País de origen',N'México',3),
(@p14,N'Uso',N'Postres',4),
(@p14,N'Conservación',N'Refrigerado 4 C',5),
(@p14,N'Caducidad aproximada',N'45 días',6);
DECLARE @p15 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Queso panela 400 g',N'Queso panela fresco.',N'Alpura',72,0,87,3.87,N'/imagenes/queso-panela-400-g.png');
SET @p15=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p15,N'Marca',N'Alpura',1),
(@p15,N'Contenido',N'400 g',2),
(@p15,N'País de origen',N'México',3),
(@p15,N'Tipo',N'Fresco',4),
(@p15,N'Conservación',N'Refrigerado 4 C',5),
(@p15,N'Caducidad aproximada',N'20 días',6);
DECLARE @p16 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Queso Oaxaca 400 g',N'Queso Oaxaca en hebra.',N'Lala',98,0,78,4.55,N'/imagenes/queso-oaxaca-400-g.png');
SET @p16=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p16,N'Marca',N'Lala',1),
(@p16,N'Contenido',N'400 g',2),
(@p16,N'País de origen',N'México',3),
(@p16,N'Tipo',N'Hilado',4),
(@p16,N'Conservación',N'Refrigerado 4 C',5),
(@p16,N'Caducidad aproximada',N'30 días',6);
DECLARE @p17 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Yogurt natural 900 g',N'Yogurt natural sin azúcar añadida.',N'Nestlé',42,5,114,4.15,N'/imagenes/yogurt-natural-900-g.png');
SET @p17=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p17,N'Marca',N'Nestlé',1),
(@p17,N'Contenido',N'900 g',2),
(@p17,N'País de origen',N'México',3),
(@p17,N'Sabor',N'Natural',4),
(@p17,N'Conservación',N'Refrigerado 4 C',5),
(@p17,N'Caducidad aproximada',N'30 días',6);
DECLARE @p18 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Mantequilla 90 g',N'Mantequilla con sal.',N'Philadelphia',24,10,73,4.2,N'/imagenes/mantequilla-90-g.png');
SET @p18=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p18,N'Marca',N'Philadelphia',1),
(@p18,N'Contenido',N'90 g',2),
(@p18,N'País de origen',N'México',3),
(@p18,N'Sal',N'Con sal',4),
(@p18,N'Conservación',N'Refrigerado 4 C',5),
(@p18,N'Caducidad aproximada',N'90 días',6);
DECLARE @p19 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Leche condensada 380 g',N'Leche condensada azucarada.',N'Alpura',34,0,116,4.0,N'/imagenes/leche-condensada-380-g.png');
SET @p19=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p19,N'Marca',N'Alpura',1),
(@p19,N'Contenido',N'380 g',2),
(@p19,N'País de origen',N'México',3),
(@p19,N'Envase',N'Lata',4),
(@p19,N'Conservación',N'Lugar fresco y seco',5),
(@p19,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p20 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Lácteos y cremas'),N'Queso crema 190 g',N'Queso crema para untar.',N'Lala',32,0,25,4.43,N'/imagenes/queso-crema-190-g.png');
SET @p20=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p20,N'Marca',N'Lala',1),
(@p20,N'Contenido',N'190 g',2),
(@p20,N'País de origen',N'México',3),
(@p20,N'Tipo',N'Untable',4),
(@p20,N'Conservación',N'Refrigerado 4 C',5),
(@p20,N'Caducidad aproximada',N'60 días',6);
DECLARE @p21 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Detergente en polvo 1 kg',N'Detergente en polvo para ropa.',N'Ariel',45,10,78,4.76,N'/imagenes/detergente-en-polvo-1-kg.png');
SET @p21=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p21,N'Marca',N'Ariel',1),
(@p21,N'Contenido',N'1 kg',2),
(@p21,N'País de origen',N'México',3),
(@p21,N'Aroma',N'Floral',4),
(@p21,N'Conservación',N'Lugar seco',5),
(@p21,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p22 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Cloro 1 L',N'Blanqueador y desinfectante.',N'Cloralex',19,5,51,4.47,N'/imagenes/cloro-1-l.png');
SET @p22=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p22,N'Marca',N'Cloralex',1),
(@p22,N'Contenido',N'1 L',2),
(@p22,N'País de origen',N'México',3),
(@p22,N'Uso',N'Blanqueador',4),
(@p22,N'Conservación',N'Lugar fresco, cerrado',5),
(@p22,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p23 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Suavizante de telas 850 ml',N'Suavizante con fragancia duradera.',N'Suavitel',36,0,30,4.36,N'/imagenes/suavizante-de-telas-850-ml.png');
SET @p23=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p23,N'Marca',N'Suavitel',1),
(@p23,N'Contenido',N'850 ml',2),
(@p23,N'País de origen',N'México',3),
(@p23,N'Aroma',N'Primavera',4),
(@p23,N'Conservación',N'Lugar fresco',5),
(@p23,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p24 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Limpiador multiusos 1 L',N'Limpiador líquido para pisos y superficies.',N'Fabuloso',31,0,111,4.18,N'/imagenes/limpiador-multiusos-1-l.png');
SET @p24=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p24,N'Marca',N'Fabuloso',1),
(@p24,N'Contenido',N'1 L',2),
(@p24,N'País de origen',N'México',3),
(@p24,N'Aroma',N'Lavanda',4),
(@p24,N'Conservación',N'Lugar fresco',5),
(@p24,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p25 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Lavatrastes líquido 750 ml',N'Lavatrastes concentrado.',N'Salvo',32,5,68,3.84,N'/imagenes/lavatrastes-liquido-750-ml.png');
SET @p25=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p25,N'Marca',N'Salvo',1),
(@p25,N'Contenido',N'750 ml',2),
(@p25,N'País de origen',N'México',3),
(@p25,N'Aroma',N'Limón',4),
(@p25,N'Conservación',N'Lugar fresco',5),
(@p25,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p26 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Jabón de barra 400 g',N'Jabón en barra para ropa.',N'Ariel',22,0,112,4.41,N'/imagenes/jabon-de-barra-400-g.png');
SET @p26=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p26,N'Marca',N'Ariel',1),
(@p26,N'Contenido',N'400 g',2),
(@p26,N'País de origen',N'México',3),
(@p26,N'Uso',N'Ropa',4),
(@p26,N'Conservación',N'Lugar seco',5),
(@p26,N'Caducidad aproximada',N'36 meses',6);
DECLARE @p27 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Papel higiénico 12 rollos',N'Papel higiénico doble hoja.',N'Cloralex',69,0,58,4.56,N'/imagenes/papel-higienico-12-rollos.png');
SET @p27=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p27,N'Marca',N'Cloralex',1),
(@p27,N'Contenido',N'12 rollos',2),
(@p27,N'País de origen',N'México',3),
(@p27,N'Hojas',N'Doble',4),
(@p27,N'Conservación',N'Lugar seco',5),
(@p27,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p28 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Fibra para trastes 3 piezas',N'Fibra de doble cara.',N'Suavitel',18,10,78,4.44,N'/imagenes/fibra-para-trastes-3-piezas.png');
SET @p28=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p28,N'Marca',N'Suavitel',1),
(@p28,N'Contenido',N'3 piezas',2),
(@p28,N'País de origen',N'México',3),
(@p28,N'Uso',N'Cocina',4),
(@p28,N'Conservación',N'Lugar seco',5),
(@p28,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p29 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Desinfectante en aerosol 400 ml',N'Desinfectante para superficies.',N'Fabuloso',58,5,23,4.72,N'/imagenes/desinfectante-en-aerosol-400-ml.png');
SET @p29=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p29,N'Marca',N'Fabuloso',1),
(@p29,N'Contenido',N'400 ml',2),
(@p29,N'País de origen',N'México',3),
(@p29,N'Aroma',N'Cítrico',4),
(@p29,N'Conservación',N'Lugar fresco',5),
(@p29,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p30 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Limpieza'),N'Limpiavidrios 500 ml',N'Limpiador para vidrios y espejos.',N'Salvo',29,0,75,4.57,N'/imagenes/limpiavidrios-500-ml.png');
SET @p30=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p30,N'Marca',N'Salvo',1),
(@p30,N'Contenido',N'500 ml',2),
(@p30,N'País de origen',N'México',3),
(@p30,N'Uso',N'Vidrios',4),
(@p30,N'Conservación',N'Lugar fresco',5),
(@p30,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p31 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Bolsas para basura 10 piezas',N'Bolsas resistentes para basura.',N'Reyma',29,0,22,4.6,N'/imagenes/bolsas-para-basura-10-piezas.png');
SET @p31=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p31,N'Marca',N'Reyma',1),
(@p31,N'Contenido',N'10 piezas',2),
(@p31,N'País de origen',N'México',3),
(@p31,N'Tamaño',N'Jumbo',4),
(@p31,N'Conservación',N'Lugar seco',5),
(@p31,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p32 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Vasos desechables 25 piezas',N'Vasos de plástico de 10 oz.',N'Jumbo',24,0,97,4.44,N'/imagenes/vasos-desechables-25-piezas.png');
SET @p32=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p32,N'Marca',N'Jumbo',1),
(@p32,N'Contenido',N'25 piezas',2),
(@p32,N'País de origen',N'México',3),
(@p32,N'Capacidad',N'10 oz',4),
(@p32,N'Conservación',N'Lugar seco',5),
(@p32,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p33 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Platos desechables 20 piezas',N'Platos de plástico rígido.',N'Diamond',26,5,51,4.59,N'/imagenes/platos-desechables-20-piezas.png');
SET @p33=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p33,N'Marca',N'Diamond',1),
(@p33,N'Contenido',N'20 piezas',2),
(@p33,N'País de origen',N'México',3),
(@p33,N'Diámetro',N'23 cm',4),
(@p33,N'Conservación',N'Lugar seco',5),
(@p33,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p34 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Cucharas desechables 50 piezas',N'Cucharas de plástico.',N'Kleen',21,0,17,4.83,N'/imagenes/cucharas-desechables-50-piezas.png');
SET @p34=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p34,N'Marca',N'Kleen',1),
(@p34,N'Contenido',N'50 piezas',2),
(@p34,N'País de origen',N'México',3),
(@p34,N'Material',N'Plástico',4),
(@p34,N'Conservación',N'Lugar seco',5),
(@p34,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p35 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Película plástica 30 m',N'Película autoadherible para alimentos.',N'Reyma',33,0,36,4.47,N'/imagenes/pelicula-plastica-30-m.png');
SET @p35=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p35,N'Marca',N'Reyma',1),
(@p35,N'Contenido',N'30 m',2),
(@p35,N'País de origen',N'México',3),
(@p35,N'Largo',N'30 m',4),
(@p35,N'Conservación',N'Lugar seco',5),
(@p35,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p36 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Bolsas con cierre 20 piezas',N'Bolsas herméticas para alimentos.',N'Jumbo',39,5,22,4.04,N'/imagenes/bolsas-con-cierre-20-piezas.png');
SET @p36=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p36,N'Marca',N'Jumbo',1),
(@p36,N'Contenido',N'20 piezas',2),
(@p36,N'País de origen',N'México',3),
(@p36,N'Tamaño',N'Mediana',4),
(@p36,N'Conservación',N'Lugar seco',5),
(@p36,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p37 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Contenedores desechables 10 piezas',N'Contenedores con tapa para llevar.',N'Diamond',42,0,31,4.61,N'/imagenes/contenedores-desechables-10-piezas.png');
SET @p37=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p37,N'Marca',N'Diamond',1),
(@p37,N'Contenido',N'10 piezas',2),
(@p37,N'País de origen',N'México',3),
(@p37,N'Capacidad',N'750 ml',4),
(@p37,N'Conservación',N'Lugar seco',5),
(@p37,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p38 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Tenedores desechables 50 piezas',N'Tenedores de plástico.',N'Kleen',23,5,65,4.81,N'/imagenes/tenedores-desechables-50-piezas.png');
SET @p38=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p38,N'Marca',N'Kleen',1),
(@p38,N'Contenido',N'50 piezas',2),
(@p38,N'País de origen',N'México',3),
(@p38,N'Material',N'Plástico',4),
(@p38,N'Conservación',N'Lugar seco',5),
(@p38,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p39 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Popotes 100 piezas',N'Popotes flexibles.',N'Reyma',17,5,25,3.98,N'/imagenes/popotes-100-piezas.png');
SET @p39=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p39,N'Marca',N'Reyma',1),
(@p39,N'Contenido',N'100 piezas',2),
(@p39,N'País de origen',N'México',3),
(@p39,N'Largo',N'21 cm',4),
(@p39,N'Conservación',N'Lugar seco',5),
(@p39,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p40 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Plásticos y desechables'),N'Papel aluminio 7 m',N'Rollo de papel aluminio.',N'Jumbo',31,5,85,4.11,N'/imagenes/papel-aluminio-7-m.png');
SET @p40=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p40,N'Marca',N'Jumbo',1),
(@p40,N'Contenido',N'7 m',2),
(@p40,N'País de origen',N'México',3),
(@p40,N'Largo',N'7 m',4),
(@p40,N'Conservación',N'Lugar seco',5),
(@p40,N'Caducidad aproximada',N'No aplica',6);
DECLARE @p41 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Atún en agua 140 g',N'Atún en agua en lata.',N'Herdez',19,0,119,4.27,N'/imagenes/atun-en-agua-140-g.png');
SET @p41=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p41,N'Marca',N'Herdez',1),
(@p41,N'Contenido',N'140 g',2),
(@p41,N'País de origen',N'México',3),
(@p41,N'Envase',N'Lata',4),
(@p41,N'Conservación',N'Lugar fresco y seco',5),
(@p41,N'Caducidad aproximada',N'36 meses',6);
DECLARE @p42 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Sardina en tomate 425 g',N'Sardina en salsa de tomate.',N'Dolores',27,10,50,4.58,N'/imagenes/sardina-en-tomate-425-g.png');
SET @p42=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p42,N'Marca',N'Dolores',1),
(@p42,N'Contenido',N'425 g',2),
(@p42,N'País de origen',N'México',3),
(@p42,N'Envase',N'Lata',4),
(@p42,N'Conservación',N'Lugar fresco y seco',5),
(@p42,N'Caducidad aproximada',N'36 meses',6);
DECLARE @p43 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Chiles jalapeños 220 g',N'Chiles jalapeños en escabeche.',N'La Costeña',17,0,102,4.77,N'/imagenes/chiles-jalapenos-220-g.png');
SET @p43=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p43,N'Marca',N'La Costeña',1),
(@p43,N'Contenido',N'220 g',2),
(@p43,N'País de origen',N'México',3),
(@p43,N'Picor',N'Medio',4),
(@p43,N'Conservación',N'Lugar fresco y seco',5),
(@p43,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p44 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Frijoles refritos 430 g',N'Frijoles refritos listos para servir.',N'Del Fuerte',21,0,34,3.89,N'/imagenes/frijoles-refritos-430-g.png');
SET @p44=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p44,N'Marca',N'Del Fuerte',1),
(@p44,N'Contenido',N'430 g',2),
(@p44,N'País de origen',N'México',3),
(@p44,N'Tipo',N'Bayo',4),
(@p44,N'Conservación',N'Lugar fresco y seco',5),
(@p44,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p45 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Elote en grano 220 g',N'Granos de elote en lata.',N'Herdez',16,0,44,4.52,N'/imagenes/elote-en-grano-220-g.png');
SET @p45=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p45,N'Marca',N'Herdez',1),
(@p45,N'Contenido',N'220 g',2),
(@p45,N'País de origen',N'México',3),
(@p45,N'Envase',N'Lata',4),
(@p45,N'Conservación',N'Lugar fresco y seco',5),
(@p45,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p46 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Chícharos con zanahoria 220 g',N'Mezcla de verduras en lata.',N'Dolores',15,0,77,4.71,N'/imagenes/chicharos-con-zanahoria-220-g.png');
SET @p46=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p46,N'Marca',N'Dolores',1),
(@p46,N'Contenido',N'220 g',2),
(@p46,N'País de origen',N'México',3),
(@p46,N'Envase',N'Lata',4),
(@p46,N'Conservación',N'Lugar fresco y seco',5),
(@p46,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p47 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Puré de tomate 210 g',N'Puré de tomate natural.',N'La Costeña',12,0,48,4.11,N'/imagenes/pure-de-tomate-210-g.png');
SET @p47=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p47,N'Marca',N'La Costeña',1),
(@p47,N'Contenido',N'210 g',2),
(@p47,N'País de origen',N'México',3),
(@p47,N'Uso',N'Salsas',4),
(@p47,N'Conservación',N'Lugar fresco y seco',5),
(@p47,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p48 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Champiñones en rebanadas 380 g',N'Champiñones enlatados.',N'Del Fuerte',28,0,68,4.39,N'/imagenes/champinones-en-rebanadas-380-g.png');
SET @p48=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p48,N'Marca',N'Del Fuerte',1),
(@p48,N'Contenido',N'380 g',2),
(@p48,N'País de origen',N'México',3),
(@p48,N'Envase',N'Lata',4),
(@p48,N'Conservación',N'Lugar fresco y seco',5),
(@p48,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p49 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Chiles chipotles 220 g',N'Chiles chipotles en adobo.',N'Herdez',19,10,87,4.15,N'/imagenes/chiles-chipotles-220-g.png');
SET @p49=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p49,N'Marca',N'Herdez',1),
(@p49,N'Contenido',N'220 g',2),
(@p49,N'País de origen',N'México',3),
(@p49,N'Picor',N'Alto',4),
(@p49,N'Conservación',N'Lugar fresco y seco',5),
(@p49,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p50 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Latas y conservas'),N'Duraznos en almíbar 820 g',N'Mitades de durazno en almíbar.',N'Dolores',42,0,103,4.75,N'/imagenes/duraznos-en-almibar-820-g.png');
SET @p50=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p50,N'Marca',N'Dolores',1),
(@p50,N'Contenido',N'820 g',2),
(@p50,N'País de origen',N'México',3),
(@p50,N'Envase',N'Lata',4),
(@p50,N'Conservación',N'Lugar fresco y seco',5),
(@p50,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p51 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Gelatina de fresa 120 g',N'Polvo para gelatina sabor fresa.',N'D''Gari',14,10,98,4.54,N'/imagenes/gelatina-de-fresa-120-g.png');
SET @p51=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p51,N'Marca',N'D''Gari',1),
(@p51,N'Contenido',N'120 g',2),
(@p51,N'País de origen',N'México',3),
(@p51,N'Sabor',N'Fresa',4),
(@p51,N'Conservación',N'Lugar seco',5),
(@p51,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p52 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Gelatina de limón 120 g',N'Polvo para gelatina sabor limón.',N'Royal',14,0,73,4.79,N'/imagenes/gelatina-de-limon-120-g.png');
SET @p52=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p52,N'Marca',N'Royal',1),
(@p52,N'Contenido',N'120 g',2),
(@p52,N'País de origen',N'México',3),
(@p52,N'Sabor',N'Limón',4),
(@p52,N'Conservación',N'Lugar seco',5),
(@p52,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p53 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Gelatina de uva 120 g',N'Polvo para gelatina sabor uva.',N'Nestlé',14,10,65,4.24,N'/imagenes/gelatina-de-uva-120-g.png');
SET @p53=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p53,N'Marca',N'Nestlé',1),
(@p53,N'Contenido',N'120 g',2),
(@p53,N'País de origen',N'México',3),
(@p53,N'Sabor',N'Uva',4),
(@p53,N'Conservación',N'Lugar seco',5),
(@p53,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p54 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Flan sabor vainilla 110 g',N'Mezcla para preparar flan.',N'Jell-O',18,5,28,4.33,N'/imagenes/flan-sabor-vainilla-110-g.png');
SET @p54=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p54,N'Marca',N'Jell-O',1),
(@p54,N'Contenido',N'110 g',2),
(@p54,N'País de origen',N'México',3),
(@p54,N'Sabor',N'Vainilla',4),
(@p54,N'Conservación',N'Lugar seco',5),
(@p54,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p55 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Pudín de chocolate 90 g',N'Mezcla para pudín.',N'D''Gari',17,5,22,4.01,N'/imagenes/pudin-de-chocolate-90-g.png');
SET @p55=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p55,N'Marca',N'D''Gari',1),
(@p55,N'Contenido',N'90 g',2),
(@p55,N'País de origen',N'México',3),
(@p55,N'Sabor',N'Chocolate',4),
(@p55,N'Conservación',N'Lugar seco',5),
(@p55,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p56 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Gelatina sin sabor 28 g',N'Grenetina en polvo.',N'Royal',22,0,71,3.98,N'/imagenes/gelatina-sin-sabor-28-g.png');
SET @p56=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p56,N'Marca',N'Royal',1),
(@p56,N'Contenido',N'28 g',2),
(@p56,N'País de origen',N'México',3),
(@p56,N'Uso',N'Repostería',4),
(@p56,N'Conservación',N'Lugar seco',5),
(@p56,N'Caducidad aproximada',N'36 meses',6);
DECLARE @p57 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Gelatina de naranja 120 g',N'Polvo para gelatina sabor naranja.',N'Nestlé',14,0,91,3.86,N'/imagenes/gelatina-de-naranja-120-g.png');
SET @p57=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p57,N'Marca',N'Nestlé',1),
(@p57,N'Contenido',N'120 g',2),
(@p57,N'País de origen',N'México',3),
(@p57,N'Sabor',N'Naranja',4),
(@p57,N'Conservación',N'Lugar seco',5),
(@p57,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p58 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Gelatina de piña 120 g',N'Polvo para gelatina sabor piña.',N'Jell-O',14,0,87,3.97,N'/imagenes/gelatina-de-pina-120-g.png');
SET @p58=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p58,N'Marca',N'Jell-O',1),
(@p58,N'Contenido',N'120 g',2),
(@p58,N'País de origen',N'México',3),
(@p58,N'Sabor',N'Piña',4),
(@p58,N'Conservación',N'Lugar seco',5),
(@p58,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p59 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Flan sabor chocolate 110 g',N'Mezcla para preparar flan.',N'D''Gari',18,0,61,4.48,N'/imagenes/flan-sabor-chocolate-110-g.png');
SET @p59=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p59,N'Marca',N'D''Gari',1),
(@p59,N'Contenido',N'110 g',2),
(@p59,N'País de origen',N'México',3),
(@p59,N'Sabor',N'Chocolate',4),
(@p59,N'Conservación',N'Lugar seco',5),
(@p59,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p60 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Gelatinas y postres'),N'Natillas de vainilla 90 g',N'Mezcla para natillas.',N'Royal',16,0,41,4.48,N'/imagenes/natillas-de-vainilla-90-g.png');
SET @p60=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p60,N'Marca',N'Royal',1),
(@p60,N'Contenido',N'90 g',2),
(@p60,N'País de origen',N'México',3),
(@p60,N'Sabor',N'Vainilla',4),
(@p60,N'Conservación',N'Lugar seco',5),
(@p60,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p61 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Papas fritas sal 170 g',N'Papas fritas sabor sal.',N'Sabritas',32,0,96,4.08,N'/imagenes/papas-fritas-sal-170-g.png');
SET @p61=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p61,N'Marca',N'Sabritas',1),
(@p61,N'Contenido',N'170 g',2),
(@p61,N'País de origen',N'México',3),
(@p61,N'Sabor',N'Sal',4),
(@p61,N'Conservación',N'Lugar fresco y seco',5),
(@p61,N'Caducidad aproximada',N'60 días',6);
DECLARE @p62 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Cacahuates japoneses 200 g',N'Cacahuate con cubierta crujiente.',N'Gamesa',28,0,92,4.2,N'/imagenes/cacahuates-japoneses-200-g.png');
SET @p62=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p62,N'Marca',N'Gamesa',1),
(@p62,N'Contenido',N'200 g',2),
(@p62,N'País de origen',N'México',3),
(@p62,N'Sabor',N'Salado',4),
(@p62,N'Conservación',N'Lugar fresco y seco',5),
(@p62,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p63 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Galletas surtidas 400 g',N'Galletas surtidas.',N'Hershey''s',38,0,29,4.73,N'/imagenes/galletas-surtidas-400-g.png');
SET @p63=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p63,N'Marca',N'Hershey''s',1),
(@p63,N'Contenido',N'400 g',2),
(@p63,N'País de origen',N'México',3),
(@p63,N'Tipo',N'Surtido',4),
(@p63,N'Conservación',N'Lugar fresco y seco',5),
(@p63,N'Caducidad aproximada',N'8 meses',6);
DECLARE @p64 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Galletas saladas 200 g',N'Galletas saladas.',N'Ricolino',19,5,76,4.33,N'/imagenes/galletas-saladas-200-g.png');
SET @p64=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p64,N'Marca',N'Ricolino',1),
(@p64,N'Contenido',N'200 g',2),
(@p64,N'País de origen',N'México',3),
(@p64,N'Sabor',N'Sal',4),
(@p64,N'Conservación',N'Lugar fresco y seco',5),
(@p64,N'Caducidad aproximada',N'8 meses',6);
DECLARE @p65 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Chocolate en barra 40 g',N'Barra de chocolate con leche.',N'De la Rosa',18,0,33,3.91,N'/imagenes/chocolate-en-barra-40-g.png');
SET @p65=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p65,N'Marca',N'De la Rosa',1),
(@p65,N'Contenido',N'40 g',2),
(@p65,N'País de origen',N'México',3),
(@p65,N'Tipo',N'Con leche',4),
(@p65,N'Conservación',N'Lugar fresco',5),
(@p65,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p66 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Gomitas de frutas 100 g',N'Gomitas sabor a frutas.',N'Sabritas',16,0,109,4.09,N'/imagenes/gomitas-de-frutas-100-g.png');
SET @p66=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p66,N'Marca',N'Sabritas',1),
(@p66,N'Contenido',N'100 g',2),
(@p66,N'País de origen',N'México',3),
(@p66,N'Sabor',N'Frutas',4),
(@p66,N'Conservación',N'Lugar fresco',5),
(@p66,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p67 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Paletas de caramelo 20 piezas',N'Bolsa de paletas surtidas.',N'Gamesa',35,0,81,3.83,N'/imagenes/paletas-de-caramelo-20-piezas.png');
SET @p67=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p67,N'Marca',N'Gamesa',1),
(@p67,N'Contenido',N'20 piezas',2),
(@p67,N'País de origen',N'México',3),
(@p67,N'Sabor',N'Surtido',4),
(@p67,N'Conservación',N'Lugar fresco',5),
(@p67,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p68 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Mazapán 12 piezas',N'Caja de mazapán de cacahuate.',N'Hershey''s',42,10,61,3.96,N'/imagenes/mazapan-12-piezas.png');
SET @p68=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p68,N'Marca',N'Hershey''s',1),
(@p68,N'Contenido',N'12 piezas',2),
(@p68,N'País de origen',N'México',3),
(@p68,N'Sabor',N'Cacahuate',4),
(@p68,N'Conservación',N'Lugar fresco',5),
(@p68,N'Caducidad aproximada',N'8 meses',6);
DECLARE @p69 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Chicharrones de harina 90 g',N'Botana de harina con salsa.',N'Ricolino',15,10,18,4.63,N'/imagenes/chicharrones-de-harina-90-g.png');
SET @p69=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p69,N'Marca',N'Ricolino',1),
(@p69,N'Contenido',N'90 g',2),
(@p69,N'País de origen',N'México',3),
(@p69,N'Sabor',N'Limón y sal',4),
(@p69,N'Conservación',N'Lugar fresco y seco',5),
(@p69,N'Caducidad aproximada',N'4 meses',6);
DECLARE @p70 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Dulces y botanas'),N'Palomitas para microondas 100 g',N'Palomitas sabor mantequilla.',N'De la Rosa',16,0,97,4.75,N'/imagenes/palomitas-para-microondas-100-g.png');
SET @p70=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p70,N'Marca',N'De la Rosa',1),
(@p70,N'Contenido',N'100 g',2),
(@p70,N'País de origen',N'México',3),
(@p70,N'Sabor',N'Mantequilla',4),
(@p70,N'Conservación',N'Lugar fresco y seco',5),
(@p70,N'Caducidad aproximada',N'8 meses',6);
DECLARE @p71 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Spaghetti 200 g',N'Pasta para sopa seca tipo spaghetti.',N'La Moderna',9,0,81,4.2,N'/imagenes/spaghetti-200-g.png');
SET @p71=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p71,N'Marca',N'La Moderna',1),
(@p71,N'Contenido',N'200 g',2),
(@p71,N'País de origen',N'México',3),
(@p71,N'Forma',N'Spaghetti',4),
(@p71,N'Conservación',N'Lugar seco',5),
(@p71,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p72 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Codo mediano 200 g',N'Pasta de codo.',N'Barilla',9,0,60,4.65,N'/imagenes/codo-mediano-200-g.png');
SET @p72=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p72,N'Marca',N'Barilla',1),
(@p72,N'Contenido',N'200 g',2),
(@p72,N'País de origen',N'México',3),
(@p72,N'Forma',N'Codo',4),
(@p72,N'Conservación',N'Lugar seco',5),
(@p72,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p73 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Pluma 200 g',N'Pasta tipo pluma.',N'Knorr',9,10,84,4.66,N'/imagenes/pluma-200-g.png');
SET @p73=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p73,N'Marca',N'Knorr',1),
(@p73,N'Contenido',N'200 g',2),
(@p73,N'País de origen',N'México',3),
(@p73,N'Forma',N'Pluma',4),
(@p73,N'Conservación',N'Lugar seco',5),
(@p73,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p74 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Fideo delgado 200 g',N'Fideo para sopa.',N'Maruchan',8,0,96,4.05,N'/imagenes/fideo-delgado-200-g.png');
SET @p74=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p74,N'Marca',N'Maruchan',1),
(@p74,N'Contenido',N'200 g',2),
(@p74,N'País de origen',N'México',3),
(@p74,N'Forma',N'Fideo',4),
(@p74,N'Conservación',N'Lugar seco',5),
(@p74,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p75 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Sopa instantánea de res 64 g',N'Sopa instantánea con sazonador.',N'La Moderna',14,0,118,4.06,N'/imagenes/sopa-instantanea-de-res-64-g.png');
SET @p75=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p75,N'Marca',N'La Moderna',1),
(@p75,N'Contenido',N'64 g',2),
(@p75,N'País de origen',N'México',3),
(@p75,N'Sabor',N'Res',4),
(@p75,N'Conservación',N'Lugar seco',5),
(@p75,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p76 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Sopa instantánea de pollo 64 g',N'Sopa instantánea con sazonador.',N'Barilla',14,5,109,4.68,N'/imagenes/sopa-instantanea-de-pollo-64-g.png');
SET @p76=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p76,N'Marca',N'Barilla',1),
(@p76,N'Contenido',N'64 g',2),
(@p76,N'País de origen',N'México',3),
(@p76,N'Sabor',N'Pollo',4),
(@p76,N'Conservación',N'Lugar seco',5),
(@p76,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p77 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Lasaña 200 g',N'Láminas de pasta para lasaña.',N'Knorr',21,0,81,4.34,N'/imagenes/lasana-200-g.png');
SET @p77=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p77,N'Marca',N'Knorr',1),
(@p77,N'Contenido',N'200 g',2),
(@p77,N'País de origen',N'México',3),
(@p77,N'Forma',N'Láminas',4),
(@p77,N'Conservación',N'Lugar seco',5),
(@p77,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p78 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Moño 200 g',N'Pasta tipo moño.',N'Maruchan',9,0,18,4.67,N'/imagenes/mono-200-g.png');
SET @p78=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p78,N'Marca',N'Maruchan',1),
(@p78,N'Contenido',N'200 g',2),
(@p78,N'País de origen',N'México',3),
(@p78,N'Forma',N'Moño',4),
(@p78,N'Conservación',N'Lugar seco',5),
(@p78,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p79 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Letras 200 g',N'Pasta para sopa en forma de letras.',N'La Moderna',9,5,48,4.01,N'/imagenes/letras-200-g.png');
SET @p79=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p79,N'Marca',N'La Moderna',1),
(@p79,N'Contenido',N'200 g',2),
(@p79,N'País de origen',N'México',3),
(@p79,N'Forma',N'Letras',4),
(@p79,N'Conservación',N'Lugar seco',5),
(@p79,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p80 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Pastas y sopas'),N'Sopa instantánea de camarón 64 g',N'Sopa instantánea con sazonador.',N'Barilla',15,10,59,4.29,N'/imagenes/sopa-instantanea-de-camaron-64-g.png');
SET @p80=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p80,N'Marca',N'Barilla',1),
(@p80,N'Contenido',N'64 g',2),
(@p80,N'País de origen',N'México',3),
(@p80,N'Sabor',N'Camarón',4),
(@p80,N'Conservación',N'Lugar seco',5),
(@p80,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p81 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Salsa picante 370 ml',N'Salsa picante tradicional.',N'Valentina',17,0,61,3.89,N'/imagenes/salsa-picante-370-ml.png');
SET @p81=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p81,N'Marca',N'Valentina',1),
(@p81,N'Contenido',N'370 ml',2),
(@p81,N'País de origen',N'México',3),
(@p81,N'Picor',N'Medio',4),
(@p81,N'Conservación',N'Lugar fresco',5),
(@p81,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p82 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Cátsup 400 g',N'Salsa de tomate.',N'Heinz',28,0,44,4.32,N'/imagenes/catsup-400-g.png');
SET @p82=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p82,N'Marca',N'Heinz',1),
(@p82,N'Contenido',N'400 g',2),
(@p82,N'País de origen',N'México',3),
(@p82,N'Sabor',N'Tomate',4),
(@p82,N'Conservación',N'Refrigerar al abrir',5),
(@p82,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p83 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Mayonesa 390 g',N'Mayonesa con jugo de limón.',N'Hellmann''s',34,0,41,4.33,N'/imagenes/mayonesa-390-g.png');
SET @p83=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p83,N'Marca',N'Hellmann''s',1),
(@p83,N'Contenido',N'390 g',2),
(@p83,N'País de origen',N'México',3),
(@p83,N'Sabor',N'Limón',4),
(@p83,N'Conservación',N'Refrigerar al abrir',5),
(@p83,N'Caducidad aproximada',N'10 meses',6);
DECLARE @p84 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Mostaza 190 g',N'Mostaza amarilla.',N'French''s',15,10,15,4.33,N'/imagenes/mostaza-190-g.png');
SET @p84=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p84,N'Marca',N'French''s',1),
(@p84,N'Contenido',N'190 g',2),
(@p84,N'País de origen',N'México',3),
(@p84,N'Tipo',N'Amarilla',4),
(@p84,N'Conservación',N'Refrigerar al abrir',5),
(@p84,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p85 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Vinagre blanco 1 L',N'Vinagre blanco de caña.',N'Knorr',18,0,117,4.51,N'/imagenes/vinagre-blanco-1-l.png');
SET @p85=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p85,N'Marca',N'Knorr',1),
(@p85,N'Contenido',N'1 L',2),
(@p85,N'País de origen',N'México',3),
(@p85,N'Tipo',N'Blanco',4),
(@p85,N'Conservación',N'Lugar fresco',5),
(@p85,N'Caducidad aproximada',N'36 meses',6);
DECLARE @p86 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Salsa de soya 150 ml',N'Salsa de soya.',N'Valentina',19,0,64,4.66,N'/imagenes/salsa-de-soya-150-ml.png');
SET @p86=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p86,N'Marca',N'Valentina',1),
(@p86,N'Contenido',N'150 ml',2),
(@p86,N'País de origen',N'México',3),
(@p86,N'Uso',N'Cocina oriental',4),
(@p86,N'Conservación',N'Lugar fresco',5),
(@p86,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p87 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Consomé de pollo 12 cubos',N'Cubos de consomé.',N'Heinz',27,0,76,4.78,N'/imagenes/consome-de-pollo-12-cubos.png');
SET @p87=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p87,N'Marca',N'Heinz',1),
(@p87,N'Contenido',N'12 cubos',2),
(@p87,N'País de origen',N'México',3),
(@p87,N'Sabor',N'Pollo',4),
(@p87,N'Conservación',N'Lugar seco',5),
(@p87,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p88 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Aderezo César 340 ml',N'Aderezo para ensaladas.',N'Hellmann''s',36,5,116,4.5,N'/imagenes/aderezo-cesar-340-ml.png');
SET @p88=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p88,N'Marca',N'Hellmann''s',1),
(@p88,N'Contenido',N'340 ml',2),
(@p88,N'País de origen',N'México',3),
(@p88,N'Tipo',N'César',4),
(@p88,N'Conservación',N'Refrigerar al abrir',5),
(@p88,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p89 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Salsa de tomate para pasta 210 g',N'Salsa de tomate lista para pasta.',N'French''s',17,0,117,4.84,N'/imagenes/salsa-de-tomate-para-pasta-210-g.png');
SET @p89=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p89,N'Marca',N'French''s',1),
(@p89,N'Contenido',N'210 g',2),
(@p89,N'País de origen',N'México',3),
(@p89,N'Sabor',N'Tomate y albahaca',4),
(@p89,N'Conservación',N'Refrigerar al abrir',5),
(@p89,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p90 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Condimentos y salsas'),N'Chile en escabeche 220 g',N'Chiles y verduras en escabeche.',N'Knorr',16,5,74,4.24,N'/imagenes/chile-en-escabeche-220-g.png');
SET @p90=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p90,N'Marca',N'Knorr',1),
(@p90,N'Contenido',N'220 g',2),
(@p90,N'País de origen',N'México',3),
(@p90,N'Picor',N'Medio',4),
(@p90,N'Conservación',N'Lugar fresco',5),
(@p90,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p91 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Pimienta molida 50 g',N'Pimienta negra molida.',N'McCormick',24,0,107,3.97,N'/imagenes/pimienta-molida-50-g.png');
SET @p91=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p91,N'Marca',N'McCormick',1),
(@p91,N'Contenido',N'50 g',2),
(@p91,N'País de origen',N'México',3),
(@p91,N'Presentación',N'Molida',4),
(@p91,N'Conservación',N'Lugar seco',5),
(@p91,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p92 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Orégano 25 g',N'Orégano seco.',N'Productos del Monte',14,0,18,3.97,N'/imagenes/oregano-25-g.png');
SET @p92=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p92,N'Marca',N'Productos del Monte',1),
(@p92,N'Contenido',N'25 g',2),
(@p92,N'País de origen',N'México',3),
(@p92,N'Presentación',N'Hoja seca',4),
(@p92,N'Conservación',N'Lugar seco',5),
(@p92,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p93 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Comino molido 30 g',N'Comino molido.',N'La Anita',16,5,118,4.52,N'/imagenes/comino-molido-30-g.png');
SET @p93=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p93,N'Marca',N'La Anita',1),
(@p93,N'Contenido',N'30 g',2),
(@p93,N'País de origen',N'México',3),
(@p93,N'Presentación',N'Molido',4),
(@p93,N'Conservación',N'Lugar seco',5),
(@p93,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p94 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Canela en raja 30 g',N'Canela en rajas.',N'Tradición',23,10,120,4.46,N'/imagenes/canela-en-raja-30-g.png');
SET @p94=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p94,N'Marca',N'Tradición',1),
(@p94,N'Contenido',N'30 g',2),
(@p94,N'País de origen',N'México',3),
(@p94,N'Presentación',N'Raja',4),
(@p94,N'Conservación',N'Lugar seco',5),
(@p94,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p95 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Laurel 10 g',N'Hojas de laurel.',N'McCormick',12,5,99,4.83,N'/imagenes/laurel-10-g.png');
SET @p95=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p95,N'Marca',N'McCormick',1),
(@p95,N'Contenido',N'10 g',2),
(@p95,N'País de origen',N'México',3),
(@p95,N'Presentación',N'Hoja',4),
(@p95,N'Conservación',N'Lugar seco',5),
(@p95,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p96 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Ajo en polvo 50 g',N'Ajo deshidratado en polvo.',N'Productos del Monte',21,0,85,4.4,N'/imagenes/ajo-en-polvo-50-g.png');
SET @p96=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p96,N'Marca',N'Productos del Monte',1),
(@p96,N'Contenido',N'50 g',2),
(@p96,N'País de origen',N'México',3),
(@p96,N'Presentación',N'Polvo',4),
(@p96,N'Conservación',N'Lugar seco',5),
(@p96,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p97 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Chile en polvo 50 g',N'Chile molido para guisos.',N'La Anita',20,0,16,4.68,N'/imagenes/chile-en-polvo-50-g.png');
SET @p97=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p97,N'Marca',N'La Anita',1),
(@p97,N'Contenido',N'50 g',2),
(@p97,N'País de origen',N'México',3),
(@p97,N'Picor',N'Medio',4),
(@p97,N'Conservación',N'Lugar seco',5),
(@p97,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p98 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Pimentón 40 g',N'Pimentón dulce molido.',N'Tradición',19,0,82,4.62,N'/imagenes/pimenton-40-g.png');
SET @p98=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p98,N'Marca',N'Tradición',1),
(@p98,N'Contenido',N'40 g',2),
(@p98,N'País de origen',N'México',3),
(@p98,N'Presentación',N'Molido',4),
(@p98,N'Conservación',N'Lugar seco',5),
(@p98,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p99 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Tomillo 15 g',N'Tomillo seco.',N'McCormick',13,0,70,4.89,N'/imagenes/tomillo-15-g.png');
SET @p99=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p99,N'Marca',N'McCormick',1),
(@p99,N'Contenido',N'15 g',2),
(@p99,N'País de origen',N'México',3),
(@p99,N'Presentación',N'Hoja seca',4),
(@p99,N'Conservación',N'Lugar seco',5),
(@p99,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p100 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Especias'),N'Clavo de olor 20 g',N'Clavo de olor entero.',N'Productos del Monte',18,0,120,4.76,N'/imagenes/clavo-de-olor-20-g.png');
SET @p100=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p100,N'Marca',N'Productos del Monte',1),
(@p100,N'Contenido',N'20 g',2),
(@p100,N'País de origen',N'México',3),
(@p100,N'Presentación',N'Entero',4),
(@p100,N'Conservación',N'Lugar seco',5),
(@p100,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p101 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de cola 600 ml',N'Refresco sabor cola.',N'Coca-Cola',18,0,47,4.03,N'/imagenes/refresco-de-cola-600-ml.png');
SET @p101=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p101,N'Marca',N'Coca-Cola',1),
(@p101,N'Contenido',N'600 ml',2),
(@p101,N'País de origen',N'México',3),
(@p101,N'Sabor',N'Cola',4),
(@p101,N'Conservación',N'Lugar fresco',5),
(@p101,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p102 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de cola 2.5 L',N'Refresco sabor cola familiar.',N'Pepsi',38,10,45,4.64,N'/imagenes/refresco-de-cola-2-5-l.png');
SET @p102=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p102,N'Marca',N'Pepsi',1),
(@p102,N'Contenido',N'2.5 L',2),
(@p102,N'País de origen',N'México',3),
(@p102,N'Sabor',N'Cola',4),
(@p102,N'Conservación',N'Lugar fresco',5),
(@p102,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p103 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de naranja 600 ml',N'Refresco sabor naranja.',N'Sprite',17,0,48,4.4,N'/imagenes/refresco-de-naranja-600-ml.png');
SET @p103=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p103,N'Marca',N'Sprite',1),
(@p103,N'Contenido',N'600 ml',2),
(@p103,N'País de origen',N'México',3),
(@p103,N'Sabor',N'Naranja',4),
(@p103,N'Conservación',N'Lugar fresco',5),
(@p103,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p104 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de limón 600 ml',N'Refresco sabor lima-limón.',N'Fanta',17,0,22,4.8,N'/imagenes/refresco-de-limon-600-ml.png');
SET @p104=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p104,N'Marca',N'Fanta',1),
(@p104,N'Contenido',N'600 ml',2),
(@p104,N'País de origen',N'México',3),
(@p104,N'Sabor',N'Limón',4),
(@p104,N'Conservación',N'Lugar fresco',5),
(@p104,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p105 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de toronja 600 ml',N'Refresco sabor toronja.',N'Jarritos',17,0,73,4.53,N'/imagenes/refresco-de-toronja-600-ml.png');
SET @p105=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p105,N'Marca',N'Jarritos',1),
(@p105,N'Contenido',N'600 ml',2),
(@p105,N'País de origen',N'México',3),
(@p105,N'Sabor',N'Toronja',4),
(@p105,N'Conservación',N'Lugar fresco',5),
(@p105,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p106 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Agua mineral 600 ml',N'Agua mineral con gas.',N'Coca-Cola',15,10,68,4.71,N'/imagenes/agua-mineral-600-ml.png');
SET @p106=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p106,N'Marca',N'Coca-Cola',1),
(@p106,N'Contenido',N'600 ml',2),
(@p106,N'País de origen',N'México',3),
(@p106,N'Gas',N'Con gas',4),
(@p106,N'Conservación',N'Lugar fresco',5),
(@p106,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p107 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de cola lata 355 ml',N'Refresco en lata.',N'Pepsi',16,10,31,4.39,N'/imagenes/refresco-de-cola-lata-355-ml.png');
SET @p107=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p107,N'Marca',N'Pepsi',1),
(@p107,N'Contenido',N'355 ml',2),
(@p107,N'País de origen',N'México',3),
(@p107,N'Envase',N'Lata',4),
(@p107,N'Conservación',N'Lugar fresco',5),
(@p107,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p108 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de uva 600 ml',N'Refresco sabor uva.',N'Sprite',17,10,80,3.82,N'/imagenes/refresco-de-uva-600-ml.png');
SET @p108=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p108,N'Marca',N'Sprite',1),
(@p108,N'Contenido',N'600 ml',2),
(@p108,N'País de origen',N'México',3),
(@p108,N'Sabor',N'Uva',4),
(@p108,N'Conservación',N'Lugar fresco',5),
(@p108,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p109 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de manzana 600 ml',N'Refresco sabor manzana.',N'Fanta',17,5,114,4.0,N'/imagenes/refresco-de-manzana-600-ml.png');
SET @p109=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p109,N'Marca',N'Fanta',1),
(@p109,N'Contenido',N'600 ml',2),
(@p109,N'País de origen',N'México',3),
(@p109,N'Sabor',N'Manzana',4),
(@p109,N'Conservación',N'Lugar fresco',5),
(@p109,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p110 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Refrescos'),N'Refresco de limón 2 L',N'Refresco sabor lima-limón familiar.',N'Jarritos',32,0,114,4.68,N'/imagenes/refresco-de-limon-2-l.png');
SET @p110=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p110,N'Marca',N'Jarritos',1),
(@p110,N'Contenido',N'2 L',2),
(@p110,N'País de origen',N'México',3),
(@p110,N'Sabor',N'Limón',4),
(@p110,N'Conservación',N'Lugar fresco',5),
(@p110,N'Caducidad aproximada',N'6 meses',6);
DECLARE @p111 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Agua purificada 1.5 L',N'Agua purificada.',N'Bonafont',14,0,33,4.32,N'/imagenes/agua-purificada-1-5-l.png');
SET @p111=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p111,N'Marca',N'Bonafont',1),
(@p111,N'Contenido',N'1.5 L',2),
(@p111,N'País de origen',N'México',3),
(@p111,N'Tipo',N'Purificada',4),
(@p111,N'Conservación',N'Lugar fresco',5),
(@p111,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p112 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Jugo de naranja 1 L',N'Jugo de naranja.',N'Del Valle',32,0,86,3.87,N'/imagenes/jugo-de-naranja-1-l.png');
SET @p112=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p112,N'Marca',N'Del Valle',1),
(@p112,N'Contenido',N'1 L',2),
(@p112,N'País de origen',N'México',3),
(@p112,N'Sabor',N'Naranja',4),
(@p112,N'Conservación',N'Refrigerar al abrir',5),
(@p112,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p113 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Jugo de manzana 1 L',N'Jugo de manzana.',N'Lipton',32,10,82,4.41,N'/imagenes/jugo-de-manzana-1-l.png');
SET @p113=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p113,N'Marca',N'Lipton',1),
(@p113,N'Contenido',N'1 L',2),
(@p113,N'País de origen',N'México',3),
(@p113,N'Sabor',N'Manzana',4),
(@p113,N'Conservación',N'Refrigerar al abrir',5),
(@p113,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p114 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Té helado de limón 600 ml',N'Té helado sabor limón.',N'Nescafé',19,0,86,3.86,N'/imagenes/te-helado-de-limon-600-ml.png');
SET @p114=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p114,N'Marca',N'Nescafé',1),
(@p114,N'Contenido',N'600 ml',2),
(@p114,N'País de origen',N'México',3),
(@p114,N'Sabor',N'Limón',4),
(@p114,N'Conservación',N'Lugar fresco',5),
(@p114,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p115 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Café soluble 100 g',N'Café soluble clásico.',N'Bonafont',69,0,50,3.85,N'/imagenes/cafe-soluble-100-g.png');
SET @p115=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p115,N'Marca',N'Bonafont',1),
(@p115,N'Contenido',N'100 g',2),
(@p115,N'País de origen',N'México',3),
(@p115,N'Tipo',N'Soluble',4),
(@p115,N'Conservación',N'Lugar seco',5),
(@p115,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p116 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Bebida de avena 1 L',N'Bebida de avena lista para tomar.',N'Del Valle',29,0,79,4.3,N'/imagenes/bebida-de-avena-1-l.png');
SET @p116=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p116,N'Marca',N'Del Valle',1),
(@p116,N'Contenido',N'1 L',2),
(@p116,N'País de origen',N'México',3),
(@p116,N'Sabor',N'Natural',4),
(@p116,N'Conservación',N'Lugar fresco',5),
(@p116,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p117 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Polvo para preparar bebida 400 g',N'Bebida en polvo sabor limón.',N'Lipton',28,0,112,4.78,N'/imagenes/polvo-para-preparar-bebida-400-g.png');
SET @p117=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p117,N'Marca',N'Lipton',1),
(@p117,N'Contenido',N'400 g',2),
(@p117,N'País de origen',N'México',3),
(@p117,N'Sabor',N'Limón',4),
(@p117,N'Conservación',N'Lugar seco',5),
(@p117,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p118 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Jugo de uva 1 L',N'Jugo de uva.',N'Nescafé',32,0,71,4.16,N'/imagenes/jugo-de-uva-1-l.png');
SET @p118=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p118,N'Marca',N'Nescafé',1),
(@p118,N'Contenido',N'1 L',2),
(@p118,N'País de origen',N'México',3),
(@p118,N'Sabor',N'Uva',4),
(@p118,N'Conservación',N'Refrigerar al abrir',5),
(@p118,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p119 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Té helado de durazno 600 ml',N'Té helado sabor durazno.',N'Bonafont',19,10,92,4.36,N'/imagenes/te-helado-de-durazno-600-ml.png');
SET @p119=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p119,N'Marca',N'Bonafont',1),
(@p119,N'Contenido',N'600 ml',2),
(@p119,N'País de origen',N'México',3),
(@p119,N'Sabor',N'Durazno',4),
(@p119,N'Conservación',N'Lugar fresco',5),
(@p119,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p120 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Bebidas y jugos'),N'Bebida isotónica 600 ml',N'Bebida hidratante.',N'Del Valle',21,0,72,4.36,N'/imagenes/bebida-isotonica-600-ml.png');
SET @p120=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p120,N'Marca',N'Del Valle',1),
(@p120,N'Contenido',N'600 ml',2),
(@p120,N'País de origen',N'México',3),
(@p120,N'Sabor',N'Naranja',4),
(@p120,N'Conservación',N'Lugar fresco',5),
(@p120,N'Caducidad aproximada',N'9 meses',6);
DECLARE @p121 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Arroz 1 kg',N'Arroz pulido grado 1.',N'Verde Valle',28,5,79,4.84,N'/imagenes/arroz-1-kg.png');
SET @p121=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p121,N'Marca',N'Verde Valle',1),
(@p121,N'Contenido',N'1 kg',2),
(@p121,N'País de origen',N'México',3),
(@p121,N'Tipo',N'Pulido',4),
(@p121,N'Conservación',N'Lugar seco',5),
(@p121,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p122 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Frijol negro 1 kg',N'Frijol negro seleccionado.',N'Zulka',36,10,48,4.82,N'/imagenes/frijol-negro-1-kg.png');
SET @p122=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p122,N'Marca',N'Zulka',1),
(@p122,N'Contenido',N'1 kg',2),
(@p122,N'País de origen',N'México',3),
(@p122,N'Tipo',N'Negro',4),
(@p122,N'Conservación',N'Lugar seco',5),
(@p122,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p123 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Azúcar estándar 1 kg',N'Azúcar estándar.',N'Capullo',27,0,72,3.95,N'/imagenes/azucar-estandar-1-kg.png');
SET @p123=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p123,N'Marca',N'Capullo',1),
(@p123,N'Contenido',N'1 kg',2),
(@p123,N'País de origen',N'México',3),
(@p123,N'Tipo',N'Estándar',4),
(@p123,N'Conservación',N'Lugar seco',5),
(@p123,N'Caducidad aproximada',N'36 meses',6);
DECLARE @p124 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Aceite vegetal 900 ml',N'Aceite vegetal comestible.',N'La Merced',39,0,65,4.29,N'/imagenes/aceite-vegetal-900-ml.png');
SET @p124=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p124,N'Marca',N'La Merced',1),
(@p124,N'Contenido',N'900 ml',2),
(@p124,N'País de origen',N'México',3),
(@p124,N'Tipo',N'Vegetal',4),
(@p124,N'Conservación',N'Lugar fresco',5),
(@p124,N'Caducidad aproximada',N'18 meses',6);
DECLARE @p125 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Sal de mesa 1 kg',N'Sal yodada.',N'Gamesa',12,0,100,4.06,N'/imagenes/sal-de-mesa-1-kg.png');
SET @p125=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p125,N'Marca',N'Gamesa',1),
(@p125,N'Contenido',N'1 kg',2),
(@p125,N'País de origen',N'México',3),
(@p125,N'Tipo',N'Yodada',4),
(@p125,N'Conservación',N'Lugar seco',5),
(@p125,N'Caducidad aproximada',N'60 meses',6);
DECLARE @p126 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Harina de trigo 1 kg',N'Harina de trigo.',N'Verde Valle',24,0,42,4.54,N'/imagenes/harina-de-trigo-1-kg.png');
SET @p126=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p126,N'Marca',N'Verde Valle',1),
(@p126,N'Contenido',N'1 kg',2),
(@p126,N'País de origen',N'México',3),
(@p126,N'Uso',N'Repostería',4),
(@p126,N'Conservación',N'Lugar seco',5),
(@p126,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p127 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Huevo blanco 18 piezas',N'Huevo fresco blanco.',N'Zulka',58,0,114,3.97,N'/imagenes/huevo-blanco-18-piezas.png');
SET @p127=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p127,N'Marca',N'Zulka',1),
(@p127,N'Contenido',N'18 piezas',2),
(@p127,N'País de origen',N'México',3),
(@p127,N'Tamaño',N'Mediano',4),
(@p127,N'Conservación',N'Lugar fresco',5),
(@p127,N'Caducidad aproximada',N'25 días',6);
DECLARE @p128 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Avena en hojuelas 400 g',N'Avena en hojuelas.',N'Capullo',22,0,33,4.08,N'/imagenes/avena-en-hojuelas-400-g.png');
SET @p128=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p128,N'Marca',N'Capullo',1),
(@p128,N'Contenido',N'400 g',2),
(@p128,N'País de origen',N'México',3),
(@p128,N'Tipo',N'Hojuelas',4),
(@p128,N'Conservación',N'Lugar seco',5),
(@p128,N'Caducidad aproximada',N'12 meses',6);
DECLARE @p129 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Lentejas 500 g',N'Lentejas secas seleccionadas.',N'La Merced',24,0,74,4.04,N'/imagenes/lentejas-500-g.png');
SET @p129=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p129,N'Marca',N'La Merced',1),
(@p129,N'Contenido',N'500 g',2),
(@p129,N'País de origen',N'México',3),
(@p129,N'Tipo',N'Seca',4),
(@p129,N'Conservación',N'Lugar seco',5),
(@p129,N'Caducidad aproximada',N'24 meses',6);
DECLARE @p130 INT;
INSERT INTO dbo.Productos (CategoriaId,Nombre,Descripcion,Marca,Precio,Descuento,Existencias,Calificacion,ImagenUrl)
VALUES ((SELECT Id FROM dbo.Categorias WHERE Nombre=N'Abarrotes básicos'),N'Garbanzo 500 g',N'Garbanzo seco.',N'Gamesa',32,0,65,4.77,N'/imagenes/garbanzo-500-g.png');
SET @p130=SCOPE_IDENTITY();
INSERT INTO dbo.ProductoEspecificaciones (ProductoId,Nombre,Valor,Orden) VALUES
(@p130,N'Marca',N'Gamesa',1),
(@p130,N'Contenido',N'500 g',2),
(@p130,N'País de origen',N'México',3),
(@p130,N'Tipo',N'Seco',4),
(@p130,N'Conservación',N'Lugar seco',5),
(@p130,N'Caducidad aproximada',N'24 meses',6);
END
GO
PRINT N'Catalogo cargado: 13 categorias y 130 productos.';
GO
