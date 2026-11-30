# Documentación técnica - CEMSE

**1. Arquitectura del sistema**

El sistema está organizado en tres componentes: interfaz gráfica, lógica de programación y base de datos, integrados en el archivo cemse_prototipo.py.

**2. Interfaz gráfica**

Desarrollada con Tkinter, cuenta con una pantalla de bienvenida, inicio de sesión, formularios, listas desplegables, buscadores, tablas de información y gráficas.

**3. Estructura del código**

- BaseDatos: conexión y gestión de información en MariaDB.
- CEMSEApp: gestión de la interfaz gráfica.
- validar_campo(): validación de datos ingresados.
- validar_registro(): comprobación de las reglas de los formularios.
- validar_relaciones(): comprobación de registros relacionados.
- autenticar(): verificación de las credenciales.
- crear_usuario(): creación de cuentas y registro de nuevos participantes.
- registros_talleres(): cálculo de cupos referenciales.
- auditar(): registro de actividades del sistema.
- historial_auditoria(): consulta del historial de actividades.
- transaccion(): almacenamiento conjunto de operaciones relacionadas.
- informe(): obtención de información para los reportes.

**4. Base de datos**

Se utiliza MariaDB mediante XAMPP. La base de datos está compuesta por once tablas relacionadas mediante claves primarias y foráneas.

La estructura incorpora restricciones UNIQUE, campos obligatorios, atributos AUTO_INCREMENT y fechas automáticas de creación y actualización, según corresponda.

La conexión con Python se realiza mediante PyMySQL y consultas SQL parametrizadas. El modelo entidad-relación está diseñado en MySQL Workbench.

**5. Validaciones**

El programa verifica los campos obligatorios, nombres, carnets, teléfonos, correos, contraseñas, fechas y horarios.

También comprueba la relación entre inscripciones, talleres, sesiones y asistencias, evitando registros duplicados.

**6. Gestión de usuarios**

El administrador puede crear cuentas mediante listas desplegables, seleccionar personas registradas o incorporar nuevos participantes directamente desde el formulario de creación de usuarios.

Las cuentas pueden incluir observaciones opcionales. Se utilizan transacciones para mantener la integridad de los registros relacionados.

**7. Eliminación lógica de talleres**

Los talleres cancelados permanecen almacenados en la base de datos y se identifican mediante una fila de color rojo en la interfaz.

Este procedimiento conserva las inscripciones y asistencias relacionadas, permitiendo también la reactivación del taller.

**8. Control de cupos**

Los cupos máximos se utilizan como valores referenciales. El sistema permite superar la capacidad establecida, mostrando la cantidad de inscritos y el exceso de participantes sin bloquear la inscripción por cupo.

**9. Auditoría**

El sistema cuenta con un apartado de auditoría exclusivo del administrador, donde se registran los accesos, intentos fallidos y principales operaciones realizadas por los usuarios.

Cada registro contiene información sobre el usuario, rol, acción, módulo, descripción, resultado, fecha y hora.

El historial no puede editarse ni eliminarse desde el prototipo.

**10. Seguridad**

El sistema cuenta con cuatro roles de acceso, autenticación mediante correo y contraseña y protección de contraseñas mediante PBKDF2-SHA256 con 600000 iteraciones.

La conexión con MariaDB utiliza el usuario cemse_app, con permisos limitados según las operaciones necesarias en cada tabla.

La contraseña de conexión se configura mediante la variable de entorno CEMSE_DB_PASSWORD, evitando almacenarla directamente en el código fuente.

Los identificadores internos permanecen en la base de datos, pero se ocultan en los formularios y listados habituales de la interfaz.

**11. Instalación y ejecución**

- Instalar Python y XAMPP.
- Iniciar el servicio MySQL.
- Importar estructura.sql en una base de datos nueva.
- Ejecutar roles.sql.
- Crear el usuario cemse_app y asignar los permisos correspondientes.
- Instalar las dependencias del programa.

Instalación de dependencias:

    py -m pip install -r requirements.txt

Configuración de la contraseña de MariaDB en PowerShell:

    $env:CEMSE_DB_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host 'Contraseña de MariaDB' -AsSecureString)).Password

Creación del primer administrador, si todavía no existe:

    py cemse_prototipo.py --crear-admin

Ejecución del programa desde la misma terminal:

    py cemse_prototipo.py

**12. Control de versiones**

El proyecto utiliza GitHub para almacenar el código fuente, la estructura de la base de datos, las consultas SQL, la documentación y las evidencias del funcionamiento del prototipo.

Los commits permiten mantener un historial del desarrollo del sistema.

**13. Mejoras pendientes**

Implementar respaldos automáticos, ampliar los reportes estadísticos y realizar pruebas adicionales de seguridad antes de una futura implementación en red.

Proyecto Integrador - Hito 4

La Paz - Bolivia, 2026.
