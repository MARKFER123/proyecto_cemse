USE cemse_asistencias_prototipo;

-- 1. Cantidad de participantes registrados
SELECT COUNT(*) AS total_participantes
FROM participantes;

-- 2. Talleres y sus encargados
SELECT t.nombre AS taller,
       e.nombres,
       e.apellido_paterno
FROM talleres t
INNER JOIN encargados e
ON t.id_encargado = e.id_encargado;

-- 3. Pasantes y talleres asignados
SELECT DISTINCT p.nombres,
       p.apellido_paterno,
       t.nombre AS taller
FROM pasantes p
INNER JOIN sesiones s
ON p.id_pasante = s.id_pasante
INNER JOIN talleres t
ON s.id_taller = t.id_taller
WHERE s.estado <> 'CANCELADA'
AND t.estado <> 'CANCELADO';

-- 4. Cantidad de inscritos por taller
SELECT t.nombre AS taller,
       COUNT(i.id_inscripcion) AS inscritos
FROM talleres t
LEFT JOIN inscripciones i
ON t.id_taller = i.id_taller
AND i.estado = 'INSCRITO'
GROUP BY t.id_taller, t.nombre;

-- 5. Cantidad de asistencias por estado
SELECT estado, COUNT(*) AS cantidad
FROM asistencias
GROUP BY estado;

-- 6. Control de cupos referenciales
SELECT t.nombre AS taller,
       t.cupo_maximo,
       COUNT(i.id_inscripcion) AS inscritos,
       CASE
           WHEN t.estado IN ('FINALIZADO', 'CANCELADO')
               THEN 'Cerrado'
           WHEN t.cupo_maximo IS NULL
               THEN 'Sin limite'
           WHEN COUNT(i.id_inscripcion) > t.cupo_maximo
               THEN CONCAT('Exceso: ',
                   COUNT(i.id_inscripcion) - t.cupo_maximo)
           WHEN COUNT(i.id_inscripcion) = t.cupo_maximo
               THEN 'Completo'
           ELSE CONCAT(
               t.cupo_maximo - COUNT(i.id_inscripcion),
               ' disponibles'
           )
       END AS situacion
FROM talleres t
LEFT JOIN inscripciones i
ON t.id_taller = i.id_taller
AND i.estado = 'INSCRITO'
GROUP BY t.id_taller, t.nombre,
         t.cupo_maximo, t.estado;

-- 7. Historial de auditoria del sistema
SELECT correo,
       rol,
       accion,
       modulo,
       descripcion,
       resultado,
       fecha_creacion
FROM auditoria
ORDER BY fecha_creacion DESC, id_auditoria DESC;

-- 8. Operaciones fallidas del sistema
SELECT correo,
       rol,
       accion,
       descripcion,
       fecha_creacion
FROM auditoria
WHERE resultado = 'FALLIDO'
ORDER BY fecha_creacion DESC;

-- 9. Cantidad de operaciones por rol
SELECT rol,
       accion,
       COUNT(*) AS total
FROM auditoria
GROUP BY rol, accion
ORDER BY rol, total DESC;

-- 10. Talleres cancelados mediante eliminacion logica
SELECT id_taller,
       nombre,
       estado,
       fecha_actualizacion
FROM talleres
WHERE estado = 'CANCELADO';

-- 11. Talleres que superaron su cupo referencial
SELECT t.nombre AS taller,
       t.cupo_maximo,
       COUNT(i.id_inscripcion) AS inscritos,
       COUNT(i.id_inscripcion) - t.cupo_maximo AS exceso
FROM talleres t
INNER JOIN inscripciones i
ON t.id_taller = i.id_taller
WHERE i.estado = 'INSCRITO'
AND t.cupo_maximo IS NOT NULL
GROUP BY t.id_taller, t.nombre, t.cupo_maximo
HAVING inscritos > t.cupo_maximo;
