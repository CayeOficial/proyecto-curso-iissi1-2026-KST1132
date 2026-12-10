-- 1. R.F.01. Permite al Encargado consultar únicamente los partes de trabajo pertenecientes al proyecto asignado
SELECT p.id AS parte_id, p.fecha, pr.nombre AS proyecto, pr.ubicacion
FROM partes p
JOIN proyectos pr ON p.proyecto_id = pr.id
WHERE pr.encargado_id = :id_encargado AND pr.estado = 'ACTIVO';


-- 2.R.F.03. Como Trabajador quiero poder consultar mi hora de entrada y de salida (**Detalle de parte**) en el **Parte de trabajo**
-- correspondiente.
SELECT p.fecha, dp.hora_entrada, dp.hora_salida, dp.turno 
FROM detalles_de_parte dp 
JOIN partes p ON dp.parte_id = p.id 
WHERE dp.trabajador_id = :id_trabajador AND dp.parte_id = :id_parte;


-- 3. R.F.04. Como Personal de Oficina quiero poder visualizar anotaciones en el **Detalle de parte** añadidas por el Trabajador
-- y que pueda ser visto por el Encargado.
SELECT u.nombre_completo AS trabajador, dp.notas, p.fecha
FROM detalles_de_parte dp
JOIN usuarios u ON dp.trabajador_id = u.id
JOIN partes p ON dp.parte_id = p.id
WHERE dp.notas IS NOT NULL
ORDER BY p.fecha;


-- 4. R.F.05. Como Personal de Oficina, quiero poder consultar de aquellos Trabajadores cuyo **Tipo de pago** sea **Por Producción**,
-- cuál ha sido su tarea desempeñada a lo largo de la jornada.
SELECT u.nombre_completo AS trabajador, p.fecha, dp.actividades_realizadas
FROM detalles_de_parte dp
JOIN usuarios u ON dp.trabajador_id = u.id
JOIN trabajadores t ON dp.trabajador_id = t.usuario_id
JOIN partes p ON dp.parte_id = p.id
WHERE t.tipo_pago = "PRODUCCION";
    

-- 5. R.F.06. Como Encargado quiero poder consultar **Incidencias** asociadas a un **Parte de trabajo** para llevar un registro de los
-- eventos inesperados que afectan al normal desarrollo del **Proyecto**, así como el trabajador asociado (si hay).
SELECT i.id AS inciencia_id, u.nombre_completo AS trabajador_implicado, p.fecha, i.hora, i.descripcion, pr.nombre AS proyecto
FROM incidencias i
JOIN partes p ON i.parte_id = p.id
JOIN proyectos pr ON p.proyecto_id = pr.id
LEFT JOIN usuarios u ON i.trabajador_id = u.id;


-- 6. R.F.07. Como Administrador quiero poder consultar cualquier **Parte de trabajo**, tanto de días anteriores como los del día actual,
-- para corregir errores si los hubiera.
SELECT p.nombre, pt.fecha
FROM partes pt
JOIN proyectos p ON p.id = pt.proyecto_id
ORDER BY fecha DESC;


-- 7. R.F.08. Como Personal de Oficina quiero poder consultar los equipos de trabajo que los Encargados crean, así como el vehículo que tienen asociado.
SELECT e.id AS equipo, e.matricula_vehiculo, u.nombre_completo AS trabajador,
    CASE
        WHEN ate.es_lider = TRUE THEN 'Sí'
        WHEN ate.es_lider = FALSE THEN 'No'
        ELSE NULL
    END AS es_lider
FROM equipos e 
LEFT JOIN asociaciones_trabajador_equipo ate ON ate.equipo_id = e.id
LEFT JOIN usuarios u ON ate.trabajador_id = u.id
ORDER BY e.id, ate.es_lider DESC;

 
-- 8. R.F.09. Como Trabajador, quiero poder consultar el historial de mis **Detalles de parte** de jornadas anteriores, incluyendo las horas de entrada y salida,
-- las anotaciones y las actividades asignadas, para comprobar las jornadas que he realizado y detectar posibles errores en mis registros.
SELECT u.nombre_completo AS trabajador, p.nombre AS proyecto, pt.fecha, dp.turno, dp.hora_entrada, dp.hora_salida, dp.actividades_realizadas, dp.notas
FROM detalles_de_parte dp
JOIN usuarios u ON u.id = dp.trabajador_id
JOIN partes pt ON pt.id = dp.parte_id
JOIN proyectos p ON p.id = pt.proyecto_id
ORDER BY fecha DESC;


-- 9. R.F.10. Como Encargado, quiero poder consultar la información del proyecto que tengo asignado, incluyendo su ubicación, 
-- estado y equipos asociados, para conocer la situación de la obra que gestiono.
SELECT pr.nombre, pr.ubicacion, pr.estado, e.id
FROM proyectos pr
JOIN equipos e ON pr.id = e.proyecto_id
WHERE pr.encargado_id = :id_encargado;


-- 10. R.F.11 Como Administrador, quiero poder consultar los registros de auditoría de los partes en un mes concreto, para asegurar
-- la validez legal de los datos.
SELECT *
FROM registros_auditoria ra
JOIN detalles_de_parte dp ON ra.detalle_de_parte_id = dp.id
JOIN partes p ON dp.parte_id = p.id
WHERE MONTH(p.fecha) = :mes AND YEAR(p.fecha) = :anio
ORDER BY p.fecha;