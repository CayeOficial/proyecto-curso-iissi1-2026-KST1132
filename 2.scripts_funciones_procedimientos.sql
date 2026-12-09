DELIMITER //

-- FUNCIONES

-- 1. Calcula el total de horas trabajadas por un trabajador en un mes y año
CREATE OR REPLACE FUNCTION calcular_horas_mes(
    p_trabajador_id INT,
    p_mes INT,
    p_anio INT
) RETURNS DECIMAL(10, 2)
READS SQL DATA
BEGIN
    DECLARE v_total_minutos INT DEFAULT 0;

    SELECT COALESCE(SUM(TIMESTAMPDIFF(MINUTE, d.hora_entrada, d.hora_salida)), 0)
    INTO v_total_minutos
    FROM detalles_de_parte d
    JOIN partes p ON d.parte_id = p.id
    WHERE d.trabajador_id = p_trabajador_id
      AND MONTH(p.fecha) = p_mes
      AND YEAR(p.fecha) = p_anio
      AND d.hora_salida IS NOT NULL;

    RETURN ROUND(v_total_minutos / 60.0, 2);
END //

-- 2. Cuenta el número de jornadas (días asistidos) de un trabajador en un mes y año
CREATE OR REPLACE FUNCTION contar_jornadas_mes(
    p_trabajador_id INT,
    p_mes INT,
    p_anio INT
) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_jornadas INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_jornadas
    FROM detalles_de_parte d
    JOIN partes p ON d.parte_id = p.id
    WHERE d.trabajador_id = p_trabajador_id
      AND MONTH(p.fecha) = p_mes
      AND YEAR(p.fecha) = p_anio;

    RETURN v_jornadas;
END //

-- 3. Comprueba si un trabajador está asignado a un proyecto a través de algún equipo
CREATE OR REPLACE FUNCTION trabajador_asignado_a_proyecto(
    p_trabajador_id INT,
    p_proyecto_id INT
) RETURNS BOOLEAN
READS SQL DATA
BEGIN
    DECLARE v_existe INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_existe
    FROM asociaciones_trabajador_equipo ate
    JOIN equipos e ON ate.equipo_id = e.id
    WHERE ate.trabajador_id = p_trabajador_id
      AND e.proyecto_id = p_proyecto_id;

    RETURN v_existe > 0;
END //

-- 4. Devuelve el nombre completo del líder de un equipo
CREATE OR REPLACE FUNCTION obtener_lider_equipo(
    p_equipo_id INT
) RETURNS VARCHAR(255)
READS SQL DATA
BEGIN
    DECLARE v_nombre VARCHAR(255);

    SELECT u.nombre_completo
    INTO v_nombre
    FROM asociaciones_trabajador_equipo ate
    JOIN usuarios u ON ate.trabajador_id = u.id
    WHERE ate.equipo_id = p_equipo_id
      AND ate.es_lider = TRUE
    LIMIT 1;

    RETURN COALESCE(v_nombre, 'Sin líder asignado');
END //

-- 5. Cuenta el total de incidencias registradas en un proyecto
CREATE OR REPLACE FUNCTION contar_incidencias_proyecto(
    p_proyecto_id INT
) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(i.id)
    INTO v_total
    FROM incidencias i
    JOIN partes p ON i.parte_id = p.id
    WHERE p.proyecto_id = p_proyecto_id;

    RETURN v_total;
END //


-- PROCEDIMIENTOS

-- 1. Da de alta un trabajador completo
CREATE OR REPLACE PROCEDURE registrar_trabajador(
    IN p_nombre_completo VARCHAR(255),
    IN p_email VARCHAR(255),
    IN p_password VARCHAR(255),
    IN p_dni CHAR(9),
    IN p_nss CHAR(12),
    IN p_especialidad VARCHAR(255),
    IN p_tipo_pago ENUM('ADMINISTRACION', 'JORNADA', 'PRODUCCION')
)
BEGIN
    DECLARE v_usuario_id INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO usuarios (nombre_completo, email, password, dni) VALUES (p_nombre_completo, p_email, p_password, p_dni);

    SELECT id INTO v_usuario_id FROM usuarios WHERE email = p_email;

    INSERT INTO trabajadores (usuario_id, numero_seguridad_social, especialidad, tipo_pago)
    VALUES (v_usuario_id, p_nss, p_especialidad, p_tipo_pago);

    COMMIT;
END //

-- 2. Registra la entrada de un trabajador en el parte del día actual
CREATE OR REPLACE PROCEDURE fichar_entrada(
    IN p_trabajador_id INT,
    IN p_proyecto_id INT,
    IN p_turno ENUM('MAÑANA', 'TARDE'),
    IN p_hora_entrada TIME
)
BEGIN
    DECLARE v_estado_proyecto ENUM('ACTIVO', 'PAUSADO', 'FINALIZADO');
    DECLARE v_parte_id INT;
    DECLARE v_hora TIME;

    SET v_hora = COALESCE(p_hora_entrada, CURRENT_TIME());

    SELECT estado INTO v_estado_proyecto FROM proyectos WHERE id = p_proyecto_id;

    IF v_estado_proyecto IS NULL OR v_estado_proyecto != 'ACTIVO' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El proyecto no existe o no se encuentra ACTIVO.';
    END IF;

    IF NOT trabajador_asignado_a_proyecto(p_trabajador_id, p_proyecto_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El trabajador no está asignado a este proyecto.';
    END IF;

    IF (p_turno = 'MAÑANA' AND v_hora < '07:00:00') OR (p_turno = 'TARDE'  AND v_hora < '17:00:00') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error (R.N.01): La hora de entrada no puede ser anterior al inicio del turno.';
    END IF;

    SELECT id INTO v_parte_id FROM partes WHERE proyecto_id = p_proyecto_id AND fecha = CURRENT_DATE();

    IF v_parte_id IS NULL THEN
        INSERT INTO partes (proyecto_id, fecha) VALUES (p_proyecto_id, CURRENT_DATE());
        SELECT id INTO v_parte_id FROM partes WHERE proyecto_id = p_proyecto_id AND fecha = CURRENT_DATE();
    END IF;

    INSERT INTO detalles_de_parte (trabajador_id, parte_id, turno, hora_entrada)
    VALUES (p_trabajador_id, v_parte_id, p_turno, v_hora);
END //

-- 3. Registra la hora de salida y notas opcionales del trabajador en su jornada abierta de hoy
CREATE OR REPLACE PROCEDURE fichar_salida(
    IN p_trabajador_id INT,
    IN p_hora_salida TIME,
    IN p_notas TEXT
)
BEGIN
    DECLARE v_detalle_id INT;
    DECLARE v_hora_entrada TIME;
    DECLARE v_hora TIME;

    SET v_hora = COALESCE(p_hora_salida, CURRENT_TIME());

    SELECT d.id, d.hora_entrada INTO v_detalle_id, v_hora_entrada
    FROM detalles_de_parte d
    JOIN partes p ON d.parte_id = p.id
    WHERE d.trabajador_id = p_trabajador_id
      AND p.fecha = CURRENT_DATE()
      AND d.hora_salida IS NULL;

    IF v_detalle_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: No existe un Detalle de Parte abierto hoy para este trabajador o ya fue cerrado.';
    END IF;

    IF v_hora <= v_hora_entrada THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: La hora de salida debe ser posterior a la hora de entrada.';
    END IF;

    UPDATE detalles_de_parte
    SET hora_salida = v_hora,
        notas = COALESCE(p_notas, notas)
    WHERE id = v_detalle_id;
END //

-- 4. Registra una incidencia en el parte del día actual por parte del encargado del proyecto
CREATE OR REPLACE PROCEDURE registrar_incidencia(
    IN p_encargado_id INT,
    IN p_proyecto_id INT,
    IN p_trabajador_id INT,
    IN p_descripcion VARCHAR(255)
)
BEGIN
    DECLARE v_es_encargado INT DEFAULT 0;
    DECLARE v_parte_id INT;

    SELECT COUNT(*) INTO v_es_encargado FROM proyectos WHERE id = p_proyecto_id AND encargado_id = p_encargado_id;

    IF v_es_encargado = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: Solo el encargado asignado al proyecto puede registrar incidencias.';
    END IF;

    SELECT id INTO v_parte_id FROM partes
    WHERE proyecto_id = p_proyecto_id AND fecha = CURRENT_DATE();

    IF v_parte_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: No existe un parte de trabajo para el día actual en este proyecto.';
    END IF;

    INSERT INTO incidencias (parte_id, trabajador_id, hora, descripcion)
    VALUES (v_parte_id, p_trabajador_id, CURRENT_TIME(), p_descripcion);
END //

-- 5. Permite a un administrador corregir horas de entrada/salida en un detalle de parte 
CREATE OR REPLACE PROCEDURE corregir_horario_admin(
    IN p_admin_id INT,
    IN p_detalle_id INT,
    IN p_nueva_hora_entrada TIME,
    IN p_nueva_hora_salida TIME
)
BEGIN
    DECLARE v_es_admin INT DEFAULT 0;
    DECLARE v_hora_entrada_final TIME;
    DECLARE v_hora_salida_final TIME;

    -- Verificar que el usuario es Administrador
    SELECT COUNT(*) INTO v_es_admin FROM administradores
    WHERE usuario_id = p_admin_id;

    IF v_es_admin = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: Solo un Administrador puede modificar horas de entrada o salida.';
    END IF;

    SELECT COALESCE(p_nueva_hora_entrada, hora_entrada),
           COALESCE(p_nueva_hora_salida, hora_salida)
    INTO v_hora_entrada_final, v_hora_salida_final
    FROM detalles_de_parte
    WHERE id = p_detalle_id;

    IF v_hora_entrada_final IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El detalle de parte indicado no existe.';
    END IF;

    IF v_hora_salida_final IS NOT NULL AND v_hora_salida_final <= v_hora_entrada_final THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: La hora de salida debe ser posterior a la hora de entrada.';
    END IF;

    UPDATE detalles_de_parte
    SET hora_entrada = v_hora_entrada_final,
        hora_salida = v_hora_salida_final
    WHERE id = p_detalle_id;
END //

DELIMITER ;