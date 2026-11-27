USE cemse_asistencias_prototipo;

-- Creacion de los roles del sistema
INSERT INTO roles (nombre)
VALUES
    ('administrador'),
    ('encargado'),
    ('pasante'),
    ('participante')
ON DUPLICATE KEY UPDATE nombre = roles.nombre;

-- Verificar los roles registrados
SELECT * FROM roles;
