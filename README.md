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
- Cancelación y reactivación de talleres mediante eliminación lógica.
- Identificación de talleres cancelados mediante filas de color rojo.
- Auditoría de las actividades del sistema.
- Búsqueda y filtrado de información.
- Generación de reportes y gráficas estadísticas.
- Exportación de reportes en formato CSV.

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

La estructura utiliza claves primarias, claves foráneas, restricciones UNIQUE, campos obligatorios, atributos AUTO_INCREMENT y fechas automáticas de creación y actualización, según corresponda.

El modelo entidad-relación se encuentra disponible en formato editable de MySQL Workbench.

## Seguridad

El sistema utiliza autenticación mediante correo electrónico, contraseña y rol.

Las contraseñas se protegen mediante PBKDF2-SHA256 con una sal aleatoria y 600000 iteraciones.

La conexión con MariaDB se realiza mediante el usuario cemse_app, con permisos específicos sobre las tablas, aplicando el principio de mínimo privilegio.

La contraseña de conexión se configura mediante la variable de entorno CEMSE_DB_PASSWORD, evitando almacenar credenciales directamente en el código fuente.

El módulo de auditoría permite conservar un historial de las principales operaciones realizadas por los usuarios.

Los registros de auditoría no pueden editarse ni eliminarse mediante las funcionalidades del prototipo.

Por motivos de privacidad y seguridad, el repositorio no debe contener contraseñas reales, credenciales de conexión, respaldos con datos personales ni información confidencial.

## Estructura del repositorio

| Archivo | Descripción |
|---|---|
| cemse_prototipo.py | Código fuente del sistema. |
| estructura.sql | Estructura de las once tablas de la base de datos. |
| consultas.sql | Consultas SQL del sistema. |
| roles.sql | Configuración de los roles de acceso. |
| permisos.sql | Configuración de usuarios y permisos de MariaDB. |
| modelo_cemse.mwb | Modelo entidad-relación de MySQL Workbench. |
| requirements.txt | Dependencias del programa. |
| documentacion_tecnica.md | Documentación técnica del sistema. |
| modelo_matematico.md | Fórmulas y cálculos del sistema. |
| capturas/ | Evidencias del funcionamiento del prototipo. |
| .gitignore | Exclusión de archivos temporales y confidenciales. |

## Instalación y ejecución

**1. Preparación de la base de datos**

- Instalar Python y XAMPP.
- Iniciar los servicios Apache y MySQL desde XAMPP.
- Acceder a phpMyAdmin.
- Importar estructura.sql en una instalación nueva.
- Ejecutar roles.sql para registrar los cuatro roles del sistema.
- Configurar una contraseña segura en una copia local de permisos.sql.
- Ejecutar dicha copia como administrador de MariaDB para crear el usuario cemse_app y asignar los permisos correspondientes.

No se debe subir a GitHub la copia de permisos.sql que contenga la contraseña real.

**2. Instalación de dependencias**

    py -m pip install -r requirements.txt

**3. Configuración de la contraseña de MariaDB en PowerShell**

    $env:CEMSE_DB_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host 'Contraseña de MariaDB' -AsSecureString)).Password

Introducir la contraseña configurada para el usuario cemse_app.

**4. Creación del administrador inicial, si todavía no existe**

    py cemse_prototipo.py --crear-admin

**5. Ejecución del sistema desde la misma terminal**

    py cemse_prototipo.py

Los comandos deben ejecutarse desde la carpeta del proyecto, manteniendo activo el servicio MySQL de XAMPP.

## Modelo matemático

El sistema incorpora expresiones matemáticas para calcular:

- Cantidad de participantes inscritos.
- Cupos disponibles.
- Exceso de participantes respecto a la capacidad referencial.
- Asistencias previstas.
- Asistencias registradas y sin registrar.
- Porcentajes de asistencia.
- Representaciones gráficas circulares y de barras.

Las fórmulas y su aplicación se encuentran detalladas en modelo_matematico.md.

## Integrantes del proyecto

| Integrante | Rol |
|---|---|
| Fernando Arias | Product Owner |
| Matias Quispe | Scrum Master |
| Anderson Arismendi | Desarrollador |
| Mario Fanola | Desarrollador |
## Estado del proyecto

Prototipo académico funcional en un entorno local, con integración de programación, base de datos, modelo matemático, seguridad, auditoría y control de versiones.

El sistema requiere pruebas adicionales antes de una implementación en un entorno de producción.

## Evidencias

Las capturas del funcionamiento del sistema se encuentran en la carpeta capturas.

Estas incluyen evidencias de la interfaz gráfica, perfiles de acceso, gestión de talleres, control de asistencias, reportes, creación de usuarios, auditoría, conexión con MariaDB y modelo entidad-relación.

---

Proyecto Integrador - Hito 4

CEMSE - Centro de Multiservicios Educativos

La Paz - Bolivia, 2026.
