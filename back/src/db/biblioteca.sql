create database biblioteca;
use biblioteca;

create table usuarios(
    id_usuario INT auto_increment primary key, 
    Nombre varchar (100),
    Correo varchar (100)
    );

create table categorias(
    id_categoria INT auto_increment primary key,
    Nombre_categoria varchar (100)
);

create table libros(
    id_libro INT auto_increment primary key,
    Titulo varchar (100),
    Año_publicacion date,
    ISBN INT,
    id_categoria INT,
    foreign key (id_categoria) references categorias (id_categoria)
);

create table ejemplares(
    id_ejemplar INT auto_increment primary key,
    codigo INT,
    estado ENUM ('disponible', 'prestado', 'dañado', 'perdido') default 'disponible',
    id_libro INT,
    foreign key (id_libro) references libros (id_libro)
);

create table prestamos(
    id_prestamo INT auto_increment primary key,
    id_usuario INT,
    id_ejemplar INT,
    fecha_del_prestamo date,
    fecha_de_devolucion_prevista date, 
    fecha_de_devolucion_real date,
    foreign key (id_usuario) references usuarios (id_usuario),
    foreign key (id_ejemplar) references ejemplares (id_ejemplar)
);


-- Insert a la base de datos

/*
INSERT INTO usuarios (Nombre, Correo) VALUES
('Ana Torres', 'ana.torres@uni.edu'),
('Carlos Pérez', 'carlos.perez@uni.edu'),
('María Gómez', 'maria.gomez@uni.edu'),
('Luis Fernández', 'luis.fernandez@uni.edu'),
('Sofía Ramírez', 'sofia.ramirez@uni.edu');

INSERT INTO categorias (Nombre_categoria) VALUES
('Programación'),
('Matemáticas'),
('Historia'),
('Literatura'),
('Física');

INSERT INTO libros (Titulo, Año_publicacion, ISBN, id_categoria) VALUES
('Introducción a Java', '2018-01-01', 9781234, 1),
('Álgebra Lineal Avanzada', '2015-01-01', 9785678, 2),
('Historia de Roma', '2012-01-01', 9789101, 3),
('Don Quijote de la Mancha', '2005-01-01', 9781122, 4),
('Física Cuántica para Principiantes', '2020-01-01', 9783344, 5);

INSERT INTO ejemplares (codigo, estado, id_libro) VALUES
(1001, 'disponible', 1),
(1002, 'prestado', 1),
(2001, 'disponible', 2),
(3001, 'disponible', 3),
(4001, 'dañado', 4);

INSERT INTO prestamos (id_usuario, id_ejemplar, fecha_del_prestamo, fecha_de_devolucion_prevista, fecha_de_devolucion_real) VALUES
(1, 1, '2025-08-20', '2025-09-05', '2025-08-19'),
(2, 2, '2025-08-15', '2025-08-30', '2025-08-29'),
(3, 3, '2025-08-25', '2025-09-10', '2025-08-20'),
(4, 4, '2025-08-10', '2025-08-25', '2025-08-24'),
(1, 5, '2025-08-28', '2025-09-12', '2025-08-31');
*/