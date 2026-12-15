# Documentación Técnica — CEMSE_MVCexp

**Proyecto Integrador I · Universidad Privada Franz Tamayo (UNIFRANZ) · Sede La Paz, Bolivia**  
**Caso de referencia académica:** Centro de Multiservicios Educativos (CEMSE) – Sede La Paz  
**Equipo:** Fernando Luis Ángel Arias Cayujra, Anderson Luis Arismendi Choque, Mario Alejandro Fanola Rodriguez y Matias Brayam Quispe Flores

---

## 1. Stack tecnológico

| Herramienta | Función en el proyecto |
| :--- | :--- |
| **Python 3** | Lenguaje principal; implementa la arquitectura MVC en 26 archivos `.py`. |
| **Tkinter y ttk** | Interfaz gráfica de escritorio, navegación lateral por rol, diálogos y 4 gráficas interactivas en `Canvas`. |
| **MariaDB 10.11.16 (XAMPP)** | Motor relacional local (`127.0.0.1:3306`) que aloja las 11 tablas, claves foráneas, restricciones `UNIQUE` y auditoría. |
| **PyMySQL** | Conector oficial para consultas parametrizadas (`%s`), `DictCursor` y transacciones `commit`/`rollback`. |
| **MySQL Workbench** | Modelado visual del esquema entidad–relación de 11 tablas (`cemse_asistencias_prototipo.mwb`). |
| **phpMyAdmin** | Administración local, consultas de verificación y exportación de respaldos SQL. |
| **Bibliotecas estándar Python** | `hashlib` y `secrets` (`PBKDF2-SHA256`), `datetime`, `re`, `csv`, `zipfile`/`zlib` (exportación nativa `.xlsx` e imágenes), `collections.Counter` y `unittest`. |

---

## 2. Arquitectura Modelo–Vista–Controlador (MVC — 26 archivos Python)

La aplicación separa la interfaz de la lógica y del acceso a datos: ningún archivo de `vista/` ejecuta consultas SQL directamente.

| Capa / Paquete | Archivos (Total: 26) | Responsabilidad |
| :--- | :--- | :--- |
| **Entrada (raíz)** | `main.py` (1) | Inicia `CEMSEApp` y provee comandos CLI (`--crear-admin`, `--recuperar-admin`). |
| **Modelo (`modelo/`)** | `__init__.py`, `catalogo.py`, `conexion.py`, `base_datos.py`, `validaciones.py`, `seguridad.py`, `estadisticas.py`, `exportar_excel.py`, `imagenes.py`, `utilidades.py` (10) | Esquemas, conexión y transacciones MariaDB, validación de campos y relaciones, cifrado `PBKDF2-SHA256`, cálculo de indicadores y exportación nativa a Excel (`.xlsx`) y CSV. |
| **Controlador (`controlador/`)** | `__init__.py`, `aplicacion.py`, `sesion.py`, `registros.py`, `asistencias.py`, `reportes.py` (6) | Ensamblaje de la aplicación, autenticación unificada, recuperación de contraseña, control CRUD, registro de entrada/salida y emisión de reportes. |
| **Vista (`vista/`)** | `__init__.py`, `recursos.py`, `componentes.py`, `acceso.py`, `panel.py`, `modulos.py`, `dialogos.py`, `graficas.py` (8) | Portada pública institucional, acceso unificado, menú lateral por rol, vistas maestro–detalle, diálogos modales y 4 gráficas interactivas en `Canvas`. |
| **Pruebas (`tests/`)** | `test_mvc.py` (1) | Suite de 21 pruebas unitarias automatizadas sobre estructura MVC, validaciones, seguridad, estadísticas y exportación `.xlsx`. |

---

## 3. Modelo relacional de base de datos (11 tablas · 100 atributos)

### Bloques funcionales
1. **Instituciones y personas:** `instituciones` (7), `encargados` (10), `pasantes` (12), `participantes` (9).
2. **Organización formativa:** `talleres` (10), `sesiones` (12).
3. **Seguimiento académico:** `inscripciones` (6), `asistencias` (9).
4. **Seguridad y trazabilidad:** `roles` (4), `usuarios` (11), `auditoria` (10).

### Resumen de integridad en `estructuraCEMSE.sql`
- **Claves primarias (PK):** 11 (`AUTO_INCREMENT`).
- **Claves foráneas (FK):** 13 relaciones con integridad referencial (`ON UPDATE CASCADE`; en `auditoria.id_usuario` se usa `ON DELETE SET NULL` para conservar el historial).
- **Restricciones `UNIQUE`:** 11 índices únicos, incluyendo `ci_UNIQUE` en `encargados`, `pasantes` y `participantes`, `nombre_UNIQUE` en `instituciones`, `correo` y vínculos personales en `usuarios`, `uq_inscripcion_participante_taller` y `uq_asistencia_inscripcion_sesion`.
- **Volcado local de demostración (datos ficticios):** 30 instituciones aliadas, 10 encargados, 20 pasantes, 51 participantes, 10 talleres, 20 sesiones, 77 inscripciones, 62 registros de asistencia, 4 roles, 82 usuarios y 281 eventos reales en `auditoria`.

---

## 4. Perfiles de usuario y permisos

| Perfil | Módulos habilitados |
| :--- | :--- |
| **Administrador** | Inicio, Instituciones, Encargados, Pasantes, Participantes, Talleres, Sesiones, Inscripciones, Asistencias, Control de asistencia, Reportes, Auditoría y Configuración (`RF-01` a `RF-12`). |
| **Encargado del taller** | Inicio, Mis talleres, Sesiones del taller, Participantes inscritos, Pasantes asignados, Control de asistencia, Reportes de mis talleres y Mi perfil. |
| **Pasante** | Inicio, Mis sesiones, Participantes de sesión, Control de asistencia (entrada, salida, observado y corrección; no puede marcar `AUSENTE` ni eliminar registros) y Mi perfil. |
| **Participante** | Inicio, Mis talleres, Mis inscripciones, Horarios y sesiones, Mis asistencias y Mi perfil (consulta y foto propia). |

---

## 5. Validaciones, seguridad y auditoría

1. **Validación de campos (`modelo/validaciones.py`):** nombres sin dígitos, formato de CI alfanumérico normalizado a mayúsculas, correo electrónico válido, teléfono de 6–20 caracteres, fechas `AAAA-MM-DD` (`fecha_fin >= fecha_inicio`), horarios `HH:MM` (`hora_fin > hora_inicio`), modalidad condicional (`PRESENCIAL` exige lugar, `VIRTUAL` exige `https://`, `HIBRIDA` exige ambos) y validación de imágenes `.png`/`.jpg`/`.jpeg`.
2. **Reglas de negocio (`modelo/base_datos.py`):** correspondencia de taller entre inscripción y sesión, prohibición de salida sin entrada previa o salida anterior a entrada, `PRESENTE` exige entrada y salida, `AUSENTE` impide marcas temporales, cupo máximo referencial sin bloqueo forzoso y preservación histórica al cancelar/reactivar talleres.
3. **Persistencia y seguridad (`modelo/conexion.py` y `modelo/seguridad.py`):**
   - Consultas SQL parametrizadas (`%s`) y transacciones atómicas (`commit`/`rollback`).
   - Contraseñas cifradas con **PBKDF2-SHA256** (600.000 iteraciones y sal aleatoria).
   - Credenciales separadas mediante la variable de entorno `CEMSE_DB_PASSWORD`.
   - Cuenta SQL `cemse_app` con permisos mínimos (`SELECT, INSERT` únicamente sobre `auditoria`; sin `DELETE` en `talleres`, `usuarios`, `roles` ni `auditoria`).
   - Registro automático de operaciones exitosas y fallidas en `auditoria` (consulta en modo solo lectura).

---

## 6. Verificación y pruebas

- **Pruebas automatizadas:** `py -m unittest -v tests/test_mvc.py` ejecuta **21 pruebas unitarias** sobre arquitectura MVC, validaciones de negocio, hash `PBKDF2-SHA256`, cálculos estadísticos y exportación `.xlsx`.
- **Evidencia de pruebas locales en MariaDB:** 281 eventos registrados en `auditoria`, incluyendo 90 inicios de sesión exitosos, 70 rechazos de credenciales inválidas, 5 recuperaciones de contraseña, 5 cancelaciones y 5 reactivaciones de talleres, 4 exportaciones auditadas y validación de rechazos de salida sin entrada.
- **Pendientes antes de un piloto institucional:** autorización formal del CEMSE, pruebas de restauración de respaldo y cortes de servicio en un equipo externo al de desarrollo, verificación integral de permisos SQL de `cemse_app` en instalación limpia y capacitación breve del personal.
