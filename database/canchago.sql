-- CanchaGO 2.6 | Archivo único para MySQL 8 / MySQL Workbench.
-- Ejecutar todo con la aplicación detenida.
-- demo: instala e inserta datos ficticios SOLO si no hay datos de los módulos.
-- vacia: crea tablas sin datos; actualiza24: corrige solo el índice antiguo.
SET @cg_modo = 'demo';
CREATE DATABASE IF NOT EXISTS canchago CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE canchago;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS sedes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200) NOT NULL, telefono VARCHAR(20), correo VARCHAR(150), descripcion TEXT,
    estado ENUM('ACTIVA','INACTIVA') NOT NULL, fecha_creacion DATETIME(6) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS canchas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, tipo VARCHAR(50) NOT NULL,
    descripcion TEXT, precio_hora DECIMAL(10,2) NOT NULL, imagen_url VARCHAR(255), capacidad INT,
    estado ENUM('DISPONIBLE','MANTENIMIENTO','RESERVADO'), created_at DATETIME(6), sede_id BIGINT,
    CONSTRAINT fk_cg_cancha_sede FOREIGN KEY (sede_id) REFERENCES sedes(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS usuarios (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, dni VARCHAR(8) NOT NULL UNIQUE, nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL, email VARCHAR(100) NOT NULL UNIQUE, telefono VARCHAR(15),
    fecha_nacimiento DATE, password VARCHAR(255) NOT NULL, rol ENUM('ADMIN','CAJERO','CLIENTE') NOT NULL,
    activo BIT(1), fecha_registro DATETIME(6), cancha_asignada_id BIGINT,
    CONSTRAINT fk_cg_usuario_cancha FOREIGN KEY (cancha_asignada_id) REFERENCES canchas(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS horarios_cancha (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, cancha_id BIGINT NOT NULL,
    dia_semana ENUM('FRIDAY','MONDAY','SATURDAY','SUNDAY','THURSDAY','TUESDAY','WEDNESDAY'),
    fecha_especifica DATE, hora_inicio TIME(6) NOT NULL, hora_fin TIME(6) NOT NULL,
    tipo ENUM('BLOQUEO','REGULAR') NOT NULL, activo BIT(1) NOT NULL,
    CONSTRAINT fk_cg_horario_cancha FOREIGN KEY (cancha_id) REFERENCES canchas(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS reservas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, usuario_id BIGINT NOT NULL, cancha_id BIGINT NOT NULL,
    cliente_presencial VARCHAR(120), telefono_presencial VARCHAR(25), vence_en DATETIME(6),
    tipo_comprobante ENUM('BOLETA','FACTURA'), anulacion_forzada BIT(1), anulada_en DATETIME(6),
    motivo_anulacion VARCHAR(250), asistencia ENUM('NO_ASISTIO','PRESENTE'),
    fecha_reserva DATE NOT NULL, hora_inicio TIME(6) NOT NULL, hora_fin TIME(6) NOT NULL,
    monto_total DECIMAL(10,2) NOT NULL, tarifa_hora DECIMAL(10,2), fecha_creacion DATETIME(6),
    estado ENUM('ANULADA','CONFIRMADA','FINALIZADA','PENDIENTE') NOT NULL,
    INDEX ix_reserva_cancha_dia_hora (cancha_id,fecha_reserva,hora_inicio),
    INDEX ix_reserva_estado_fecha (estado,fecha_reserva),
    CONSTRAINT fk_cg_reserva_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    CONSTRAINT fk_cg_reserva_cancha FOREIGN KEY (cancha_id) REFERENCES canchas(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS reserva_historial (
    reserva_id BIGINT NOT NULL, orden INT NOT NULL, detalle VARCHAR(500),
    PRIMARY KEY (reserva_id,orden), CONSTRAINT fk_cg_historial_reserva FOREIGN KEY (reserva_id) REFERENCES reservas(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS pagos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, reserva_id BIGINT NOT NULL, operador_id BIGINT,
    metodo_pago VARCHAR(50) NOT NULL, monto DECIMAL(10,2) NOT NULL, referencia VARCHAR(255),
    clave_cobro VARCHAR(36) UNIQUE, estado ENUM('COMPLETADO','FALLIDO','PENDIENTE'), fecha_pago DATETIME(6) NOT NULL,
    INDEX ix_pago_reserva (reserva_id), INDEX ix_pago_estado_fecha (estado,fecha_pago),
    CONSTRAINT fk_cg_pago_reserva FOREIGN KEY (reserva_id) REFERENCES reservas(id),
    CONSTRAINT fk_cg_pago_operador FOREIGN KEY (operador_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS productos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL, categoria VARCHAR(50), estado BIT(1) NOT NULL, fecha_registro DATETIME(6)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS ventas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, fecha_venta DATETIME(6) NOT NULL, fecha_cobro DATETIME(6),
    clave_operacion VARCHAR(36) UNIQUE, pago_id BIGINT, operador_id BIGINT,
    metodo_caja ENUM('EFECTIVO','TARJETA','TRANSFERENCIA','YAPE_PLIN'),
    total DECIMAL(10,2) NOT NULL, modalidad ENUM('CARGADA_A_CANCHA','DIRECTA') NOT NULL,
    estado ENUM('PAGADA','PENDIENTE_PAGO') NOT NULL, reserva_id BIGINT,
    INDEX ix_venta_fecha (fecha_venta), INDEX ix_venta_estado_cobro (estado,fecha_cobro),
    CONSTRAINT fk_cg_venta_pago FOREIGN KEY (pago_id) REFERENCES pagos(id),
    CONSTRAINT fk_cg_venta_operador FOREIGN KEY (operador_id) REFERENCES usuarios(id),
    CONSTRAINT fk_cg_venta_reserva FOREIGN KEY (reserva_id) REFERENCES reservas(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS venta_detalles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, venta_id BIGINT NOT NULL, producto_id BIGINT NOT NULL,
    cantidad INT NOT NULL, precio_unitario DECIMAL(10,2) NOT NULL, subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_cg_detalle_venta FOREIGN KEY (venta_id) REFERENCES ventas(id),
    CONSTRAINT fk_cg_detalle_producto FOREIGN KEY (producto_id) REFERENCES productos(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS cierres_caja (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, operador_id BIGINT NOT NULL,
    fecha_turno DATE NOT NULL, cerrado_en DATETIME(6) NOT NULL, sin_medio DECIMAL(14,2) NOT NULL,
    UNIQUE KEY uk_cg_cierre_turno (operador_id,fecha_turno),
    CONSTRAINT fk_cg_cierre_operador FOREIGN KEY (operador_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS cierre_caja_detalles (
    cierre_id BIGINT NOT NULL, orden INT NOT NULL,
    metodo ENUM('EFECTIVO','TARJETA','TRANSFERENCIA','YAPE_PLIN') NOT NULL,
    registrado DECIMAL(14,2) NOT NULL, declarado DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (cierre_id,orden), CONSTRAINT fk_cg_detalle_cierre FOREIGN KEY (cierre_id) REFERENCES cierres_caja(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS eventos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, titulo VARCHAR(200) NOT NULL, descripcion TEXT,
    fecha_evento DATE NOT NULL, hora_inicio TIME(6) NOT NULL, hora_fin TIME(6) NOT NULL,
    ubicacion VARCHAR(255), capacidad INT, imagen_url VARCHAR(255),
    estado ENUM('CANCELADO','EN_CURSO','FINALIZADO','PROXIMO'), created_at DATETIME(6)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS resenas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, usuario_id BIGINT NOT NULL, cancha_id BIGINT NOT NULL,
    calificacion INT, comentario TEXT, fecha DATETIME(6),
    CONSTRAINT fk_cg_resena_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    CONSTRAINT fk_cg_resena_cancha FOREIGN KEY (cancha_id) REFERENCES canchas(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS blog (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, titulo VARCHAR(200) NOT NULL, contenido TEXT NOT NULL,
    autor_id BIGINT NOT NULL, categoria VARCHAR(255), imagen_url VARCHAR(255), vistas INT, fecha_publicacion DATETIME(6),
    CONSTRAINT fk_cg_blog_usuario FOREIGN KEY (autor_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS grupos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, descripcion TEXT,
    creador_id BIGINT NOT NULL, deporte VARCHAR(255), max_integrantes INT, fecha_creacion DATETIME(6),
    CONSTRAINT fk_cg_grupo_usuario FOREIGN KEY (creador_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS grupo_miembros (
    grupo_id BIGINT NOT NULL, usuario_id BIGINT NOT NULL, rol ENUM('ADMIN','MIEMBRO'), fecha_ingreso DATETIME(6),
    PRIMARY KEY (grupo_id,usuario_id),
    CONSTRAINT fk_cg_miembro_grupo FOREIGN KEY (grupo_id) REFERENCES grupos(id),
    CONSTRAINT fk_cg_miembro_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS demo_cargas (version VARCHAR(255) NOT NULL PRIMARY KEY) ENGINE=InnoDB;

DROP PROCEDURE IF EXISTS cg_migrar_pagos_250;
DELIMITER $$
CREATE PROCEDURE cg_migrar_pagos_250()
BEGIN
    DECLARE nombre_indice VARCHAR(64);
    IF @cg_modo = 'actualiza24' AND EXISTS (SELECT 1 FROM information_schema.TABLES
               WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pagos') THEN
        -- Mantener un índice de soporte para la FK antes de quitar la unicidad.
        IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS
               WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pagos'
                 AND INDEX_NAME = 'ix_pago_reserva') THEN
            CREATE INDEX ix_pago_reserva ON pagos (reserva_id);
        END IF;
        SELECT MIN(candidate.INDEX_NAME) INTO nombre_indice FROM (
            SELECT INDEX_NAME FROM information_schema.STATISTICS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pagos'
              AND NON_UNIQUE = 0 AND INDEX_NAME <> 'PRIMARY'
            GROUP BY INDEX_NAME HAVING COUNT(*) = 1 AND MAX(COLUMN_NAME) = 'reserva_id'
        ) AS candidate;
        WHILE nombre_indice IS NOT NULL DO
            SET @cg_migrar = CONCAT('ALTER TABLE pagos DROP INDEX `', REPLACE(nombre_indice, '`', '``'), '`');
            PREPARE cg_sentencia FROM @cg_migrar;
            EXECUTE cg_sentencia;
            DEALLOCATE PREPARE cg_sentencia;
            SELECT MIN(candidate.INDEX_NAME) INTO nombre_indice FROM (
                SELECT INDEX_NAME FROM information_schema.STATISTICS
                WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pagos'
                  AND NON_UNIQUE = 0 AND INDEX_NAME <> 'PRIMARY'
                GROUP BY INDEX_NAME HAVING COUNT(*) = 1 AND MAX(COLUMN_NAME) = 'reserva_id'
            ) AS candidate;
        END WHILE;
    END IF;
END$$
DELIMITER ;
CALL cg_migrar_pagos_250();
DROP PROCEDURE cg_migrar_pagos_250;

DROP PROCEDURE IF EXISTS cg_carga_demo_260;
DELIMITER $$
CREATE PROCEDURE cg_carga_demo_260()
carga: BEGIN
    DECLARE hoy DATE DEFAULT DATE(UTC_TIMESTAMP() - INTERVAL 5 HOUR);
    DECLARE ahora DATETIME DEFAULT UTC_TIMESTAMP() - INTERVAL 5 HOUR;
    DECLARE clave VARCHAR(255) DEFAULT '{bcrypt}$2b$10$4jMy5UZCij3M35u4UKWEROC6bES2kt7YPbl0rw0o2Ku5ckaZgB4YO';
    DECLARE i INT DEFAULT 1;
    DECLARE j INT DEFAULT 1;
    DECLARE dia DATE;
    DECLARE turno DATETIME;
    DECLARE reserva_id_generada BIGINT;
    DECLARE venta_id_generada BIGINT;
    DECLARE pago_id_generado BIGINT;
    DECLARE cierre_id_generado BIGINT;
    DECLARE cajero BIGINT;
    DECLARE tarifa DECIMAL(10,2);
    DECLARE cliente BIGINT;
    DECLARE cliente_nombre VARCHAR(100);
    DECLARE cliente_apellido VARCHAR(100);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF @cg_modo <> 'demo' THEN LEAVE carga; END IF;
    START TRANSACTION;
    IF COALESCE(DATABASE(), '') <> 'canchago' OR EXISTS (SELECT 1 FROM usuarios)
        OR EXISTS (SELECT 1 FROM sedes) OR EXISTS (SELECT 1 FROM canchas)
        OR EXISTS (SELECT 1 FROM horarios_cancha) OR EXISTS (SELECT 1 FROM reservas)
        OR EXISTS (SELECT 1 FROM pagos) OR EXISTS (SELECT 1 FROM productos)
        OR EXISTS (SELECT 1 FROM ventas) OR EXISTS (SELECT 1 FROM eventos)
        OR EXISTS (SELECT 1 FROM cierres_caja) THEN
        ROLLBACK;
        SELECT 'Carga ficticia omitida: la base ya contiene registros.' AS resultado;
        LEAVE carga;
    END IF;

    INSERT INTO sedes (id,nombre,direccion,descripcion,estado,fecha_creacion) VALUES
        (1,'CanchaGO Lima','Av. Demostración 120, Lima','Sede ficticia para pruebas de mostrador.','ACTIVA',hoy - INTERVAL 125 DAY);
    INSERT INTO canchas (id,sede_id,nombre,tipo,descripcion,precio_hora,imagen_url,capacidad,estado,created_at) VALUES
        (1,1,'Fútbol 7 · Norte','Fútbol','Césped sintético e iluminación para turnos nocturnos.',95.00,'/img/canchas/futbol7.jpg',14,'DISPONIBLE',hoy - INTERVAL 125 DAY),
        (2,1,'Vóley · Central','Vóley','Cancha techada para entrenamientos y partidos.',70.00,'/img/canchas/voley.jpg',12,'DISPONIBLE',hoy - INTERVAL 125 DAY);
    INSERT INTO usuarios (id,dni,nombres,apellidos,email,telefono,password,rol,activo,fecha_registro,cancha_asignada_id) VALUES
        (1,'00000000','Administrador','Demo','admin@canchago.local','000000001',clave,'ADMIN',1,hoy - INTERVAL 120 DAY,NULL),
        (2,'10000001','Julia','Peña','cajero01@canchago.local','000000002',clave,'CAJERO',1,hoy - INTERVAL 118 DAY,1),
        (3,'10000002','Marco','Rojas','cajero02@canchago.local','000000003',clave,'CAJERO',1,hoy - INTERVAL 118 DAY,1),
        (4,'10000003','Elena','Vega','cajero03@canchago.local','000000004',clave,'CAJERO',1,hoy - INTERVAL 118 DAY,2),
        (5,'10000004','Diego','Torres','cajero04@canchago.local','000000005',clave,'CAJERO',1,hoy - INTERVAL 118 DAY,2);
    SET i = 1;
    WHILE i <= 15 DO
        SET cliente_nombre = ELT(i,'Ana','Mateo','Camila','Joaquín','Lucía','Valentina','Luis','Paula','Bruno','Sara','Daniel','Elisa','Renato','Clara','Hugo');
        SET cliente_apellido = ELT(i,'Lima','Vera','Reyes','Solís','Ramos','León','Cruz','Paz','Ríos','Flores','Gil','Núñez','Silva','Ruiz','Mora');
        INSERT INTO usuarios (id,dni,nombres,apellidos,email,telefono,password,rol,activo,fecha_registro)
            VALUES (5+i,CONCAT('20',LPAD(i,6,'0')),cliente_nombre,cliente_apellido,CONCAT('cliente',LPAD(i,2,'0'),'@canchago.local'),
                    LPAD(100+i,9,'0'),clave,'CLIENTE',1,DATE_SUB(hoy, INTERVAL (118-i) DAY));
        SET i = i+1;
    END WHILE;
    SET j = 1;
    WHILE j <= 2 DO
        SET i = 1;
        WHILE i <= 7 DO
            INSERT INTO horarios_cancha (cancha_id,dia_semana,hora_inicio,hora_fin,tipo,activo)
                VALUES (j,ELT(i,'MONDAY','TUESDAY','WEDNESDAY','THURSDAY','FRIDAY','SATURDAY','SUNDAY'),'08:00:00','23:00:00','REGULAR',1);
            SET i = i+1;
        END WHILE;
        SET j = j+1;
    END WHILE;
    INSERT INTO horarios_cancha (cancha_id,fecha_especifica,hora_inicio,hora_fin,tipo,activo)
        VALUES (2,hoy + INTERVAL 2 DAY,'13:00:00','15:00:00','BLOQUEO',1);
    INSERT INTO productos (id,nombre,precio,stock,categoria,estado,fecha_registro) VALUES
        (1,'Agua mineral 600 ml',3.50,110,'Bebidas',1,hoy - INTERVAL 120 DAY),
        (2,'Bebida isotónica',6.00,72,'Bebidas',1,hoy - INTERVAL 120 DAY),
        (3,'Alquiler de balón',10.00,24,'Accesorios',1,hoy - INTERVAL 110 DAY),
        (4,'Barra energética',4.50,64,'Snacks',1,hoy - INTERVAL 110 DAY),
        (5,'Toalla deportiva',14.00,18,'Accesorios',1,hoy - INTERVAL 80 DAY);
    INSERT INTO eventos (titulo,descripcion,fecha_evento,hora_inicio,hora_fin,ubicacion,capacidad,imagen_url,estado,created_at) VALUES
        ('Copa relámpago de fútbol','Equipos de siete y fase eliminatoria.',hoy + INTERVAL 12 DAY,'09:00:00','15:00:00','CanchaGO Lima · Norte',56,'/img/eventos/torneo-futbol.jpg','PROXIMO',ahora),
        ('Encuentro de vóley mixto','Jornada de partidos amistosos.',hoy + INTERVAL 19 DAY,'10:00:00','14:00:00','CanchaGO Lima · Central',48,'/img/canchas/voley.jpg','PROXIMO',ahora);

    -- Noventa días de actividad; un turno por cancha al día, medios alternados.
    SET i = 90;
    WHILE i >= 1 DO
        SET dia = DATE_SUB(hoy, INTERVAL i DAY);
        SET turno = TIMESTAMP(dia,'18:00:00');
        SET j = 1;
        WHILE j <= 2 DO
            SET cajero = IF(j=1,2,4) + MOD(i,2);
            SET cliente = 6 + MOD(i+j,15);
            SET tarifa = IF(j=1,95.00,70.00);
            INSERT INTO reservas (usuario_id,cancha_id,fecha_reserva,hora_inicio,hora_fin,estado,fecha_creacion,monto_total,tarifa_hora,cliente_presencial,telefono_presencial)
                VALUES (IF(MOD(i,3)=0,cajero,cliente),j,dia,'18:00:00','19:00:00','FINALIZADA',turno - INTERVAL 2 DAY,tarifa,tarifa,
                        IF(MOD(i,3)=0,'Invitado de mostrador',NULL),IF(MOD(i,3)=0,'000222333',NULL));
            SET reserva_id_generada = LAST_INSERT_ID();
            INSERT INTO pagos (reserva_id,operador_id,metodo_pago,monto,estado,fecha_pago,referencia)
                VALUES (reserva_id_generada,cajero,IF(MOD(i,2)=0,'EFECTIVO','YAPE_PLIN'),tarifa+7.00,'COMPLETADO',turno,CONCAT('PRUEBA-',reserva_id_generada));
            SET pago_id_generado = LAST_INSERT_ID();
            INSERT INTO ventas (fecha_venta,fecha_cobro,clave_operacion,pago_id,operador_id,total,modalidad,estado,reserva_id)
                VALUES (turno - INTERVAL 15 MINUTE,turno,UUID(),pago_id_generado,cajero,7.00,'CARGADA_A_CANCHA','PAGADA',reserva_id_generada);
            SET venta_id_generada = LAST_INSERT_ID();
            INSERT INTO venta_detalles (venta_id,producto_id,cantidad,precio_unitario,subtotal)
                VALUES (venta_id_generada,1,2,3.50,7.00);
            IF i <= 7 THEN
                INSERT INTO cierres_caja (operador_id,fecha_turno,cerrado_en,sin_medio)
                    VALUES (cajero,dia,turno + INTERVAL 4 HOUR,0);
                SET cierre_id_generado = LAST_INSERT_ID();
                INSERT INTO cierre_caja_detalles (cierre_id,orden,metodo,registrado,declarado) VALUES
                    (cierre_id_generado,0,'EFECTIVO',IF(MOD(i,2)=0,tarifa+7.00,0),IF(MOD(i,2)=0,tarifa+7.00,0)),
                    (cierre_id_generado,1,'YAPE_PLIN',IF(MOD(i,2)=1,tarifa+7.00,0),IF(MOD(i,2)=1,tarifa+7.00,0)),
                    (cierre_id_generado,2,'TRANSFERENCIA',0,0),(cierre_id_generado,3,'TARJETA',0,0);
            END IF;
            SET j = j+1;
        END WHILE;
        SET i = i-1;
    END WHILE;

    -- Movimientos de hoy y agenda de mañana para practicar sin depender de la hora.
    INSERT INTO ventas (fecha_venta,fecha_cobro,clave_operacion,operador_id,metodo_caja,total,modalidad,estado) VALUES
        (ahora,ahora,UUID(),2,'EFECTIVO',10.00,'DIRECTA','PAGADA'),
        (ahora,ahora,UUID(),4,'TARJETA',6.00,'DIRECTA','PAGADA');
    INSERT INTO venta_detalles (venta_id,producto_id,cantidad,precio_unitario,subtotal)
        SELECT id, IF(operador_id=2,3,2), 1, total, total FROM ventas WHERE modalidad='DIRECTA';
    INSERT INTO reservas (usuario_id,cancha_id,fecha_reserva,hora_inicio,hora_fin,estado,fecha_creacion,monto_total,tarifa_hora,cliente_presencial,telefono_presencial) VALUES
        (2,1,hoy + INTERVAL 1 DAY,'16:00:00','17:00:00','PENDIENTE',ahora,95.00,95.00,'Ariana Demostración','000123456'),
        (6,1,hoy + INTERVAL 1 DAY,'18:00:00','19:00:00','PENDIENTE',ahora,95.00,95.00,NULL,NULL),
        (4,2,hoy + INTERVAL 1 DAY,'16:00:00','17:00:00','PENDIENTE',ahora,70.00,70.00,'Daniel Demostración','000123457'),
        (7,2,hoy + INTERVAL 1 DAY,'18:00:00','19:00:00','PENDIENTE',ahora,70.00,70.00,NULL,NULL);
    COMMIT;
END$$
DELIMITER ;

CALL cg_carga_demo_260();
DROP PROCEDURE IF EXISTS cg_carga_demo_260;

SELECT rol, COUNT(*) AS cuentas FROM usuarios GROUP BY rol ORDER BY rol;
SELECT c.nombre AS cancha, COUNT(*) AS cajeros
FROM usuarios u JOIN canchas c ON c.id=u.cancha_asignada_id
WHERE u.rol='CAJERO' GROUP BY c.id,c.nombre ORDER BY c.nombre;
