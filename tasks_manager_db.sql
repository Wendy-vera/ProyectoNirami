-- se crea la base de datos
create database tasks_manager_db;

-- se crea el usuario para la aplicacion
create user 'tasks_user'@'localhost' identified by 'tasks1234';

-- se le da permisos sobr esa base de datos
grant all privileges on tasks_manager_db.* to 'tasks_user'@'localhost';
flush privileges;

-- se le selecciona la base de datos para crear las tablas
use tasks_manager_db;

-- tabla de usuarios
create table users (
id int auto_increment primary key,
documento varchar(20),
nombre varchar(100) not null,
email varchar(100) not null unique,
password varchar(255) not null,
rol varchar(20) default 'user',
estado varchar(20) default 'activo',
createdAt timestamp default current_timestamp
);

-- tabla de tareas
create table tasks (
id int auto_increment primary key,
title varchar(200) not null,
description varchar(500) default '',
estado varchar(20) default 'pendiente',
priority varchar(20) default 'medio',
userId int,
dueDate datetime null,
createdAt timestamp default current_timestamp,
foreign key (userId) references users(id) on delete set null
);

show grants for 'task_user'@'localhost';