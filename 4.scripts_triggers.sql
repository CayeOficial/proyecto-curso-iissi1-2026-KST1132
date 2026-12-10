DELIMITER //

-- TRIGGERS

-- 1. R.N.09. Un equipo solo puede tener un único Trabajador designado como líder de forma simultánea.
CREATE OR REPLACE TRIGGER t_lider_unico_por_equipo
BEFORE INSERT OR UPDATE ON asociaciones_trabajador_equipo FOR EACH ROW
BEGIN
    DECLARE v_existe_lider INT DEFAULT 0;

    IF NEW.es_lider = TRUE THEN
        SELECT COUNT(*) INTO v_existe_lider FROM asociaciones_trabajador_equipo ate
        WHERE ate.equipo_id = NEW.equipo_id AND ate.es_lider = TRUE AND ate.trabajador_id != NEW.trabajador_id;

        IF v_existe_lider != 0 THEN
            SIGNAL SQLSTATE '45009' SET MESSAGE_TEXT = 'Error: Un equipo solo puede tener un único Trabajador designado como líder de forma simultánea.';
        END IF;
    END IF;
END //

-- 2. R.N.08. Un mismo Encargado no puede gestionar más de un Proyecto activo de manera simultánea.
CREATE OR REPLACE TRIGGER t_proyecto_unico_por_encargado
BEFORE INSERT OR UPDATE ON proyectos FOR EACH ROW
BEGIN
    DECLARE v_lidera_otro_proyecto INT DEFAULT 0;

    IF NEW.encargado_id IS NOT NULL AND NEW.estado = 'ACTIVO' THEN
        SELECT COUNT(*) INTO v_lidera_otro_proyecto FROM proyectos p
        WHERE p.encargado_id = NEW.encargado_id AND p.estado = 'ACTIVO' AND p.id != NEW.id;

        IF v_lidera_otro_proyecto != 0 THEN
            SIGNAL SQLSTATE '45008' SET MESSAGE_TEXT = 'Error: El encargado especificado ya está liderando otro proyecto activo.';
        END IF;
    END IF;
END //

-- 3. R.N.05. Los Encargados deben rellenar el atributo "actividades" solo de aquellos usuarios que tienen pago Por Producción.
CREATE OR REPLACE TRIGGER t_campo_actividades_solo_para_usuarios_con_pago_por_produccion
BEFORE INSERT OR UPDATE ON detalles_de_parte FOR EACH ROW
BEGIN
    DECLARE v_tipo_pago ENUM('ADMINISTRACION', 'JORNADA', 'PRODUCCION');

    SELECT tipo_pago INTO v_tipo_pago FROM trabajadores t
    WHERE t.usuario_id = NEW.trabajador_id;

    IF v_tipo_pago != "PRODUCCION" AND NEW.actividades_realizadas IS NOT NULL THEN
        SIGNAL SQLSTATE '45005' SET MESSAGE_TEXT = 'Error: No se puede rellenar el campo Actividades Realizadas de un trabajador que no tiene el tipo de pago PRODUCCION';
    END IF;
END //

-- 4. R.N.04. Los Trabajadores solo pueden registrar una jornada en un día concreto. No pueden estar en dos **Proyectos** distintos en el mismo día.
CREATE OR REPLACE TRIGGER t_solo_una_jornada_laboral_por_dia
BEFORE INSERT OR UPDATE ON detalles_de_parte FOR EACH ROW
BEGIN
    DECLARE v_ya_registrado INT DEFAULT 0;

    SELECT COUNT(*) INTO v_ya_registrado FROM detalles_de_parte d
    JOIN partes p ON (p.id = d.parte_id)
    WHERE d.trabajador_id = NEW.trabajador_id AND p.fecha = (SELECT fecha FROM partes WHERE id = NEW.parte_id) AND d.id != NEW.id;

    IF v_ya_registrado != 0 THEN
        SIGNAL SQLSTATE '45004' SET MESSAGE_TEXT = 'Error: Ya se ha registrado una jornada para el trabajador ese día';
    END IF;
END //

-- 5. R.N.02. Se creará un registro de auditoría correspondiente para guardar el valor anterior modificado.
CREATE OR REPLACE TRIGGER t_crear_registro_auditoria
AFTER UPDATE ON detalles_de_parte FOR EACH ROW
BEGIN
    IF NOT (OLD.trabajador_id <=> NEW.trabajador_id) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'trabajador_id', OLD.trabajador_id, NEW.trabajador_id);
    END IF;

    IF NOT (OLD.parte_id <=> NEW.parte_id) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'parte_id', OLD.parte_id, NEW.parte_id);
    END IF;

    IF NOT (OLD.turno <=> NEW.turno) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'turno', OLD.turno, NEW.turno);
    END IF;

    IF NOT (OLD.hora_entrada <=> NEW.hora_entrada) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'hora_entrada', OLD.hora_entrada, NEW.hora_entrada);
    END IF;

    IF NOT (OLD.hora_salida <=> NEW.hora_salida) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'hora_salida', OLD.hora_salida, NEW.hora_salida);
    END IF;

    IF NOT (OLD.actividades_realizadas <=> NEW.actividades_realizadas) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'actividades_realizadas', OLD.actividades_realizadas, NEW.actividades_realizadas);
    END IF;

    IF NOT (OLD.notas <=> NEW.notas) THEN
        INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo)
        VALUES (NEW.id, CURRENT_DATE(), CURRENT_TIME(), 'notas', OLD.notas, NEW.notas);
    END IF;
END //

-- 6. R.N.01. Turnos de trabajo
CREATE OR REPLACE TRIGGER t_validar_hora_entrada
BEFORE INSERT OR UPDATE ON detalles_de_parte FOR EACH ROW
BEGIN
    IF NEW.turno = 'MAÑANA' AND NEW.hora_entrada < '07:00:00' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: En el turno de MAÑANA no se puede registrar una hora de entrada anterior a las 07:00.';
    END IF;

    IF NEW.turno = 'TARDE' AND NEW.hora_entrada < '17:00:00' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: En el turno de TARDE no se puede registrar una hora de entrada anterior a las 17:00.';
    END IF;
END //

DELIMITER ;
