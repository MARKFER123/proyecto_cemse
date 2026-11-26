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

-- 6. Control de cupos
SELECT t.nombre AS taller,
       t.cupo_maximo,
       COUNT(i.id_inscripcion) AS inscritos,
       CASE
           WHEN t.estado IN ('FINALIZADO', 'CANCELADO')
               THEN 'Cerrado'
           WHEN t.cupo_maximo IS NULL
               THEN 'Sin limite'
           ELSE GREATEST(
               t.cupo_maximo - COUNT(i.id_inscripcion), 0
           )
       END AS disponibles
FROM talleres t
LEFT JOIN inscripciones i
ON t.id_taller = i.id_taller
AND i.estado = 'INSCRITO'
GROUP BY t.id_taller, t.nombre,
         t.cupo_maximo, t.estado;
