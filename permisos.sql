-- Configuracion de permisos del sistema CEMSE
-- Ejecutar como administrador de MariaDB.
-- Reemplazar la contraseña de ejemplo antes de ejecutar.

CREATE USER 'cemse_app'@'127.0.0.1'
IDENTIFIED BY 'TU_CONTRASENA_SEGURA';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.instituciones
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.encargados
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.pasantes
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.participantes
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE
ON cemse_asistencias_prototipo.talleres
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.sesiones
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.inscripciones
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE, DELETE
ON cemse_asistencias_prototipo.asistencias
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT
ON cemse_asistencias_prototipo.roles
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT, UPDATE
ON cemse_asistencias_prototipo.usuarios
TO 'cemse_app'@'127.0.0.1';

GRANT SELECT, INSERT
ON cemse_asistencias_prototipo.auditoria
TO 'cemse_app'@'127.0.0.1';

-- Verificacion de permisos asignados
SHOW GRANTS FOR 'cemse_app'@'127.0.0.1';
