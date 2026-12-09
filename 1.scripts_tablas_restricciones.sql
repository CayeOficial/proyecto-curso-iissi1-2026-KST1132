DROP TABLE IF EXISTS registros_auditoria;
DROP TABLE IF EXISTS detalles_de_parte;
DROP TABLE IF EXISTS incidencias;
DROP TABLE IF EXISTS asociaciones_trabajador_equipo;
DROP TABLE IF EXISTS equipos;
DROP TABLE IF EXISTS partes;
DROP TABLE IF EXISTS proyectos;
DROP TABLE IF EXISTS trabajadores;
DROP TABLE IF EXISTS encargados;
DROP TABLE IF EXISTS administradores;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre_completo VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE CONSTRAINT email_valido CHECK
        (email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$'),
    password VARCHAR(255) NOT NULL,
    dni CHAR(9) NOT NULL CONSTRAINT dni_valido CHECK
        (dni REGEXP '^[0-9]{8}[A-Z]$')
);

CREATE TABLE administradores (
    usuario_id INT PRIMARY KEY,
    departamento VARCHAR(255) NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE encargados (
    usuario_id INT PRIMARY KEY,
    telefono_corporativo CHAR(9) NOT NULL CONSTRAINT telefono_valido CHECK
        (telefono_corporativo REGEXP '^[6789][0-9]{8}$'),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE trabajadores (
    usuario_id INT PRIMARY KEY,
    numero_seguridad_social CHAR(12) NOT NULL UNIQUE CONSTRAINT nss_valido CHECK
        (numero_seguridad_social REGEXP '^(0[1-9]|[1-4][0-9]|5[0-3]|66)[0-9]{10}$'),
    especialidad VARCHAR(255) NOT NULL,
    tipo_pago ENUM ('ADMINISTRACION', 'JORNADA', 'PRODUCCION') NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE proyectos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    encargado_id INT,
    nombre VARCHAR(255) NOT NULL,
    ubicacion VARCHAR(255) NOT NULL,
    estado ENUM ('ACTIVO', 'PAUSADO', 'FINALIZADO') NOT NULL, 
    FOREIGN KEY (encargado_id) REFERENCES encargados(usuario_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE partes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    proyecto_id INT NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (proyecto_id) REFERENCES proyectos(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
    UNIQUE (proyecto_id, fecha)
);

CREATE TABLE equipos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    proyecto_id INT,
    matricula_vehiculo varchar(7) NOT NULL CONSTRAINT matricula_valida CHECK
        (matricula_vehiculo REGEXP '^[0-9]{4}[BCDFGHJKLMNPQRSTVWXYZ]{3}$'),
    FOREIGN KEY (proyecto_id) REFERENCES proyectos(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE asociaciones_trabajador_equipo (
    trabajador_id INT NOT NULL,
    equipo_id INT NOT NULL,
    es_lider BOOLEAN NOT NULL, -- Hay que hacer un trigger para esto, Luca
    PRIMARY KEY (trabajador_id, equipo_id),
    FOREIGN KEY (trabajador_id) REFERENCES trabajadores(usuario_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (equipo_id) REFERENCES equipos(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE incidencias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    parte_id INT NOT NULL,
    trabajador_id INT,
    hora TIME NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    FOREIGN KEY (parte_id) REFERENCES partes(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (trabajador_id) REFERENCES trabajadores(usuario_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
        
);

CREATE TABLE detalles_de_parte (
    id INT PRIMARY KEY AUTO_INCREMENT,
    trabajador_id INT NOT NULL,
    parte_id INT NOT NULL,
    turno ENUM ('MAÑANA', 'TARDE') NOT NULL,
    hora_entrada TIME NOT NULL DEFAULT (CURRENT_TIME()),
    hora_salida TIME,
    actividades_realizadas TEXT,
    notas TEXT,
    FOREIGN KEY (trabajador_id) REFERENCES trabajadores(usuario_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (parte_id) REFERENCES partes(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE registros_auditoria ( -- HAY QUE HACER 80 TRIGGERS PARA ESTO
    id INT PRIMARY KEY AUTO_INCREMENT,
    detalle_de_parte_id INT NOT NULL,
    fecha_ejecucion DATE NOT NULL DEFAULT (CURRENT_DATE()),
    hora_ejecucion TIME NOT NULL DEFAULT (CURRENT_TIME()),
    clave_modificada VARCHAR(255) NOT NULL, -- Hay que hacer otro trigger para esto con la tabla de Information Schema
    valor_antiguo LONGTEXT,
    valor_nuevo LONGTEXT,
    FOREIGN KEY (detalle_de_parte_id) REFERENCES detalles_de_parte(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);