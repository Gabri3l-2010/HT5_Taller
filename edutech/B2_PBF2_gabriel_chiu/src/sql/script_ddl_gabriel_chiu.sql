-- ============================================================
--  EduTech – Sistema de Venta de Libros
--  Estudiante : Gabriel Chiu  |  Carnet: 2026118
--  Correo     : gchiu-2026118@kinal.edu.gt
--  Script     : DDL – Creación de base de datos y tablas
-- ============================================================

drop   database if exists     edutech_db;
create database if not exists edutech_db
    character set utf8mb4
    collate utf8mb4_unicode_ci;

use edutech_db;

-- Catálogo de categorías (novela, programación, historia, etc.)
create table categoria (
    id_categoria int         not null auto_increment,
    nombre       varchar(80) not null,
    descripcion  varchar(255),
    constraint pk_categoria primary key (id_categoria)
);

-- Editoriales publicadoras
create table editorial (
    id_editorial int          not null auto_increment,
    nombre       varchar(120) not null,
    pais         varchar(80)  not null,
    sitio_web    varchar(150),
    constraint pk_editorial primary key (id_editorial)
);

-- Autores de libros
create table autor (
    id_autor     int          not null auto_increment,
    nombre       varchar(120) not null,
    nacionalidad varchar(80),
    biografia    text,
    constraint pk_autor primary key (id_autor)
);

-- Catálogo de libros
create table libro (
    id_libro         int           not null auto_increment,
    titulo           varchar(200)  not null,
    isbn             varchar(20)   not null,
    id_categoria     int           not null,
    id_editorial     int           not null,
    precio           decimal(10,2) not null,
    stock            int           not null default 0,
    anio_publicacion year,
    constraint pk_libro   primary key (id_libro),
    constraint uq_isbn    unique      (isbn),
    constraint ck_precio  check       (precio > 0),
    constraint ck_stock   check       (stock  >= 0),
    constraint fk_lib_cat foreign key (id_categoria)
        references categoria (id_categoria) on delete restrict on update cascade,
    constraint fk_lib_edi foreign key (id_editorial)
        references editorial (id_editorial) on delete restrict on update cascade
);

-- Relación N:M libro ↔ autor
create table libro_autor (
    id_libro int not null,
    id_autor int not null,
    constraint pk_libro_autor primary key (id_libro, id_autor),
    constraint fk_la_libro    foreign key (id_libro)
        references libro (id_libro) on delete cascade  on update cascade,
    constraint fk_la_autor    foreign key (id_autor)
        references autor (id_autor) on delete restrict on update cascade
);

-- Clientes de la tienda
create table cliente (
    id_cliente     int          not null auto_increment,
    nombre         varchar(120) not null,
    correo         varchar(150) not null,
    telefono       varchar(20),
    direccion      varchar(255),
    fecha_registro date         not null default (current_date),
    constraint pk_cliente primary key (id_cliente),
    constraint uq_correo  unique      (correo)
);

-- Empleados (vendedores, gerentes, etc.)
create table empleado (
    id_empleado varchar(10)  not null,
    nombre      varchar(120) not null,
    puesto      varchar(80)  not null,
    correo      varchar(150),
    constraint pk_empleado primary key (id_empleado)
);

-- Catálogo de estados de pedido
create table estado_pedido (
    id_estado   int         not null auto_increment,
    descripcion varchar(50) not null,
    constraint pk_estado_pedido primary key (id_estado)
);

-- Cabecera del pedido
create table pedido (
    id_pedido    int           not null auto_increment,
    id_cliente   int           not null,
    id_empleado  varchar(10)   not null,
    id_estado    int           not null,
    fecha_pedido datetime      not null default current_timestamp,
    total        decimal(12,2) not null default 0.00,
    constraint pk_pedido  primary key (id_pedido),
    constraint fk_ped_cli foreign key (id_cliente)
        references cliente       (id_cliente)  on delete restrict on update cascade,
    constraint fk_ped_emp foreign key (id_empleado)
        references empleado      (id_empleado) on delete restrict on update cascade,
    constraint fk_ped_est foreign key (id_estado)
        references estado_pedido (id_estado)   on delete restrict on update cascade
);

-- Líneas del pedido
create table detalle_pedido (
    id_detalle      int           not null auto_increment,
    id_pedido       int           not null,
    id_libro        int           not null,
    cantidad        int           not null,
    precio_unitario decimal(10,2) not null,
    subtotal        decimal(12,2) not null,
    constraint pk_detalle  primary key (id_detalle),
    constraint ck_cantidad check       (cantidad > 0),
    constraint fk_det_ped  foreign key (id_pedido)
        references pedido (id_pedido) on delete cascade  on update cascade,
    constraint fk_det_lib  foreign key (id_libro)
        references libro  (id_libro)  on delete restrict on update cascade
);

-- Tabla de auditoría para cambios de precio (usada por trigger)
create table auditoria_precio (
    id_auditoria    int           not null auto_increment,
    id_libro        int           not null,
    precio_anterior decimal(10,2) not null,
    precio_nuevo    decimal(10,2) not null,
    id_empleado     varchar(10),
    fecha_cambio    datetime      not null default current_timestamp,
    constraint pk_auditoria primary key (id_auditoria)
);
