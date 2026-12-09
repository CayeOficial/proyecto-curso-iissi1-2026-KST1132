-- Limpieza previa para poder reejecutar el script sin conflictos
DELETE FROM registros_auditoria;
DELETE FROM detalles_de_parte;
DELETE FROM incidencias;
DELETE FROM asociaciones_trabajador_equipo;
DELETE FROM equipos;
DELETE FROM partes;
DELETE FROM proyectos;
DELETE FROM trabajadores;
DELETE FROM encargados;
DELETE FROM administradores;
DELETE FROM usuarios;

INSERT INTO usuarios (nombre_completo, email, password, dni) VALUES
('Carlos Mendoza Ruiz', 'carlos.mendoza@constructora.es', 'pass1234', '12345678A'),
('Laura Sánchez Gómez', 'laura.sanchez@constructora.es', 'pass1234', '23456789B'),
('José Antonio Morales', 'jose.morales@constructora.es', 'pass1234', '34567890C'),
('Manuel Herrera Díaz', 'manuel.herrera@constructora.es', 'pass1234', '45678901D'),
('Elena Navarro Castro', 'elena.navarro@constructora.es', 'pass1234', '56789012E'),
('Alejandro García', 'alejandro.garcia@constructora.es', 'pass1234', '67890123F'),
('David López Fernández', 'david.lopez@constructora.es', 'pass1234', '78901234G'),
('Javier Martín Pérez', 'javier.martin@constructora.es', 'pass1234', '89012345H'),
('Raúl Jiménez Torres', 'raul.jimenez@constructora.es', 'pass1234', '90123456J'),
('Sergio Moreno Vargas', 'sergio.moreno@constructora.es', 'pass1234', '11223344K'),
('Pablo Romero Ortiz', 'pablo.romero@constructora.es', 'pass1234', '22334455L'),
('Daniel Castillo Gil', 'daniel.castillo@constructora.es', 'pass1234', '33445566M');

INSERT INTO administradores (usuario_id, departamento) VALUES
(1, 'Recursos Humanos y Nóminas'),
(2, 'Administración de Obra');

INSERT INTO encargados (usuario_id, telefono_corporativo) VALUES
(3, '612345678'),
(4, '623456789'),
(5, '711223344');

INSERT INTO trabajadores (usuario_id, numero_seguridad_social, especialidad, tipo_pago) VALUES
(6,  '411023456789', 'Albañilería', 'ADMINISTRACION'),
(7,  '411034567890', 'Electricidad', 'PRODUCCION'),
(8,  '411045678901', 'Fontanería', 'JORNADA'),
(9,  '111056789012', 'Encofrado', 'PRODUCCION'),
(10, '291067890123', 'Soldadura', 'ADMINISTRACION'),
(11, '411078901234', 'Pintura', 'JORNADA'),
(12, '141089012345', 'Ferralla', 'PRODUCCION');

INSERT INTO proyectos (encargado_id, nombre, ubicacion, estado) VALUES
(4, 'Rehabilitación Centro', 'Calle Susona, Sevilla', 'ACTIVO'),
(3, 'Construcción Faro de Ceuta', 'Monte Hacho, Ceuta', 'ACTIVO'),
(5, 'Construcción Urbanización Torremolinos', 'Avenida de los Manantiales, Torremolinos', 'PAUSADO'),
(3, 'Reforma Puente de Triana', 'Plaza del Altozano, Sevilla', 'FINALIZADO');

-- Equipos
INSERT INTO equipos (proyecto_id, matricula_vehiculo) VALUES
(1, '6767HYN'),
(1, '4821KLP'),
(2, '9034BDR'),
(3, '1256MNT');

INSERT INTO asociaciones_trabajador_equipo (trabajador_id, equipo_id, es_lider) VALUES
(6,  1, TRUE),
(7,  1, FALSE),
(8,  2, TRUE),
(9,  2, FALSE),
(10, 3, TRUE),
(11, 3, FALSE),
(12, 4, TRUE);

INSERT INTO partes (proyecto_id, fecha) VALUES
(1, '2026-07-06'),
(1, '2026-07-07'),
(2, '2026-07-06'),
(1, CURRENT_DATE()),
(2, CURRENT_DATE());

INSERT INTO detalles_de_parte (trabajador_id, parte_id, turno, hora_entrada, hora_salida, actividades_realizadas, notas) VALUES
(6,  1, 'MAÑANA', '07:15:00', '15:10:00', NULL, 'Trabajo completado en planta baja'),
(7,  1, 'MAÑANA', '07:05:00', '15:00:00', 'Instalación de 18 puntos de luz y cuadro secundario', 'Faltan canaletas para mañana'),
(8,  1, 'TARDE',  '17:00:00', '22:15:00', NULL, NULL),
(9,  1, 'TARDE',  '17:10:00', '22:00:00', 'Encofrado de 12 m2 en muro norte', 'Lluvia ligera a última hora'),
(6,  2, 'MAÑANA', '07:00:00', '15:00:00', NULL, 'Revisión de fachada'),
(7,  2, 'MAÑANA', '07:10:00', '15:20:00', 'Cableado completo de segunda planta', NULL),
(10, 3, 'MAÑANA', '07:20:00', '15:00:00', NULL, 'Soldadura de barandilla exterior'),
(11, 3, 'MAÑANA', '07:05:00', '14:55:00', NULL, NULL),
(6,  4, 'MAÑANA', '07:05:00', NULL,       NULL, NULL),
(7,  4, 'MAÑANA', '07:00:00', '15:05:00', 'Colocación de 10 focos LED en pasillo', 'Sin incidencias'),
(10, 5, 'MAÑANA', '07:15:00', NULL,       NULL, NULL);

INSERT INTO incidencias (parte_id, trabajador_id, hora, descripcion) VALUES
(4, 7,    '10:30:00', 'Corte temporal de suministro eléctrico en planta baja durante 40 minutos'),
(4, NULL, '12:15:00', 'Retraso en la llegada del camión de cemento por tráfico en el centro'),
(5, 10,   '09:45:00', 'Avería en el grupo electrógeno portátil del equipo de soldadura');

INSERT INTO registros_auditoria (detalle_de_parte_id, fecha_ejecucion, hora_ejecucion, clave_modificada, valor_antiguo, valor_nuevo) VALUES
(1, '2026-07-06', '16:10:00', 'hora_salida',  '15:00:00', '15:10:00'),
(2, '2026-07-06', '16:15:00', 'hora_entrada', '07:20:00', '07:05:00'),
(7, '2026-07-07', '09:05:00', 'hora_entrada', '07:45:00', '07:20:00');