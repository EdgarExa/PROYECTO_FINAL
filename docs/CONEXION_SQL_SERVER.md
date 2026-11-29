# Conexion con SQL Server (SSMS) paso a paso

Arquitectura: App Flutter -> HTTP/JSON -> API Node.js + Express (carpeta `backend/`) -> SQL Server.
La aplicacion movil nunca se conecta directo a la base de datos.

## 1. Preparar SQL Server

1. Abrir **SQL Server Configuration Manager**.
2. En *SQL Server Network Configuration > Protocols for MSSQLSERVER* (o SQLEXPRESS), habilitar **TCP/IP**.
3. Doble clic en TCP/IP > pestana *IP Addresses* > seccion **IPAll**: dejar *TCP Port* en `1433` y vaciar *TCP Dynamic Ports*.
4. En *SQL Server Services*, reiniciar el servicio **SQL Server**.
5. En SSMS: clic derecho al servidor > *Properties* > *Security* > elegir **SQL Server and Windows Authentication mode**. Aceptar y reiniciar el servicio otra vez.

## 2. Crear la base de datos

1. Abrir SSMS y conectarse al servidor.
2. *File > Open > File* y abrir `database/01_crear_base_de_datos.sql`. Pulsar **Execute** (F5).
   Crea la base `AbarrotesExpress`, 6 tablas y el inicio de sesion `abarrotes_app`.
3. Si ya habia cargado un catalogo anterior, abrir y ejecutar `database/03_reiniciar_catalogo.sql`.
4. Abrir y ejecutar `database/02_datos_iniciales.sql`. Mensaje esperado: *Catalogo cargado: 13 categorias y 130 productos.*

## 3. Verificar los datos

```sql
USE AbarrotesExpress;
SELECT COUNT(*) AS Categorias FROM dbo.Categorias;   -- 13
SELECT COUNT(*) AS Productos  FROM dbo.Productos;    -- 130
SELECT TOP 10 p.Nombre, c.Nombre AS Categoria, p.Precio
FROM dbo.Productos p JOIN dbo.Categorias c ON c.Id = p.CategoriaId;
SELECT * FROM dbo.ProductoEspecificaciones WHERE ProductoId = 1;
```

## 4. Configurar y levantar la API

```powershell
cd backend
copy .env.example .env
notepad .env        # revisar DB_SERVER, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD
npm install
npm start
```

Debe mostrar que la API escucha en el puerto 3000.

## 5. Probar la API

Abrir en el navegador `http://localhost:3000/api/salud`. Respuesta esperada:
`{"api":"ok","baseDeDatos":"AbarrotesExpress","productos":130}`

## 6. Ejecutar la aplicacion

- Emulador Android: usa `http://10.0.2.2:3000` automaticamente. `flutter run`
- Telefono real (misma red Wi-Fi): `flutter run --dart-define=API_URL=http://IP_DE_TU_PC:3000`
- En `android/app/src/main/AndroidManifest.xml` debe existir el permiso
  `android.permission.INTERNET` y en `<application>` el atributo `android:usesCleartextTraffic="true"`.

## Problemas comunes

| Sintoma | Causa | Solucion |
|---|---|---|
| `ECONNREFUSED` en la API | TCP/IP o puerto 1433 deshabilitado | Repetir paso 1 |
| `Login failed for user` | Modo de autenticacion solo Windows | Paso 1.5 y reiniciar servicio |
| App sin conexion en el emulador | API apagada o URL incorrecta | Verificar `npm start` y `/api/salud` |
