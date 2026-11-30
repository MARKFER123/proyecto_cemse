# Sistema de Gestión de Talleres y Asistencias - CEMSE

## Descripción del proyecto

El proyecto consiste en el desarrollo de un sistema de escritorio para el Centro de Multiservicios Educativos (CEMSE), orientado a mejorar la gestión de talleres, participantes, inscripciones y el control de asistencias.

El sistema permite centralizar la información, facilitar el seguimiento de los participantes y conservar un historial de las operaciones realizadas.

## Funcionalidades principales

- Inicio de sesión mediante cuatro roles de acceso.
- Gestión de instituciones, encargados y pasantes.
- Registro de participantes.
- Gestión de talleres y sesiones.
- Control de inscripciones y cupos referenciales.
- Registro y validación de asistencias.
- Creación de usuarios mediante listas desplegables.
- Registro de nuevos participantes desde la creación de cuentas.
- Cancelación y reactivación de talleres.
- Auditoría de las actividades del sistema.
- Búsqueda y filtrado de información.
- Generación de reportes y gráficas estadísticas.

## Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Python | Lógica de programación. |
| Tkinter | Desarrollo de la interfaz gráfica. |
| MariaDB | Almacenamiento de información. |
| XAMPP | Entorno local de base de datos. |
| PyMySQL | Conexión entre Python y MariaDB. |
| MySQL Workbench | Diseño del modelo entidad-relación. |
| phpMyAdmin | Administración de la base de datos. |
| Visual Studio Code | Desarrollo del código fuente. |
| GitHub | Control de versiones y documentación. |

## Base de datos

La base de datos cemse_asistencias_prototipo está compuesta por once tablas:

- Instituciones.
- Encargados.
- Pasantes.
- Participantes.
- Talleres.
- Sesiones.
- Inscripciones.
- Asistencias.
- Roles.
- Usuarios.
- Auditoría.

## Seguridad

El sistema utiliza autenticación mediante correo electrónico, contraseña y rol.

Las contraseñas se protegen mediante PBKDF2-SHA256.

La conexión con MariaDB se realiza mediante el usuario cemse_app, con permisos específicos sobre las tablas.

La contraseña de conexión se configura mediante una variable de entorno, evitando almacenar credenciales directamente en el código fuente.

## Estructura del repositorio

| Archivo | Descripción |
|---|---|
| cemse_prototipo.py | Código fuente del sistema. |
| estructura.sql | Estructura de la base de datos. |
| consultas.sql | Consultas SQL del sistema. |
| roles.sql | Configuración de los roles de acceso. |
| requirements.txt | Dependencias del programa. |
| documentacion_tecnica.md | Documentación técnica. |
| modelo_matematico.md | Fórmulas y cálculos del sistema. |
| capturas/ | Evidencias del funcionamiento. |
| .gitignore | Exclusión de archivos innecesarios o confidenciales. |

## Instalación y ejecución

**1. Preparación de la base de datos**

- Instalar Python y XAMPP.
- Iniciar MySQL desde XAMPP.
- Importar estructura.sql en una base de datos nueva.
- Ejecutar roles.sql.
- Crear el usuario cemse_app y asignar los permisos correspondientes.

**2. Instalación de dependencias**

    py -m pip install -r requirements.txt

**3. Configuración de la contraseña de MariaDB en PowerShell**

    $env:CEMSE_DB_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host 'Contraseña de MariaDB' -AsSecureString)).Password

**4. Creación del administrador inicial, si todavía no existe**

    py cemse_prototipo.py --crear-admin

**5. Ejecución del sistema desde la misma terminal**

    py cemse_prototipo.py

## Integrantes del proyecto

| Integrante | Rol |
|---|---|
| Fernando Arias | Product Owner |
| Matias Quispe | Scrum Master |
| Anderson Arismendi | Desarrollador |

## Estado del proyecto

Prototipo académico funcional en un entorno local, con integración de programación, base de datos, modelo matemático, seguridad y control de versiones.

## Evidencias

Las capturas del funcionamiento del sistema se encuentran en la carpeta capturas.

---

Proyecto Integrador - Hito 4

CEMSE - Centro de Multiservicios Educativos

La Paz - Bolivia, 2026.
