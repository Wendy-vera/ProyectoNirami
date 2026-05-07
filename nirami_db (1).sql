-- ============================================================
--  BASE DE DATOS: NIRAMI - Venta de Artesanías
--  Proyecto: nirami
--  Descripción: Sistema de gestión para tienda artesanal
-- ============================================================

CREATE DATABASE IF NOT EXISTS nirami;
USE nirami;

-- ============================================================
-- TABLA: roles
-- Son los roles que va a tener cada usuario y definiran sus permisos (Administrador, Moderador, Venderor y cliente)
-- ============================================================

CREATE TABLE roles (
    Id_rol_usuario  INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario  VARCHAR(100) NOT NULL UNIQUE,
    descripcion     VARCHAR(100)
);

-- ============================================================
-- TABLA: usuarios
-- Almacena las cuentas de usuarios registrados en el sistema
-- ============================================================

CREATE TABLE usuarios (
    Id_usuario      INT AUTO_INCREMENT PRIMARY KEY,
    id_rol			INT NOT NULL,
    nombre_usuario  VARCHAR(100) NOT NULL UNIQUE,
    contrasena      VARCHAR(255) NOT NULL,
    fecha_registro  DATETIME DEFAULT CURRENT_TIMESTAMP,
    activo          BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_rol) REFERENCES roles(Id_rol_usuario)
);

-- ============================================================
-- TABLA: Correo
-- Almacena los correos de los usuarios
-- ============================================================

CREATE TABLE correos (
    Id_correo	INT AUTO_INCREMENT PRIMARY KEY,
    correo      VARCHAR(100),
    id_usuario  INT,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
    );

-- ============================================================
-- TABLA: Correo
-- Almacena los correos de los usuarios
-- ============================================================


CREATE TABLE telefonos (
    Id_telefono  INT AUTO_INCREMENT PRIMARY KEY,
	Telefono	 VARCHAR(10),
    id_usuario  INT,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
	);
    
-- ============================================================
-- TABLA: sesiones
-- Registro de inicios de sesión y cierres de sesión
-- ============================================================

CREATE TABLE sesiones (
	Id_sesion       INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inicio    DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_cierre    DATETIME,
    intentos_fallidos INT DEFAULT 0,
    estado          ENUM('Activa', 'Cerrada', 'Bloqueada') DEFAULT 'Activa',
    id_usuario      INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);

-- ============================================================
-- TABLA: categorias
-- Categorías de productos artesanales disponibles
-- ============================================================

CREATE TABLE categorias (
    Id_categoria    INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    descripcion     TEXT,
    activa          BOOLEAN DEFAULT TRUE
);

-- ============================================================
-- TABLA: productos
-- Catálogo de artesanías disponibles para la venta
-- ============================================================

CREATE TABLE productos (
    Id_producto  INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(150) NOT NULL,
    precio       DECIMAL(12, 2) NOT NULL,
    stock        INT NOT NULL DEFAULT 0,
    disponible   BOOLEAN DEFAULT TRUE,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias(Id_categoria)
);

-- ============================================================
-- TABLA: reseñas
-- Permite al usuario comentar y cafilicar un producto
-- ============================================================

CREATE TABLE resenas (
    Id_resena     INT AUTO_INCREMENT PRIMARY KEY,
    Id_producto   INT NOT NULL,
    Id_usuario    INT NOT NULL,
    calificacion  TINYINT CHECK (calificacion >= 1 AND calificacion <= 5),
    comentario 	  TEXT,
    FOREIGN KEY (id_producto) REFERENCES productos(Id_producto),
    FOREIGN KEY (id_usuario)  REFERENCES usuarios(Id_usuario)
    );
    
-- ============================================================
-- TABLA: favoritos
-- Productos guardados como favoritos por cada usuario
-- ============================================================

CREATE TABLE favoritos (
    Id_favorito     INT AUTO_INCREMENT PRIMARY KEY,
    fecha_agregado  DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_usuario      INT NOT NULL,
    id_producto     INT NOT NULL,
    FOREIGN KEY (id_usuario)  REFERENCES usuarios(Id_usuario),
    FOREIGN KEY (id_producto) REFERENCES productos(Id_producto),
    UNIQUE (id_usuario, id_producto)
);

-- ============================================================
-- TABLA: compras
-- Encabezado de cada compra realizada por un usuario
-- ============================================================

CREATE TABLE ventas (
    Id_venta       INT AUTO_INCREMENT PRIMARY KEY,
    fecha           DATETIME DEFAULT CURRENT_TIMESTAMP,
    subtotal        DECIMAL(12, 2) NOT NULL,
    iva             DECIMAL(12, 2) NOT NULL,
    total           DECIMAL(12, 2) NOT NULL,
    estado          ENUM('Completado', 'Cancelado', 'Pendiente') DEFAULT 'Completado',
    id_usuario      INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);

-- ============================================================
-- TABLA: detalle_compras
-- Líneas de detalle de cada compra (producto, cantidad, precio)
-- ============================================================

CREATE TABLE detalle_ventas (
    Id_detalle      INT AUTO_INCREMENT PRIMARY KEY,
    cantidad        INT NOT NULL,
    precio_unitario DECIMAL(12, 2) NOT NULL,
    subtotal_linea  DECIMAL(12, 2) NOT NULL,
    id_venta       INT NOT NULL,
    id_producto     INT NOT NULL,
    FOREIGN KEY (id_venta)   REFERENCES ventas(Id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(Id_producto)
);

-- ============================================================
-- TABLA: perfiles
-- Información personal del usuario (RF 029, RF 034, RF 035, RF 036)
-- ============================================================
 
CREATE TABLE perfiles (
    Id_perfil        INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario       INT NOT NULL UNIQUE,
    nombres          VARCHAR(100),
    apellidos        VARCHAR(100),
    foto_url         VARCHAR(300),
    biografia        TEXT,
    fecha_nacimiento DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: direcciones
-- Direcciones de envío del usuario (RF 035, RF 040)
-- ============================================================
 
CREATE TABLE direcciones (
    Id_direccion  INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario    INT NOT NULL,
    alias         VARCHAR(80)  COMMENT 'Ej: Casa, Trabajo',
    destinatario  VARCHAR(150) NOT NULL,
    departamento  VARCHAR(100) NOT NULL,
    ciudad        VARCHAR(100) NOT NULL,
    barrio        VARCHAR(100),
    direccion     VARCHAR(200) NOT NULL,
    codigo_postal VARCHAR(20),
    indicaciones  TEXT         COMMENT 'Instrucciones adicionales al mensajero',
    predeterminada BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: datos_bancarios
-- Cuenta bancaria del vendedor para recibir pagos (RF 014)
-- ============================================================
 
CREATE TABLE datos_bancarios (
    Id_dato_bancario  INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario        INT NOT NULL UNIQUE,
    banco             VARCHAR(100) NOT NULL,
    tipo_cuenta       ENUM('Ahorros', 'Corriente') NOT NULL,
    numero_cuenta     VARCHAR(30)  NOT NULL,
    titular           VARCHAR(150) NOT NULL,
    documento_titular VARCHAR(20)  NOT NULL,
    fecha_registro    DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: descripcion_productos
-- Detalles del producto y su estado de moderación (RF 015, RF 016)
-- ============================================================
 
CREATE TABLE descripcion_productos (
    Id_descripcion     INT AUTO_INCREMENT PRIMARY KEY,
    id_producto        INT NOT NULL UNIQUE,
    id_vendedor        INT NOT NULL,
    descripcion        TEXT,
    materiales         VARCHAR(300),
    dimensiones        VARCHAR(150),
    peso_gr            INT,
    tiempo_entrega_dias INT,
    estado_moderacion  ENUM('Pendiente', 'Aprobado', 'Rechazado') DEFAULT 'Pendiente',
    fecha_publicacion  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_producto) REFERENCES productos(Id_producto),
    FOREIGN KEY (id_vendedor) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: imagenes_producto
-- Galería de imágenes por producto (RF 015, RF 016)
-- ============================================================
 
CREATE TABLE imagenes_producto (
    Id_imagen   INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    url_imagen  VARCHAR(300) NOT NULL,
    es_principal BOOLEAN DEFAULT FALSE,
    orden       TINYINT DEFAULT 1,
    FOREIGN KEY (id_producto) REFERENCES productos(Id_producto)
);
 
-- ============================================================
-- TABLA: moderacion_productos
-- Historial de revisiones del moderador (RF 008 – RF 013)
-- ============================================================
 
CREATE TABLE moderacion_productos (
    Id_moderacion INT AUTO_INCREMENT PRIMARY KEY,
    id_producto   INT NOT NULL,
    id_moderador  INT NOT NULL,
    accion        ENUM('Revisado', 'Aprobado', 'Rechazado', 'Observacion', 'Correccion_solicitada') NOT NULL,
    observacion   TEXT COMMENT 'Motivo de rechazo u observación (RF 011)',
    fecha_accion  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_producto)  REFERENCES productos(Id_producto),
    FOREIGN KEY (id_moderador) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: notificaciones
-- Alertas del sistema hacia usuarios (RF 009, RF 010, RF 019, RF 020)
-- ============================================================
 
CREATE TABLE notificaciones (
    Id_notificacion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario      INT NOT NULL,
    tipo            ENUM(
                        'Rol_asignado',
                        'Cuenta_suspendida',
                        'Producto_aprobado',
                        'Producto_rechazado',
                        'Observacion_producto',
                        'Stock_bajo',
                        'Venta_realizada',
                        'Compra_confirmada',
                        'Compra_cancelada',
                        'General'
                    ) NOT NULL,
    titulo          VARCHAR(200) NOT NULL,
    mensaje         TEXT NOT NULL,
    leida           BOOLEAN DEFAULT FALSE,
    fecha_creacion  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: carrito
-- Carrito de compras activo por usuario (RF 040)
-- ============================================================
 
CREATE TABLE carrito (
    Id_carrito          INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario          INT NOT NULL UNIQUE,
    fecha_creacion      DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: detalle_carrito
-- Productos dentro del carrito (RF 040)
-- ============================================================
 
CREATE TABLE detalle_carrito (
    Id_detalle_carrito INT AUTO_INCREMENT PRIMARY KEY,
    id_carrito         INT NOT NULL,
    id_producto        INT NOT NULL,
    cantidad           INT NOT NULL DEFAULT 1,
    precio_capturado   DECIMAL(12, 2) NOT NULL COMMENT 'Precio al momento de agregar al carrito',
    fecha_agregado     DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_carrito, id_producto),
    FOREIGN KEY (id_carrito)  REFERENCES carrito(Id_carrito),
    FOREIGN KEY (id_producto) REFERENCES productos(Id_producto)
);
 
-- ============================================================
-- TABLA: log_auditoria
-- Trazabilidad de acciones administrativas (RF 001, RF 002, RF 005)
-- ============================================================
 
CREATE TABLE log_auditoria (
    Id_log              INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario_actor    INT NOT NULL  COMMENT 'Usuario que realizó la acción',
    id_usuario_afectado INT           COMMENT 'Usuario afectado (NULL si aplica a otra entidad)',
    entidad             VARCHAR(50)   COMMENT 'Tabla afectada: usuarios, productos, categorias…',
    id_entidad          INT           COMMENT 'ID del registro afectado',
    accion              VARCHAR(100)  NOT NULL,
    detalle             TEXT,
    fecha_accion        DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario_actor)    REFERENCES usuarios(Id_usuario),
    FOREIGN KEY (id_usuario_afectado) REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: suspension_usuarios
-- Historial de suspensiones de cuentas con motivo (RF 002)
-- ============================================================
 
CREATE TABLE suspension_usuarios (
    Id_suspension      INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario         INT NOT NULL,
    id_admin           INT NOT NULL,
    motivo             TEXT NOT NULL,
    fecha_suspension   DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_reactivacion DATETIME COMMENT 'NULL si la suspensión sigue activa',
    activa             BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario),
    FOREIGN KEY (id_admin)   REFERENCES usuarios(Id_usuario)
);
 
-- ============================================================
-- TABLA: recuperacion_contrasena
-- Tokens temporales para restablecer contraseña (RNF Seguridad)
-- ============================================================
 
CREATE TABLE recuperacion_contrasena (
    Id_recuperacion  INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario       INT NOT NULL,
    token            VARCHAR(255) NOT NULL UNIQUE,
    fecha_solicitud  DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_expiracion DATETIME NOT NULL,
    usado            BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(Id_usuario)
);

-- ============================================================
-- DATOS INICIALES: roles
-- Corresponden a los roles existentes de usuario
-- ============================================================

INSERT INTO roles (nombre_usuario, descripcion) VALUES
('admin','Administrador'),
('mod','Moderador encargado de validar productos'),
('vendedor','puede crear productos'),
('user','usuario que ve e interactua con la pagina');

-- ============================================================
-- DATOS INICIALES: categorias
-- Corresponden al menú "Ver categorías" 
-- ============================================================

INSERT INTO categorias (nombre, descripcion) VALUES
('Tejidos',   'Artículos elaborados con técnicas de tejido tradicional'),
('Cerámica',  'Piezas de barro y porcelana hechas a mano'),
('Joyería',   'Accesorios y bisutería artesanal'),
('Madera',    'Muebles y objetos tallados en madera'),
('Papel',     'Artículos decorativos y de papelería artesanal');

-- ============================================================
-- DATOS INICIALES: productos
-- Extraídos del método MostrarCategorias() 
-- ============================================================

INSERT INTO productos (nombre, precio, stock, disponible, id_categoria) VALUES
-- Tejidos (Id_categoria = 1)
('Mochila wayuu',   80000.00,  25, TRUE, 1),
('Peluche',         45000.00,  40, TRUE, 1),
-- Cerámica (Id_categoria = 2)
('Jarron',          35000.00,  30, TRUE, 2),
('Tazas',           25000.00,  50, TRUE, 2),
-- Joyería (Id_categoria = 3)
('Collar',          55000.00,  20, TRUE, 3),
('Aretes',          40000.00,  35, TRUE, 3),
-- Madera (Id_categoria = 4)
('Butaco',          95000.00,  10, TRUE, 4),
('Mesa',           250000.00,   5, TRUE, 4),
-- Papel (Id_categoria = 5)
('Cuaderno argollado', 20000.00, 60, TRUE, 5),
('Stickers',          5000.00, 200, TRUE, 5);

-- ============================================================
-- DATOS INICIALES: usuarios
-- Usuarios de prueba del sistema
-- ============================================================

INSERT INTO usuarios (nombre_usuario, contrasena, id_rol ,fecha_registro) VALUES
('admin',     'admin123',		1,		'2025-01-01 08:00:00'),
('maria',     'pass2025',       2,		'2025-03-15 10:30:00'),
('carlos',    'clave456',       3,		'2025-04-20 14:00:00'),
('luisa',     'luisa2025',      4,		'2025-05-10 09:15:00'),
('pedro',     'pedro789',       4,		'2025-06-01 11:00:00'),
('ana',       'ana2025',		4,		'2025-07-22 16:45:00'),
('jorge',     'jorge321',       4,		'2025-08-05 08:30:00'),
('sofia',     'sofia2025',      4,		'2025-09-18 13:00:00'),
('miguel',    'miguel654',      4,		'2025-10-03 10:00:00'),
('valentina', 'val2025',        4,		'2025-10-30 15:20:00');

-- ============================================================
-- DATOS INICIALES: correos
-- correo de los usuarios registrados
-- ============================================================

INSERT INTO correos (correo) VALUES
('admin@nirami.com'),
('maria.garcia@email.com'),
('carlos.rojas@email.com'),
('luisa.medina@email.com'),
('pedro.torres@email.com'),
('ana.vargas@email.com'),
('jorge.castillo@email.com'),
('sofia.herrera@email.com'),
('miguel.pardo@email.com'),
('valentina.bustos@email.com');

-- ============================================================
-- DATOS INICIALES: sesiones
-- Historial de accesos registrados
-- ============================================================

INSERT INTO sesiones (fecha_inicio, fecha_cierre, intentos_fallidos, estado, id_usuario) VALUES
('2025-10-10 08:00:00', '2025-10-10 09:30:00', 0, 'Cerrada',  2),
('2025-10-11 10:00:00', '2025-10-11 11:45:00', 1, 'Cerrada',  3),
('2025-10-12 14:00:00', '2025-10-12 15:00:00', 0, 'Cerrada',  4),
('2025-10-13 09:00:00', '2025-10-13 10:30:00', 0, 'Cerrada',  5),
('2025-10-14 11:00:00', NULL,                  2, 'Bloqueada', 6),
('2025-10-15 08:30:00', '2025-10-15 09:00:00', 0, 'Cerrada',  7),
('2025-10-16 13:00:00', '2025-10-16 14:15:00', 0, 'Cerrada',  8),
('2025-10-17 16:00:00', NULL,                  0, 'Activa',   9),
('2025-10-18 07:45:00', '2025-10-18 08:30:00', 1, 'Cerrada',  10),
('2025-10-19 10:30:00', '2025-10-19 11:00:00', 0, 'Cerrada',  2);

-- ============================================================
-- DATOS INICIALES: compras
-- Encabezados de compras realizadas (IVA = 19%)
-- ============================================================

INSERT INTO ventas (fecha, subtotal, iva, total, estado, id_usuario) VALUES
('2025-10-10 08:45:00',  80000.00,  15200.00,  95200.00,  'Completado', 2),
('2025-10-11 10:20:00',  45000.00,   8550.00,  53550.00,  'Completado', 3),
('2025-10-12 14:30:00', 110000.00,  20900.00, 130900.00,  'Completado', 4),
('2025-10-13 09:15:00',  25000.00,   4750.00,  29750.00,  'Completado', 5),
('2025-10-14 11:45:00', 195000.00,  37050.00, 232050.00,  'Completado', 6),
('2025-10-15 08:50:00',  55000.00,  10450.00,  65450.00,  'Pendiente',  7),
('2025-10-16 13:20:00', 250000.00,  47500.00, 297500.00,  'Completado', 8),
('2025-10-17 16:10:00',  20000.00,   3800.00,  23800.00,  'Completado', 9),
('2025-10-18 07:55:00',  40000.00,   7600.00,  47600.00,  'Cancelado',  10),
('2025-10-19 10:35:00', 500000.00,  95000.00, 595000.00,  'Completado', 2);

-- ============================================================
-- DATOS INICIALES: detalle_compras
-- Líneas de producto por cada compra
-- ============================================================

INSERT INTO detalle_ventas (cantidad, precio_unitario, subtotal_linea, id_venta, id_producto) VALUES
(1,  80000.00,  80000.00,  1,  1),  -- Compra 1: Mochila wayuu
(1,  45000.00,  45000.00,  2,  2),  -- Compra 2: Peluche
(2,  35000.00,  70000.00,  3,  3),  -- Compra 3: 2 Jarrones
(1,  40000.00,  40000.00,  3,  6),  -- Compra 3: Aretes
(1,  25000.00,  25000.00,  4,  4),  -- Compra 4: Tazas
(3,  55000.00, 165000.00,  5,  5),  -- Compra 5: 3 Collares
(1,  30000.00,  30000.00,  5,  4),  -- Compra 5: Tazas extra
(1,  55000.00,  55000.00,  6,  5),  -- Compra 6: Collar
(1, 250000.00, 250000.00,  7,  8),  -- Compra 7: Mesa
(4,   5000.00,  20000.00,  8,  10), -- Compra 8: Stickers
(1,  40000.00,  40000.00,  9,  6),  -- Compra 9: Aretes
(2,  80000.00, 160000.00, 10,  1),  -- Compra 10: 2 Mochilas wayuu
(1, 250000.00, 250000.00, 10,  8),  -- Compra 10: Mesa
(1,  95000.00,  95000.00, 10,  7);  -- Compra 10: Butaco

-- ============================================================
-- DATOS INICIALES: favoritos
-- Productos marcados como favoritos (del método MostrarFavoritos)
-- ============================================================

INSERT INTO favoritos (id_usuario, id_producto) VALUES
(2,  9),   -- maria: Cuaderno argollado
(2,  7),   -- maria: Butaco (set de platos equivalente)
(3,  1),   -- carlos: Mochila wayuu
(3,  5),   -- carlos: Collar
(4,  6),   -- luisa: Aretes
(5,  9),   -- pedro: Cuaderno argollado
(6,  2),   -- ana: Peluche
(7,  3),   -- jorge: Jarron
(8,  10),  -- sofia: Stickers
(9,  1);   -- miguel: Mochila wayuu

-- ============================================================
-- TRANSACCIÓN 1: Compra exitosa con descuento de stock
-- ============================================================

START TRANSACTION;

SET @id_usuario_tx    = 3;
SET @id_producto_tx   = 1;                                          -- Mochila wayuu
SET @cantidad_tx      = 2;
SET @precio_tx        = (SELECT precio FROM productos WHERE Id_producto = @id_producto_tx);
SET @stock_tx         = (SELECT stock  FROM productos WHERE Id_producto = @id_producto_tx);
SET @subtotal_tx      = @precio_tx * @cantidad_tx;
SET @iva_tx           = @subtotal_tx * 0.19;
SET @total_tx         = @subtotal_tx + @iva_tx;

SELECT CONCAT('Stock disponible: ', @stock_tx, ' unidades | Solicitadas: ', @cantidad_tx) AS verificacion_stock;

INSERT INTO ventas (subtotal, iva, total, estado, id_usuario)
VALUES (@subtotal_tx, @iva_tx, @total_tx, 'Completado', @id_usuario_tx);

SET @id_compra_nueva = LAST_INSERT_ID();

INSERT INTO detalle_ventas (cantidad, precio_unitario, subtotal_linea, id_venta, id_producto)
VALUES (@cantidad_tx, @precio_tx, @subtotal_tx, @id_compra_nueva, @id_producto_tx);

UPDATE productos
SET stock = stock - @cantidad_tx
WHERE Id_producto = @id_productotx;

COMMIT;

SELECT 'Transacción 1 completada con éxito.' AS resultado;
SELECT * FROM productos WHERE Id_producto = 1;

-- ============================================================
-- TRANSACCIÓN 2: Compra rechazada por stock insuficiente
-- ============================================================

START TRANSACTION;

SET @id_usuario_tx2   = 4;
SET @id_producto_tx2  = 8;                                          -- Mesa
SET @cantidad_tx2     = 50;                                         -- Stock insuficiente
SET @stock_tx2        = (SELECT stock FROM productos WHERE Id_producto = @id_producto_tx2);

SELECT CONCAT('Verificando: Stock=', @stock_tx2, ' | Solicitado=', @cantidad_tx2) AS verificacion;

-- Stock insuficiente: se registra la compra como Cancelada y se revierte
INSERT INTO ventas (subtotal, iva, total, estado, id_usuario)
VALUES (0, 0, 0, 'Cancelado', @id_usuario_tx2);

SELECT 'Stock insuficiente detectado. Revirtiendo transacción...' AS alerta;

ROLLBACK;

SELECT * FROM productos WHERE Id_producto = 8;

-- ============================================================
-- VERIFICACIÓN
-- ============================================================

SELECT * FROM usuarios;
SELECT * FROM categorias;
SELECT * FROM productos;
SELECT * FROM favoritos;
SELECT * FROM compras;
SELECT * FROM detalle_compras;
SELECT * FROM sesiones;
