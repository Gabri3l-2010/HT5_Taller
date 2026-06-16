# EduTech – Sistema de Venta de Libros

**Proyecto de Bimestre – Fase 2**

| Campo | Valor |
|---|---|
| Estudiante | Gabriel Chiu |
| Carnet | 2026118 |
| Correo | gchiu-2026118@kinal.edu.gt |
| Curso | Taller B2 – Base de Datos |
| Institución | Fundación Kinal |

---

## Estructura del proyecto

```
B2_PBF2_gabriel_chiu/
├── pom.xml                          ← configuración Maven
├── src/
│   ├── sql/
│   │   ├── script_ddl_gabriel_chiu.sql                        ← tablas y relaciones
│   │   └── script_dml_sp_vistas_triggers_gabriel_chiu.sql     ← datos + SP + vistas + triggers
│   └── main/java/com/edutech/
│       ├── db/
│       │   └── Conexion.java        ← singleton JDBC
│       ├── modelo/
│       │   ├── Libro.java
│       │   └── Cliente.java
│       ├── dao/
│       │   ├── LibroDAO.java
│       │   └── ClienteDAO.java
│       └── vista/
│           └── VentanaPrincipal.java ← interfaz Swing
```

---

## Requisitos

- Java 17+
- Maven 3.8+
- MySQL 8.0+
- VS Code con extensiones: **Extension Pack for Java** y **Maven for Java**

---

## Pasos para ejecutar

### 1. Preparar la base de datos en MySQL Workbench

Ejecuta los scripts en este orden:

```sql
-- Primero:
source script_ddl_gabriel_chiu.sql

-- Segundo:
source script_dml_sp_vistas_triggers_gabriel_chiu.sql
```

### 2. Configurar la contraseña MySQL

Abre `src/main/java/com/edutech/db/Conexion.java` y ajusta:

```java
private static final String PASS = "";  // pon tu contraseña aquí
```

### 3. Ejecutar desde VS Code

```bash
# En la terminal de VS Code, dentro de la carpeta B2_PBF2_gabriel_chiu:
mvn compile
mvn exec:java
```

O desde el panel de Maven → EduTech → Plugins → exec → exec:java

---

## Base de datos: `edutech_db`

### Tablas
| Tabla | Descripción |
|---|---|
| `categoria` | Tipos de libro (novela, programación, etc.) |
| `editorial` | Casas editoriales |
| `autor` | Autores de libros |
| `libro` | Catálogo de libros |
| `libro_autor` | Relación N:M libro ↔ autor |
| `cliente` | Compradores |
| `empleado` | Personal de la tienda |
| `estado_pedido` | Estados del ciclo de un pedido |
| `pedido` | Cabecera del pedido |
| `detalle_pedido` | Líneas del pedido |
| `auditoria_precio` | Historial de cambios de precio |

### Stored Procedures
| SP | Acción |
|---|---|
| `sp_listar_libro()` | Lista catálogo con JOIN categoría/editorial |
| `sp_insertar_libro(...)` | Inserta libro con validaciones |
| `sp_actualizar_libro(...)` | Actualiza libro |
| `sp_eliminar_libro(...)` | Elimina si no tiene pedidos |
| `sp_listar_cliente()` | Lista clientes |
| `sp_insertar_cliente(...)` | Inserta cliente |
| `sp_actualizar_cliente(...)` | Actualiza cliente |
| `sp_eliminar_cliente(...)` | Elimina si no tiene pedidos |
| `sp_listar_pedido()` | Lista pedidos con JOINs |
| `sp_insertar_pedido(...)` | Crea pedido |
| `sp_actualizar_estado_pedido(...)` | Cambia estado |
| `sp_eliminar_pedido(...)` | Elimina pedido |
| `sp_libros_mas_vendidos(n)` | Consulta compleja 6 tablas + GROUP BY + HAVING |

### Vistas
| Vista | Tablas combinadas |
|---|---|
| `v_pedidos_entregados` | pedido, cliente, empleado, estado\_pedido, detalle\_pedido, libro |
| `v_catalogo_libros` | libro, categoria, editorial, libro\_autor, autor |
| `v_resumen_clientes` | cliente, pedido, estado\_pedido, detalle\_pedido, libro |

### Triggers
| Trigger | Tipo | Acción |
|---|---|---|
| `trg_before_insert_detalle_stock` | BEFORE INSERT | Verifica stock disponible |
| `trg_after_insert_detalle_actualizar_stock` | AFTER INSERT | Descuenta stock y recalcula total |
| `trg_before_update_precio_libro` | BEFORE UPDATE | Audita cambio de precio y valida positivo |

---

## Historial de commits

| # | Mensaje | Contenido |
|---|---|---|
| 000 | primer commit | .gitignore |
| 001 | DDL: creacion de tablas y relaciones | script_ddl |
| 002 | DML: datos de prueba | INSERTs |
| 003 | SP: stored procedures CRUD | sp_* |
| 004 | Vistas: tres vistas con JOINs | v_* |
| 005 | Consulta compleja en SP (puntos 7-8) | sp_libros_mas_vendidos |
| 006 | Triggers: stock, total y auditoria de precio | trg_* |
| 007 | Java: conexion JDBC y modelos | Conexion, Libro, Cliente |
| 008 | Java: DAOs con SP y SQL directo | LibroDAO, ClienteDAO |
| 009 | Java: interfaz grafica Swing | VentanaPrincipal |
