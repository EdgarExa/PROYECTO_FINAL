# PROYECTO_FINAL - Abarrotes Express

Aplicación móvil (Abarrotes Express) para una tienda de abarrotes, desarrollada con Flutter y probada en emuladores Android. Permite iniciar sesión, consultar el catálogo de productos, buscar y filtrar, armar un carrito de compras y confirmar un pedido.

## Funcionalidades

- Registro de cuentas e inicio de sesión con correo y contraseña (la contraseña se guarda con hash bcrypt en SQL Server).
- Sesión persistente: al abrir la app se valida el token guardado (`GET /api/auth/me`).
- Catálogo de abarrotes en español con búsqueda, filtros por categoría y ordenamiento.
- Detalle de producto con especificaciones (contenido, marca, origen, conservación, caducidad) y selector de cantidad.
- Carrito con persistencia local, descuentos y total.
- Pedidos guardados en SQL Server: descuentan existencias, generan folio y aparecen en el historial "Mis pedidos".
- Perfil de usuario y cierre de sesión.
- Diseño responsivo: en teléfono usa barra de navegación inferior y catálogo de 2 columnas; en laptop o tableta ocupa más pantalla, muestra más columnas y un menú lateral.
- Manejo de errores: sin conexión, tiempo agotado, credenciales inválidas, correo repetido, existencias insuficientes y sesión expirada.

## Arquitectura

```
App Flutter  --HTTP/JSON-->  API Node.js + Express (backend/)  -->  SQL Server (SSMS)
```

La app nunca se conecta directo a la base de datos: lo hace la API, que valida los datos, protege las rutas con token JWT y usa consultas parametrizadas.

## Diseño responsivo

La app se adapta al ancho de la pantalla con `LayoutBuilder`:

| Ancho disponible | Navegación | Catálogo |
|---|---|---|
| Menos de 720 px (teléfono) | Barra inferior (`NavigationBar`) | 2 columnas |
| 720 px o más (tableta, laptop) | Menú lateral (`NavigationRail`) | 3 a 6 columnas |

La app ocupa como máximo 1200 px y el contenido de detalle, carrito, perfil y pedidos se limita a 720 px con el widget `AnchoLegible` para que no se estire. Los valores están en `lib/core/constants.dart`.

## Tecnologías y librerías

| Parte | Librería | Uso |
|---|---|---|
| App | `provider` | Manejo de estado (autenticación, catálogo, carrito y pedidos) |
| App | `http` | Consumo de la API REST |
| App | `shared_preferences` | Persistencia local de sesión y carrito |
| App | `intl` | Formato de moneda en pesos mexicanos y de fechas |
| API | `express` | Servidor y rutas HTTP |
| API | `mssql` | Conexión con SQL Server |
| API | `bcryptjs` | Hash de contraseñas |
| API | `jsonwebtoken` | Tokens de sesión (JWT) |
| API | `cors`, `dotenv` | Acceso desde la app web y variables de entorno |

## Requisitos

- Flutter 3.22 o superior (Dart 3.3 o superior)
- Node.js 18 o superior
- SQL Server (Express o Developer) y SQL Server Management Studio
- Un dispositivo para probar: Chrome, teléfono Android o emulador

## Puesta en marcha

1. **Base de datos:** ejecutar en SSMS `database/01_crear_base_de_datos.sql` y después `database/02_datos_iniciales.sql`.
2. **API:** en `backend/`, copiar `.env.example` como `.env`, ajustar los datos de SQL Server y ejecutar `npm install` y `npm start`.
3. **App:** en la raíz del proyecto, `flutter pub get` y `flutter run`.

La guía completa, con la configuración de SQL Server, el teléfono real y los problemas comunes, está en [docs/CONEXION_SQL_SERVER.md](docs/CONEXION_SQL_SERVER.md).

Si el repositorio no incluye las carpetas `android/` e `ios/`, genéralas con:

```bash
flutter create . --org mx.edu.proyectofinal --project-name proyecto_final
```

## Estructura del proyecto

```
lib/                          App Flutter
  main.dart                   Punto de entrada, providers y AuthGate
  core/                       Constantes, tema, formateadores y estilos por categoría
  models/                     Product, AppUser, CartItem, Pedido, AuthSession
  services/                   ApiService, StorageService, ApiException
  providers/                  AuthProvider, ProductProvider, CartProvider, OrdersProvider
  screens/                    Splash, login, registro, catálogo, detalle, carrito, pedidos y perfil
  widgets/                    Componentes reutilizables
backend/                      API Node.js (Express + mssql)
database/                     Scripts SQL de la base de datos
test/                         Pruebas unitarias
docs/                         Guías, colección de Postman y diseño de Figma
```

## Endpoints de la API

| Método | Ruta | Descripción | Requiere token |
|---|---|---|---|
| GET | `/api/salud` | Estado de la API y de la base de datos | No |
| POST | `/api/auth/registro` | Crear cuenta | No |
| POST | `/api/auth/login` | Iniciar sesión | No |
| GET | `/api/auth/me` | Datos del usuario | Sí |
| GET | `/api/categorias` | Categorías | No |
| GET | `/api/productos` | Catálogo (admite `?q=` y `?categoria=`) | No |
| GET | `/api/productos/:id` | Detalle con especificaciones | No |
| POST | `/api/pedidos` | Registrar un pedido | Sí |
| GET | `/api/pedidos` | Historial de pedidos | Sí |

## Pruebas de la API con Postman

En `docs/postman/` está la colección `PROYECTO_FINAL.postman_collection.json`. Se importa en Postman, se ejecuta primero la petición de login (guarda el token en una variable) y después las demás.

## Diseño en Figma

En `docs/figma/` están las pantallas diseñadas (SVG editables y vista previa en PNG). Los SVG se pueden arrastrar directamente a un archivo de Figma.

## Pruebas y análisis

```bash
flutter analyze
flutter test
```

## Documentación del código

Las clases y métodos públicos se documentan con comentarios `///`. Para generar la documentación HTML:

```bash
dart doc .
```

## Trabajo colaborativo

El flujo de ramas, convenciones de commits y revisión de código está descrito en [docs/GITHUB.md](docs/GITHUB.md).

## Autores

| Nombre | Número de control |
|---|---|
| Edgar Axel Sandoval Hernández | 22620093 |
| Diego Adair Nicolas Mendoza | 23620215 |

## Licencia

Proyecto académico. Uso educativo.
