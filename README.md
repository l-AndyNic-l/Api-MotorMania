# API MotorMania - Servicio de Proveedores

API REST desarrollada con **Java 21**, **Spring Boot** y **Spring Data JPA** para administrar proveedores y los productos asociados a ellos dentro del proyecto MotorMania.

El proyecto está organizado como un servicio independiente llamado `proveedores-service`.

## Tecnologías utilizadas

- Java 21
- Spring Boot 4.2.0
- Spring Web MVC
- Spring Data JPA / Hibernate
- MySQL
- Flyway para la administración de migraciones y datos iniciales
- Springdoc OpenAPI para la documentación de la API
- Spring Cloud Netflix Eureka Client (dependencia incluida; el cliente está deshabilitado en la configuración actual)
- Maven

## Funcionalidades

### Gestión de proveedores

La API permite:

- Listar todos los proveedores.
- Obtener un proveedor mediante su ID.
- Registrar un proveedor.
- Actualizar los datos de un proveedor.
- Eliminar un proveedor.

Los datos de un proveedor son:

| Campo | Descripción |
|---|---|
| `id` | Identificador autoincremental. |
| `nombreComercial` | Nombre comercial del proveedor. |
| `correo` | Correo electrónico del proveedor. |
| `telefono` | Número de contacto. |
| `estado` | Estado del proveedor. |

### Gestión de productos

La API permite:

- Listar todos los productos.
- Listar los productos asociados a un proveedor.
- Obtener un producto mediante su ID.
- Registrar un producto.
- Actualizar un producto.
- Eliminar un producto.

Los datos de un producto son:

| Campo | Descripción |
|---|---|
| `id` | Identificador autoincremental. |
| `img` | URL de la imagen del producto. |
| `nombre` | Nombre del producto. |
| `categoria` | Categoría a la que pertenece. |
| `precio` | Precio del producto. |
| `idProveedor` | Identificador del proveedor asociado. |

## Requisitos previos

Antes de ejecutar el proyecto, se necesita:

- JDK 21.
- MySQL Server.
- Un cliente para probar servicios REST, como Postman (opcional).
- Conexión a Internet la primera vez que se utilice Maven Wrapper, para descargar Maven y las dependencias.

## Configuración de la base de datos

El servicio utiliza una base de datos MySQL llamada `bd_proveedores`.

La configuración actual se encuentra en:

`src/main/resources/application.properties`

Valores configurados:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/bd_proveedores?createDatabaseIfNotExist=true
spring.datasource.username=root
spring.datasource.password=
```

Ajusta `spring.datasource.username` y `spring.datasource.password` según las credenciales de tu instalación de MySQL.

La opción `createDatabaseIfNotExist=true` permite crear la base de datos si todavía no existe, siempre que el usuario de MySQL tenga permisos para hacerlo.

### Migraciones

Flyway administra la estructura y los datos iniciales mediante los scripts ubicados en:

`src/main/resources/db/migration/`

- `V1__create_tables.sql`: creación de las tablas.
- `V2__data_tables.sql`: inserción de datos iniciales.

Hibernate está configurado con `spring.jpa.hibernate.ddl-auto=validate`, por lo que valida que las entidades coincidan con la estructura existente, sin generar las tablas automáticamente.

## Ejecución del proyecto

1. Clona o descarga este repositorio.
2. Abre el proyecto `proveedores-service` en tu IDE.
3. Inicia MySQL y verifica las credenciales configuradas.
4. Ejecuta la aplicación.

Desde una terminal, ubicada dentro de la carpeta `proveedores-service`, puedes utilizar Maven Wrapper:

**Windows**
```bash
mvnw.cmd spring-boot:run
```

**Linux / macOS**
```bash
./mvnw spring-boot:run
```

El servicio se ejecuta en:

`http://localhost:8090`

## Endpoints REST

La URL base del servicio es `http://localhost:8090`.

### Proveedores

| Método | Endpoint | Descripción | Respuesta habitual |
|---|---|---|---|
| GET | `/api/v1/proveedores` | Lista todos los proveedores. | `200 OK` |
| GET | `/api/v1/proveedores/{id}` | Obtiene un proveedor por ID. | `200 OK` |
| POST | `/api/v1/proveedores` | Registra un proveedor. | `201 Created` |
| PUT | `/api/v1/proveedores/{id}` | Actualiza un proveedor. | `200 OK` |
| DELETE | `/api/v1/proveedores/{id}` | Elimina un proveedor. | `204 No Content` |

Ejemplo de cuerpo JSON para registrar un proveedor:

```json
{
  "nombreComercial": "Repuestos Motor Chile",
  "correo": "contacto@repuestosmotor.cl",
  "telefono": "+56912345678",
  "estado": "Activo"
}
```

### Productos

| Método | Endpoint | Descripción | Respuesta habitual |
|---|---|---|---|
| GET | `/api/v1/productos` | Lista todos los productos. | `200 OK` |
| GET | `/api/v1/productos/{id}` | Obtiene un producto por ID. | `200 OK` |
| GET | `/api/v1/productos/proveedor/{id}` | Lista los productos de un proveedor. | `200 OK` |
| POST | `/api/v1/productos` | Registra un producto. | `201 Created` |
| PUT | `/api/v1/productos/{id}` | Actualiza un producto. | `200 OK` |
| DELETE | `/api/v1/productos/{id}` | Elimina un producto. | `204 No Content` |

Ejemplo de cuerpo JSON para registrar un producto:

```json
{
  "img": "https://ejemplo.cl/imagen-producto.jpg",
  "nombre": "Filtro de aceite",
  "categoria": "Filtros",
  "precio": 8500,
  "idProveedor": 1
}
```

## Documentación OpenAPI / Swagger

El proyecto incluye Springdoc OpenAPI. Con el servicio en ejecución, la interfaz de Swagger UI normalmente está disponible en:

`http://localhost:8090/swagger-ui/index.html`

La especificación OpenAPI se puede consultar en:

`http://localhost:8090/v3/api-docs`

## Validaciones

Los modelos utilizan validaciones de Jakarta Validation:

- En `Proveedor`, `nombreComercial` y `estado` son obligatorios.
- En `Proveedor`, `correo`, cuando se informa, debe tener formato de correo válido.
- En `Producto`, `img`, `nombre`, `categoria` e `idProveedor` son obligatorios.
- En `Producto`, el precio no puede ser negativo.

Los controladores aplican estas validaciones al recibir los cuerpos de las solicitudes de creación y actualización.

## Pruebas

El proyecto contiene una prueba de contexto de Spring Boot (`contextLoads`) en:

`src/test/java/com/example/proveedores_service/ProveedoresServiceApplicationTests.java`

Para ejecutar las pruebas:

**Windows**
```bash
mvnw.cmd test
```

**Linux / macOS**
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

## Consideraciones

- El puerto configurado para este servicio es `8090`.
- El nombre de aplicación registrado en Spring es `proveedores-service`.
- Eureka está deshabilitado actualmente mediante `eureka.client.enabled=false`.
- Los controladores tienen configurado `@CrossOrigin(origins = "*")`.
- El código actual no incorpora autenticación ni autorización en estos endpoints.
- Los métodos de búsqueda y actualización pueden devolver `null` cuando el registro solicitado no existe; por ello, la respuesta para IDs inexistentes depende del manejo de esa situación en la aplicación.

---

**MotorMania - API de Proveedores y Productos**
