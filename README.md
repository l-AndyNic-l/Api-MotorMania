# MotorMania – API de Proveedores y Productos

## Información del proyecto

**Nombre del proyecto:** MotorMania  
**Servicio:** `proveedores-service`  
**Integrantes:**
- Adrián Galo López Ortega
- Ignacia Antonia Vásquez Erices

API REST desarrollada con **Java 21**, **Spring Boot** y **Spring Data JPA**, cuyo propósito es administrar los proveedores y los productos asociados a ellos dentro del ecosistema MotorMania.

Este servicio funciona de manera independiente y expone endpoints HTTP para que otros componentes, como la aplicación móvil Android, puedan consultar y gestionar la información de proveedores y productos.

## 1. Descripción de las funcionalidades

### 1.1. Gestión de proveedores

La API permite realizar operaciones CRUD (crear, consultar, actualizar y eliminar) sobre los proveedores:

- Listar todos los proveedores registrados.
- Consultar un proveedor específico mediante su identificador.
- Registrar nuevos proveedores.
- Actualizar la información de un proveedor existente.
- Eliminar proveedores.

Los datos administrados para cada proveedor son:

| Campo | Descripción |
|---|---|
| `id` | Identificador autoincremental del proveedor. |
| `nombreComercial` | Nombre comercial del proveedor. |
| `correo` | Correo electrónico de contacto. |
| `telefono` | Número telefónico de contacto. |
| `estado` | Estado del proveedor. |

### 1.2. Gestión de productos

La API también permite administrar los productos asociados a los proveedores:

- Listar todos los productos registrados.
- Consultar un producto mediante su identificador.
- Listar los productos asociados a un proveedor específico.
- Registrar nuevos productos.
- Actualizar la información de productos existentes.
- Eliminar productos.

Los datos administrados para cada producto son:

| Campo | Descripción |
|---|---|
| `id` | Identificador autoincremental del producto. |
| `img` | URL de la imagen del producto. |
| `nombre` | Nombre del producto. |
| `categoria` | Categoría a la que pertenece. |
| `precio` | Precio del producto. |
| `idProveedor` | Identificador del proveedor asociado. |

### 1.3. Persistencia y validación de datos

- MySQL almacena la información de proveedores y productos.
- Spring Data JPA e Hibernate gestionan la persistencia y el acceso a los datos.
- Flyway administra la creación de tablas y la carga de datos iniciales mediante migraciones SQL.
- Jakarta Validation verifica los datos recibidos en las solicitudes de creación y actualización.
- Springdoc OpenAPI proporciona documentación interactiva de los endpoints mediante Swagger UI.

## 2. Endpoints utilizados

### 2.1. Microservicio propio: Proveedores y Productos

El proyecto implementa el microservicio `proveedores-service`, disponible localmente en:

`http://localhost:8090`

La ruta base de los proveedores es `/api/v1/proveedores` y la de los productos es `/api/v1/productos`.

#### Proveedores

| Método HTTP | Endpoint | Descripción |
|---|---|---|
| GET | `/api/v1/proveedores` | Obtiene todos los proveedores. |
| GET | `/api/v1/proveedores/{id}` | Obtiene un proveedor por su ID. |
| POST | `/api/v1/proveedores` | Registra un nuevo proveedor. |
| PUT | `/api/v1/proveedores/{id}` | Actualiza un proveedor existente. |
| DELETE | `/api/v1/proveedores/{id}` | Elimina un proveedor. |

Ejemplo de solicitud `POST /api/v1/proveedores`:

```json
{
  "nombreComercial": "Repuestos Motor Chile",
  "correo": "contacto@repuestosmotor.cl",
  "telefono": "+56912345678",
  "estado": "Activo"
}
```

#### Productos

| Método HTTP | Endpoint | Descripción |
|---|---|---|
| GET | `/api/v1/productos` | Obtiene todos los productos. |
| GET | `/api/v1/productos/{id}` | Obtiene un producto por su ID. |
| GET | `/api/v1/productos/proveedor/{id}` | Obtiene los productos asociados a un proveedor. |
| POST | `/api/v1/productos` | Registra un nuevo producto. |
| PUT | `/api/v1/productos/{id}` | Actualiza un producto existente. |
| DELETE | `/api/v1/productos/{id}` | Elimina un producto. |

Ejemplo de solicitud `POST /api/v1/productos`:

```json
{
  "img": "https://ejemplo.cl/imagen-producto.jpg",
  "nombre": "Filtro de aceite",
  "categoria": "Filtros",
  "precio": 8500,
  "idProveedor": 1
}
```

> Los ejemplos muestran la estructura de los cuerpos JSON esperados. Los identificadores y los datos deben corresponder a registros válidos en la base de datos.

### 2.2. API externas

En el código de este repositorio no se identifican integraciones mediante solicitudes HTTP hacia APIs externas. El servicio expone su propia API REST y utiliza MySQL como sistema de almacenamiento.

Swagger UI y OpenAPI se utilizan para documentar y probar los endpoints del propio servicio; no corresponden a una API externa de negocio.

### 2.3. Documentación OpenAPI / Swagger

Con el servicio iniciado, la documentación está disponible en:

- **Swagger UI:** `http://localhost:8090/swagger-ui/index.html`
- **Especificación OpenAPI:** `http://localhost:8090/v3/api-docs`

Desde Swagger UI es posible revisar los endpoints y ejecutar solicitudes de prueba.

## 3. Configuración y ejecución del proyecto

### 3.1. Requisitos previos

Antes de ejecutar el servicio, se necesita:

- JDK 21.
- MySQL Server.
- Un IDE compatible con proyectos Java, como IntelliJ IDEA, Eclipse o Spring Tool Suite (opcional).
- Maven Wrapper, incluido en el repositorio.
- Conexión a Internet para descargar Maven y las dependencias durante la primera ejecución.
- Postman o Swagger UI para probar los endpoints (opcional).

### 3.2. Obtener el proyecto

Clona el repositorio:

```bash
git clone https://github.com/USUARIO/REPOSITORIO.git
```

> Reemplaza la dirección anterior por la URL real del repositorio si es diferente.

Abre el proyecto y ubica la carpeta `proveedores-service`. Esta carpeta contiene el archivo `pom.xml` y los scripts Maven Wrapper.

### 3.3. Configurar la base de datos MySQL

El servicio utiliza una base de datos llamada `bd_proveedores`.

La configuración se encuentra en:

`proveedores-service/src/main/resources/application.properties`

Configuración actual:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/bd_proveedores?createDatabaseIfNotExist=true
spring.datasource.username=root
spring.datasource.password=
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
```

Ajusta el usuario y la contraseña según la configuración de tu instalación de MySQL. Por ejemplo:

```properties
spring.datasource.username=tu_usuario
spring.datasource.password=tu_contraseña
```

La opción `createDatabaseIfNotExist=true` permite crear la base de datos si todavía no existe, siempre que el usuario configurado tenga los permisos necesarios.

### 3.4. Migraciones de base de datos con Flyway

Flyway administra la estructura y los datos iniciales de la base de datos. Los archivos se encuentran en:

`src/main/resources/db/migration/`

| Archivo | Función |
|---|---|
| `V1__create_tables.sql` | Crea las tablas necesarias para el servicio. |
| `V2__data_tables.sql` | Inserta datos iniciales. |

La propiedad `spring.jpa.hibernate.ddl-auto=validate` indica que Hibernate valida la correspondencia entre las entidades y las tablas existentes, sin crear ni modificar automáticamente la estructura.

Al iniciar la aplicación, Flyway ejecuta las migraciones pendientes.

### 3.5. Ejecutar el microservicio

1. Inicia el servidor MySQL.
2. Verifica las credenciales en `application.properties`.
3. Abre una terminal dentro de la carpeta `proveedores-service`.
4. Ejecuta la aplicación con Maven Wrapper.

**Windows:**

```bash
mvnw.cmd spring-boot:run
```

**Linux / macOS:**

```bash
./mvnw spring-boot:run
```

Cuando la aplicación se inicie correctamente, el servicio estará disponible en:

`http://localhost:8090`

### 3.6. Conexión desde la aplicación Android

Si la aplicación Android consume este servicio, debes configurar la URL base de Retrofit según el entorno:

- **Emulador estándar de Android Studio:** utiliza `http://10.0.2.2:8090/` para acceder al servidor que se ejecuta en el computador anfitrión.
- **Dispositivo Android físico:** utiliza la dirección IP local del computador donde se ejecuta el servicio. Ambos dispositivos deben estar conectados a la misma red.
- **Ejecución local en el computador:** utiliza `http://localhost:8090/`.

La URL base debe coincidir con la configuración de Retrofit de la aplicación móvil y conservar las rutas `/api/v1/` correspondientes.

## Tecnologías utilizadas

| Tecnología | Uso |
|---|---|
| Java 21 | Lenguaje principal. |
| Spring Boot 4.2.0 | Framework para desarrollar y ejecutar el servicio. |
| Spring Web MVC | Implementación de los controladores REST. |
| Spring Data JPA | Acceso y persistencia de datos. |
| Hibernate | Implementación ORM y validación del esquema. |
| MySQL | Base de datos relacional. |
| Flyway | Control de versiones y ejecución de migraciones SQL. |
| Jakarta Validation | Validación de los datos recibidos. |
| Springdoc OpenAPI | Documentación de la API y Swagger UI. |
| Spring Cloud Netflix Eureka Client | Dependencia incluida; el cliente está deshabilitado en la configuración actual. |
| Maven | Gestión de dependencias y compilación. |

## Validaciones

Los modelos utilizan Jakarta Validation:

- En `Proveedor`, `nombreComercial` y `estado` son obligatorios.
- En `Proveedor`, el correo, cuando se informa, debe tener un formato válido.
- En `Producto`, `img`, `nombre`, `categoria` e `idProveedor` son obligatorios.
- En `Producto`, el precio no puede ser negativo.

Los controladores aplican estas validaciones al recibir los cuerpos de las solicitudes de creación y actualización.

## Pruebas

El proyecto contiene una prueba de contexto de Spring Boot (`contextLoads`) en:

`src/test/java/com/example/proveedores_service/ProveedoresServiceApplicationTests.java`

Para ejecutar las pruebas:

**Windows:**

```bash
mvnw.cmd test
```

**Linux / macOS:**

```bash
./mvnw test
```

## Estructura del proyecto

```text
proveedores-service/
├── src/
│   ├── main/
│   │   ├── java/com/example/proveedores_service/
│   │   │   ├── controller/
│   │   │   │   ├── ProductoController.java
│   │   │   │   └── ProveedorController.java
│   │   │   ├── model/
│   │   │   │   ├── Producto.java
│   │   │   │   └── Proveedor.java
│   │   │   ├── repository/
│   │   │   │   ├── ProductosRepository.java
│   │   │   │   └── ProveedorRepository.java
│   │   │   ├── service/
│   │   │   │   ├── ProductoService.java
│   │   │   │   └── ProveedorService.java
│   │   │   └── ProveedoresServiceApplication.java
│   │   └── resources/
│   │       ├── db/migration/
│   │       │   ├── V1__create_tables.sql
│   │       │   └── V2__data_tables.sql
│   │       └── application.properties
│   └── test/
│       └── java/com/example/proveedores_service/
│           └── ProveedoresServiceApplicationTests.java
├── pom.xml
├── mvnw
└── mvnw.cmd
```

---

**MotorMania – API de Proveedores y Productos**  
**Integrantes:** Adrián López e Ignacia Vásquez
