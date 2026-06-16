-- ============================================================
--  EduTech – Sistema de Venta de Libros
--  Estudiante : Gabriel Chiu  |  Carnet: 2026118
--  Correo     : gchiu-2026118@kinal.edu.gt
--  Script     : DML + SP + Vistas + Triggers (Fase 2)
--  Ejecutar DESPUÉS de script_ddl_gabriel_chiu.sql
-- ============================================================

use edutech_db;

-- ============================================================
--  SECCIÓN 1 – DML: DATOS DE PRUEBA
-- ============================================================

insert into categoria (nombre, descripcion) values
('Ciencia Ficción', 'Narrativa especulativa sobre tecnología y futuro'),
('Historia',        'Libros sobre eventos y personajes históricos'),
('Programación',    'Manuales y guías de desarrollo de software'),
('Novela',          'Obras de ficción literaria'),
('Autoayuda',       'Libros de crecimiento personal y motivación'),
('Ciencias',        'Textos científicos y divulgativos'),
('Filosofía',       'Reflexiones sobre la existencia y el pensamiento'),
('Economía',        'Libros sobre finanzas, mercados y gestión'),
('Infantil',        'Literatura para niños y jóvenes'),
('Biografía',       'Vida de personajes destacados');

insert into editorial (nombre, pais, sitio_web) values
('Alfaguara',        'España',   'www.alfaguara.com'),
('Anaya',            'España',   'www.anayamultimedia.es'),
('O\'Reilly Media',  'EE.UU.',   'www.oreilly.com'),
('Planeta',          'España',   'www.planetadelibros.com'),
('Fondo de Cultura', 'México',   'www.fondodeculturaeconomica.com'),
('Norma',            'Colombia', 'www.norma.com'),
('Random House',     'EE.UU.',   'www.randomhousebooks.com'),
('Edelvives',        'España',   'www.edelvives.com'),
('Ariel',            'España',   'www.ariel.es'),
('Pearson',          'EE.UU.',   'www.pearson.com');

insert into autor (nombre, nacionalidad, biografia) values
('Gabriel García Márquez', 'Colombiana',     'Premio Nobel de Literatura 1982'),
('George Orwell',          'Británica',      'Autor de 1984 y Rebelión en la Granja'),
('Robert C. Martin',       'Estadounidense', 'Conocido como Uncle Bob, experto en software'),
('Yuval Noah Harari',      'Israelí',        'Historiador y autor de Sapiens'),
('Isabel Allende',         'Chilena',        'Una de las escritoras más leídas en español'),
('Stephen Hawking',        'Británica',      'Físico teórico y cosmólogo'),
('Walter Isaacson',        'Estadounidense', 'Biógrafo de Steve Jobs y Leonardo da Vinci'),
('Nassim Nicholas Taleb',  'Libanesa',       'Filósofo del azar y la incertidumbre'),
('Eric Evans',             'Estadounidense', 'Autor de Domain-Driven Design'),
('Paulo Coelho',           'Brasileña',      'Autor de El Alquimista');

insert into libro (titulo, isbn, id_categoria, id_editorial, precio, stock, anio_publicacion) values
('Cien Años de Soledad',          '978-8437604947',  4,  1, 185.00, 50, 1967),
('1984',                          '978-8499892986',  4,  4, 145.00, 40, 1949),
('Clean Code',                    '978-0132350884',  3,  3, 320.00, 30, 2008),
('Sapiens',                       '978-8499926223',  2,  4, 210.00, 60, 2011),
('La Casa de los Espíritus',      '978-8401352836',  4,  1, 175.00, 35, 1982),
('Historia del Tiempo',           '978-8408057741',  6,  4, 160.00, 25, 1988),
('Steve Jobs',                    '978-8499921532', 10,  4, 230.00, 20, 2011),
('El Cisne Negro',                '978-8449321528',  8,  9, 195.00, 45, 2007),
('Domain-Driven Design',          '978-0321125217',  3,  3, 380.00, 15, 2003),
('El Alquimista',                 '978-0062315007',  5,  6, 120.00, 80, 1988),
('Homo Deus',                     '978-8499926926',  2,  4, 220.00, 38, 2015),
('The Pragmatic Programmer',      '978-0201616224',  3,  3, 345.00, 22, 1999),
('Rebelión en la Granja',         '978-8499890951',  4,  4, 110.00, 55, 1945),
('Una Breve Historia del Tiempo', '978-8466785600',  6,  4, 155.00, 30, 1998),
('Antifragil',                    '978-8449329821',  8,  9, 210.00, 28, 2012),
('El Mundo de Sofía',             '978-8466326094',  7,  5, 140.00, 42, 1991),
('Economía en una Lección',       '978-8423428700',  8,  9, 130.00, 50, 1946),
('Principios',                    '978-8408185864',  5,  4, 245.00, 33, 2017),
('Cuentos de la Selva',           '978-9500393393',  9,  5,  95.00, 70, 1918),
('Inteligencia Artificial',       '978-0136042594',  3, 10, 410.00, 18, 2020);

insert into libro_autor (id_libro, id_autor) values
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),
(11,4),(12,3),(13,2),(14,6),(15,8),(16,10),(17,8),(18,7),(19,5),(20,3);

insert into cliente (nombre, correo, telefono, direccion, fecha_registro) values
('Carlos Rodas',      'c.rodas@gmail.com',     '5544-3322', 'Zona 1, Guatemala',  '2024-01-10'),
('Ana Sofía López',   'a.lopez@gmail.com',      '4433-2211', 'Zona 10, Guatemala', '2024-02-15'),
('Marco Rossi',       'm.rossi@hotmail.com',    '3322-9900', 'Zona 4, Guatemala',  '2024-03-01'),
('Valentina Ríos',    'v.rios@gmail.com',       '2211-8899', 'Zona 15, Guatemala', '2024-03-20'),
('Diego Paz',         'd.paz@outlook.com',      '9988-7766', 'Zona 7, Guatemala',  '2024-04-05'),
('Lucía Méndez',      'l.mendez@gmail.com',     '8877-6655', 'Zona 11, Guatemala', '2024-04-18'),
('Roberto Gómez',     'r.gomez@hotmail.com',    '7766-5544', 'Zona 13, Guatemala', '2024-05-02'),
('María Jiménez',     'm.jimenez@gmail.com',    '6655-4433', 'Zona 6, Guatemala',  '2024-05-20'),
('Alejandro Morales', 'a.morales@gmail.com',    '5544-3311', 'Zona 18, Guatemala', '2024-06-01'),
('Sofia Petrova',     's.petrova@outlook.com',  '4433-2200', 'Zona 14, Guatemala', '2024-06-15'),
('Emeka Obi',         'e.obi@gmail.com',        '3322-1199', 'Zona 12, Guatemala', '2024-07-01'),
('Yuki Tanaka',       'y.tanaka@hotmail.com',   '2211-0088', 'Zona 9, Guatemala',  '2024-07-18'),
('Ingrid Svensson',   'i.svensson@gmail.com',   '1100-9977', 'Zona 2, Guatemala',  '2024-08-01'),
('Pierre Dupont',     'p.dupont@gmail.com',     '9900-8866', 'Zona 5, Guatemala',  '2024-08-20'),
('Fatima Al-Hassan',  'f.hassan@outlook.com',   '8800-7755', 'Zona 3, Guatemala',  '2024-09-05'),
('Kevin Obrien',      'k.obrien@gmail.com',     '7700-6644', 'Zona 16, Guatemala', '2024-09-20'),
('Isabella Martins',  'i.martins@hotmail.com',  '6600-5533', 'Zona 17, Guatemala', '2024-10-01'),
('Amara Diallo',      'a.diallo@gmail.com',     '5500-4422', 'Zona 19, Guatemala', '2024-10-15'),
('Chen Wei',          'c.wei@outlook.com',      '4400-3311', 'Zona 21, Guatemala', '2024-11-01'),
('Héctor Juárez',     'h.juarez@gmail.com',     '3300-2200', 'Zona 8, Guatemala',  '2024-11-20');

insert into empleado (id_empleado, nombre, puesto, correo) values
('emp01', 'Marta Quiñonez',  'vendedor',      'marta@edutech.gt'),
('emp02', 'Pedro Alcántara', 'gerente',       'pedro@edutech.gt'),
('emp03', 'Lucía Pérez',     'vendedor',      'lucia.p@edutech.gt'),
('emp04', 'Juan Barrios',    'bodeguero',     'juan@edutech.gt'),
('emp05', 'Elena Cifuentes', 'vendedor',      'elena@edutech.gt'),
('emp06', 'Mario Fuentes',   'contador',      'mario@edutech.gt'),
('emp07', 'Rosa Ajú',        'vendedor',      'rosa@edutech.gt'),
('emp08', 'Oscar Ramírez',   'bodeguero',     'oscar@edutech.gt'),
('emp09', 'Patricia Lima',   'vendedor',      'patricia@edutech.gt'),
('emp10', 'Fernando Vidal',  'administrador', 'fernando@edutech.gt');

insert into estado_pedido (descripcion) values
('pendiente'),('procesando'),('enviado'),('entregado'),('cancelado'),('devuelto');

insert into pedido (id_cliente, id_empleado, id_estado, fecha_pedido, total) values
(1,'emp01',4,'2024-11-05 09:30:00',505.00),(2,'emp03',4,'2024-11-08 10:15:00',355.00),
(3,'emp01',3,'2024-11-12 11:00:00',320.00),(4,'emp05',5,'2024-11-15 14:00:00',145.00),
(5,'emp07',4,'2024-11-20 09:00:00',700.00),(6,'emp09',4,'2024-11-22 10:30:00',240.00),
(7,'emp01',2,'2024-12-01 08:45:00',530.00),(8,'emp03',4,'2024-12-05 11:30:00',185.00),
(9,'emp05',4,'2024-12-08 13:00:00',420.00),(10,'emp07',3,'2024-12-10 15:00:00',345.00),
(11,'emp09',4,'2024-12-12 09:15:00',210.00),(12,'emp01',4,'2024-12-15 10:00:00',265.00),
(13,'emp03',1,'2025-01-05 11:45:00',160.00),(14,'emp05',4,'2025-01-08 14:30:00',390.00),
(15,'emp07',4,'2025-01-12 09:00:00',475.00),(16,'emp09',2,'2025-01-15 10:15:00',320.00),
(17,'emp01',4,'2025-01-20 11:30:00',230.00),(18,'emp03',4,'2025-01-22 13:45:00',110.00),
(19,'emp05',3,'2025-02-01 09:30:00',595.00),(20,'emp07',4,'2025-02-05 10:00:00',440.00);

insert into detalle_pedido (id_pedido, id_libro, cantidad, precio_unitario, subtotal) values
(1,1,1,185.00,185.00),(1,3,1,320.00,320.00),(2,2,1,145.00,145.00),
(2,10,1,120.00,120.00),(2,19,1,95.00,95.00),(3,3,1,320.00,320.00),
(4,2,1,145.00,145.00),(5,9,1,380.00,380.00),(5,12,1,345.00,345.00),
(6,4,1,210.00,210.00),(6,19,1,95.00,95.00),(7,20,1,410.00,410.00),
(7,3,1,320.00,320.00),(8,1,1,185.00,185.00),(9,8,1,195.00,195.00),
(9,15,1,210.00,210.00),(10,12,1,345.00,345.00),(11,4,1,210.00,210.00),
(12,6,1,160.00,160.00),(12,2,1,145.00,145.00),(13,6,1,160.00,160.00),
(14,5,1,175.00,175.00),(14,1,1,185.00,185.00),(15,7,1,230.00,230.00),
(15,16,1,140.00,140.00),(15,19,1,95.00,95.00),(16,12,1,345.00,345.00),
(17,7,1,230.00,230.00),(18,13,1,110.00,110.00),(19,9,1,380.00,380.00),
(19,4,1,210.00,210.00),(20,18,1,245.00,245.00),(20,11,1,220.00,220.00);


-- ============================================================
--  SECCIÓN 2 – STORED PROCEDURES CRUD
-- ============================================================

delimiter //

-- ── LIBRO ──────────────────────────────────────────────────

create procedure sp_insertar_libro (
    in p_titulo       varchar(200), in p_isbn         varchar(20),
    in p_id_categoria int,          in p_id_editorial int,
    in p_precio       decimal(10,2),in p_stock        int,
    in p_anio         year
)
begin
    if exists (select 1 from libro where isbn = p_isbn) then
        signal sqlstate '45000' set message_text = 'Error: El ISBN ya existe.';
    elseif not exists (select 1 from categoria where id_categoria = p_id_categoria) then
        signal sqlstate '45000' set message_text = 'Error: La categoria no existe.';
    elseif not exists (select 1 from editorial where id_editorial = p_id_editorial) then
        signal sqlstate '45000' set message_text = 'Error: La editorial no existe.';
    elseif p_precio <= 0 then
        signal sqlstate '45000' set message_text = 'Error: El precio debe ser mayor a cero.';
    else
        insert into libro (titulo, isbn, id_categoria, id_editorial, precio, stock, anio_publicacion)
        values (p_titulo, p_isbn, p_id_categoria, p_id_editorial, p_precio, p_stock, p_anio);
    end if;
end //

create procedure sp_listar_libro ()
begin
    select l.id_libro, l.titulo, l.isbn,
           c.nombre as categoria, e.nombre as editorial,
           l.precio, l.stock, l.anio_publicacion
    from libro l
    inner join categoria c on l.id_categoria = c.id_categoria
    inner join editorial e on l.id_editorial = e.id_editorial
    order by l.titulo;
end //

create procedure sp_actualizar_libro (
    in p_id_libro int,     in p_titulo       varchar(200),
    in p_precio   decimal(10,2), in p_stock  int,
    in p_id_cat   int,     in p_id_edi       int
)
begin
    if not exists (select 1 from libro where id_libro = p_id_libro) then
        signal sqlstate '45000' set message_text = 'Error: Libro no encontrado.';
    elseif p_precio <= 0 then
        signal sqlstate '45000' set message_text = 'Error: El precio debe ser mayor a cero.';
    else
        update libro set titulo = p_titulo, precio = p_precio,
               stock = p_stock, id_categoria = p_id_cat, id_editorial = p_id_edi
        where id_libro = p_id_libro;
    end if;
end //

create procedure sp_eliminar_libro (in p_id_libro int)
begin
    if not exists (select 1 from libro where id_libro = p_id_libro) then
        signal sqlstate '45000' set message_text = 'Error: Libro no encontrado.';
    elseif exists (select 1 from detalle_pedido where id_libro = p_id_libro) then
        signal sqlstate '45000' set message_text = 'Error: El libro tiene pedidos asociados.';
    else
        delete from libro where id_libro = p_id_libro;
    end if;
end //

-- ── CLIENTE ────────────────────────────────────────────────

create procedure sp_insertar_cliente (
    in p_nombre varchar(120), in p_correo varchar(150),
    in p_tel    varchar(20),  in p_dir    varchar(255)
)
begin
    if exists (select 1 from cliente where correo = p_correo) then
        signal sqlstate '45000' set message_text = 'Error: El correo ya esta registrado.';
    else
        insert into cliente (nombre, correo, telefono, direccion)
        values (p_nombre, p_correo, p_tel, p_dir);
    end if;
end //

create procedure sp_listar_cliente ()
begin
    select * from cliente order by nombre;
end //

create procedure sp_actualizar_cliente (
    in p_id int, in p_nombre varchar(120), in p_correo varchar(150),
    in p_tel varchar(20), in p_dir varchar(255)
)
begin
    if not exists (select 1 from cliente where id_cliente = p_id) then
        signal sqlstate '45000' set message_text = 'Error: Cliente no encontrado.';
    else
        update cliente set nombre = p_nombre, correo = p_correo,
               telefono = p_tel, direccion = p_dir
        where id_cliente = p_id;
    end if;
end //

create procedure sp_eliminar_cliente (in p_id int)
begin
    if not exists (select 1 from cliente where id_cliente = p_id) then
        signal sqlstate '45000' set message_text = 'Error: Cliente no encontrado.';
    elseif exists (select 1 from pedido where id_cliente = p_id) then
        signal sqlstate '45000' set message_text = 'Error: El cliente tiene pedidos activos.';
    else
        delete from cliente where id_cliente = p_id;
    end if;
end //

-- ── PEDIDO ─────────────────────────────────────────────────

create procedure sp_insertar_pedido (
    in p_id_cliente int, in p_id_empleado varchar(10), in p_id_estado int
)
begin
    if not exists (select 1 from cliente      where id_cliente  = p_id_cliente) then
        signal sqlstate '45000' set message_text = 'Error: Cliente no encontrado.';
    elseif not exists (select 1 from empleado where id_empleado = p_id_empleado) then
        signal sqlstate '45000' set message_text = 'Error: Empleado no encontrado.';
    elseif not exists (select 1 from estado_pedido where id_estado = p_id_estado) then
        signal sqlstate '45000' set message_text = 'Error: Estado no valido.';
    else
        insert into pedido (id_cliente, id_empleado, id_estado)
        values (p_id_cliente, p_id_empleado, p_id_estado);
    end if;
end //

create procedure sp_listar_pedido ()
begin
    select p.id_pedido, c.nombre as cliente, e.nombre as vendedor,
           ep.descripcion as estado, p.fecha_pedido, p.total
    from pedido p
    inner join cliente       c  on p.id_cliente  = c.id_cliente
    inner join empleado      e  on p.id_empleado = e.id_empleado
    inner join estado_pedido ep on p.id_estado   = ep.id_estado
    order by p.fecha_pedido desc;
end //

create procedure sp_actualizar_estado_pedido (in p_id_pedido int, in p_id_estado int)
begin
    if not exists (select 1 from pedido where id_pedido = p_id_pedido) then
        signal sqlstate '45000' set message_text = 'Error: Pedido no encontrado.';
    else
        update pedido set id_estado = p_id_estado where id_pedido = p_id_pedido;
    end if;
end //

create procedure sp_eliminar_pedido (in p_id_pedido int)
begin
    if not exists (select 1 from pedido where id_pedido = p_id_pedido) then
        signal sqlstate '45000' set message_text = 'Error: Pedido no encontrado.';
    else
        delete from pedido where id_pedido = p_id_pedido;
    end if;
end //

-- ── PUNTO 7 + 8: Consulta compleja integrada en SP ─────────
-- Une 6 tablas | WHERE compuesto | GROUP BY + HAVING

create procedure sp_libros_mas_vendidos (in p_min_ventas int)
begin
    select
        l.id_libro,
        l.titulo,
        c.nombre                                                  as categoria,
        ed.nombre                                                 as editorial,
        group_concat(a.nombre order by a.nombre separator ' / ') as autores,
        l.precio,
        l.stock,
        sum(dp.cantidad)                                          as total_vendido,
        sum(dp.subtotal)                                          as ingresos_generados,
        round(sum(dp.subtotal) / sum(dp.cantidad), 2)             as precio_promedio_venta
    from libro l
    inner join categoria      c   on l.id_categoria = c.id_categoria
    inner join editorial      ed  on l.id_editorial = ed.id_editorial
    inner join libro_autor    la  on l.id_libro     = la.id_libro
    inner join autor          a   on la.id_autor    = a.id_autor
    inner join detalle_pedido dp  on l.id_libro     = dp.id_libro
    where l.stock > 0
    group by l.id_libro, l.titulo, c.nombre, ed.nombre, l.precio, l.stock
    having sum(dp.cantidad) >= p_min_ventas
    order by total_vendido desc, ingresos_generados desc;
end //

delimiter ;


-- ============================================================
--  SECCIÓN 3 – PUNTO 6: VISTAS CON JOINs (3+ TABLAS)
-- ============================================================

-- Vista 1: pedidos entregados con detalle completo (6 tablas)
create or replace view v_pedidos_entregados as
select p.id_pedido, c.nombre as cliente, c.correo,
       e.nombre as vendedor, ep.descripcion as estado,
       p.fecha_pedido, l.titulo as libro,
       dp.cantidad, dp.precio_unitario, dp.subtotal
from pedido p
inner join cliente        c  on p.id_cliente  = c.id_cliente
inner join empleado       e  on p.id_empleado = e.id_empleado
inner join estado_pedido  ep on p.id_estado   = ep.id_estado
inner join detalle_pedido dp on p.id_pedido   = dp.id_pedido
inner join libro          l  on dp.id_libro   = l.id_libro
where ep.descripcion = 'entregado';

-- Vista 2: catálogo completo libro-autor-categoría-editorial (5 tablas)
create or replace view v_catalogo_libros as
select l.id_libro, l.titulo, l.isbn,
       group_concat(a.nombre order by a.nombre separator ' / ') as autores,
       c.nombre as categoria, e.nombre as editorial,
       l.precio, l.stock, l.anio_publicacion
from libro l
inner join categoria   c  on l.id_categoria = c.id_categoria
inner join editorial   e  on l.id_editorial = e.id_editorial
inner join libro_autor la on l.id_libro     = la.id_libro
inner join autor       a  on la.id_autor    = a.id_autor
group by l.id_libro, l.titulo, l.isbn, c.nombre,
         e.nombre, l.precio, l.stock, l.anio_publicacion;

-- Vista 3: resumen de compras por cliente (5 tablas)
create or replace view v_resumen_clientes as
select c.id_cliente, c.nombre as cliente, c.correo,
       count(distinct p.id_pedido)    as total_pedidos,
       coalesce(sum(dp.subtotal), 0)  as monto_total_comprado,
       count(dp.id_detalle)           as total_libros_comprados
from cliente c
left join pedido          p  on c.id_cliente = p.id_cliente
left join estado_pedido   ep on p.id_estado  = ep.id_estado
    and ep.descripcion not in ('cancelado','devuelto')
left join detalle_pedido  dp on p.id_pedido  = dp.id_pedido
left join libro           l  on dp.id_libro  = l.id_libro
group by c.id_cliente, c.nombre, c.correo;


-- ============================================================
--  SECCIÓN 4 – PUNTO 9: TRIGGERS
-- ============================================================

delimiter //

-- Trigger 1 (BEFORE INSERT) — verifica stock antes de agregar línea de pedido
create trigger trg_before_insert_detalle_stock
    before insert on detalle_pedido
    for each row
begin
    declare v_stock int;
    select stock into v_stock from libro where id_libro = new.id_libro;
    if v_stock is null then
        signal sqlstate '45000'
            set message_text = 'Error: El libro no existe en inventario.';
    end if;
    if new.cantidad > v_stock then
        signal sqlstate '45000'
            set message_text = 'Error: Stock insuficiente para completar el pedido.';
    end if;
end //

-- Trigger 2 (AFTER INSERT) — descuenta stock y recalcula total del pedido
create trigger trg_after_insert_detalle_actualizar_stock
    after insert on detalle_pedido
    for each row
begin
    update libro
    set    stock = stock - new.cantidad
    where  id_libro = new.id_libro;

    update pedido
    set    total = (select sum(subtotal) from detalle_pedido where id_pedido = new.id_pedido)
    where  id_pedido = new.id_pedido;
end //

-- Trigger 3 (BEFORE UPDATE) — audita cambio de precio y valida que sea positivo
create trigger trg_before_update_precio_libro
    before update on libro
    for each row
begin
    if old.precio <> new.precio then
        insert into auditoria_precio (id_libro, precio_anterior, precio_nuevo, fecha_cambio)
        values (old.id_libro, old.precio, new.precio, now());
    end if;
    if new.precio <= 0 then
        signal sqlstate '45000'
            set message_text = 'Error: El precio no puede ser cero o negativo.';
    end if;
end //

delimiter ;


-- ============================================================
--  DEMOSTRACIÓN FINAL
-- ============================================================

call sp_insertar_cliente('Natalia Vasquez', 'n.vasquez@gmail.com',   '5001-9001', 'Zona 1, Xela');
call sp_insertar_cliente('Tomas Herrera',   't.herrera@hotmail.com', '5002-9002', 'Zona 2, Xela');
call sp_insertar_pedido(21, 'emp01', 1);
call sp_insertar_pedido(22, 'emp03', 1);

select * from v_pedidos_entregados  order by cliente;
select * from v_catalogo_libros     order by titulo;
select * from v_resumen_clientes    order by monto_total_comprado desc;
call sp_libros_mas_vendidos(1);

-- ============================================================
--  FIN DEL SCRIPT  |  gchiu-2026118@kinal.edu.gt
-- ============================================================
