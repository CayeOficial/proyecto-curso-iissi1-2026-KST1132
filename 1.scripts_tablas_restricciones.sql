DROP TABLE IF EXISTS registro_auditoria;
DROP TABLE IF EXISTS detalle_de_parte;
DROP TABLE IF EXISTS incidencias;
DROP TABLE IF EXISTS asociacion_trabajador_equipo;
DROP TABLE IF EXISTS equipo;
DROP TABLE IF EXISTS partes;
DROP TABLE IF EXISTS proyectos;
DROP TABLE IF EXISTS trabajadores;
DROP TABLE IF EXISTS encargados;
DROP TABLE IF EXISTS administradores;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre_completo VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL CONSTRAINT email_valido CHECK
        REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
    password VARCHAR NOT NULL,
    dni CHAR(9) NOT NULL CONSTRAINT dni_valido CHECK
        REGEXP '^[0-9]{8}[A-Z]$',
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
    telefono_corporativo CHAR(9) CONSTRAINT telefono_valido HECK
        REGEXP '^[6789][0-9]{8}$',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE trabajadores (
    usuario_id INT PRIMARY KEY,
    numero_seguridad_social CHAR(12) NOT NULL CONSTRAINT nss_valido CHECK
        REGEXP '^(0[1-9]|[1-4][0-9]|5[0-3]|66)[0-9]{10}$',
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
    FOREIGN KEY (encargado_id) REFERENCES encargados(id)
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
);

CREATE TABLE equipos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    proyecto_id INT,
    matricula_vehiculo varchar(7) NOT NULL CONSTRAINT matricula_valida CHECK
        REGEXP '^[0-9]{4}[BCDFGHJKLMNPQRSTVWXYZ]{3}$',
    FOREIGN KEY (proyecto_id) REFERENCES proyectos(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE asociacion_trabajador_equipo (
    trabajador_id INT NOT NULL,
    equipo_id INT NOT NULL,
    es_lider BOOLEAN NOT NULL, -- Hay que hacer un trigger para esto, Luca
    PRIMARY KEY (trabajador_id, equipo_id),
    FOREIGN KEY (trabajador_id) REFERENCES trabajadores(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (equipo_id) REFERENCES equipos(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
)

CREATE TABLE incidencias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    parte_id INT NOT NULL,
    trabajador_id INT,
    hora TIME NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    FOREIGN KEY (parte_id) REFERENCES partes(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (trabajador_id) REFERENCES trabajadores(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
        
);

CREATE TABLE detalle_de_parte (
    id INT PRIMARY KEY AUTO_INCREMENT,
    trabajador_id INT NOT NULL,
    parte_id INT NOT NULL,
    turno ENUM ('MAÑANA', 'TARDE') NOT NULL,
    hora_entrada TIME NOT NULL DEFAULT CURRENT_TIME(),
    hora_salida TIME,
    actividades_realizadas TEXT,
    notas TEXT,
    FOREIGN KEY (trabajador_id) REFERENCES trabajadores(id)
        ON UPDATE CASCADE
    FOREIGN KEY (parte_id) REFERENCES partes(id)
        ON UPDATE CASCADE
);

CREATE TABLE registro_auditoria ( -- HAY QUE HACER 80 TRIGGERS PARA ESTO
    id INT PRIMARY KEY AUTO_INCREMENT,
    detalle_de_parte_id INT NOT NULL,
    fecha_ejecucion DATE NOT NULL DEFAULT CURRENT_DATE(),
    clave_modificacada VARCHAR(255) NOT NULL, -- Hay que hacer otro trigger para esto con la tabla de Information Schema
    valor_antiguo LONGTEXT NOT NULL,
    valor_nuevo LONGTEXT NOT NULL,
    motivo_cambio TEXT NOT NULL,
    FOREIGN KEY (detalle_de_parte_id) REFERENCES detalle_de_parte(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);