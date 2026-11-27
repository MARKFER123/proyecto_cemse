# Documentación técnica - CEMSE

**1. Arquitectura del sistema**
El sistema está organizado en tres componentes: interfaz gráfica, lógica de programación y base de datos, integrados en el archivo cemse_prototipo.py.

**2. Interfaz gráfica**
Desarrollada con Tkinter, cuenta con una pantalla de bienvenida, inicio de sesión, formularios, tablas de información y gráficas.

**3. Estructura del código**
- BaseDatos: conexión y gestión de información en MariaDB.
- validar_campo(): validación de datos ingresados.
- validar_registro(): comprobación de las reglas de los formularios.
- autenticar(): verificación de las credenciales.
- crear_usuario(): creación de cuentas.
- registros_talleres(): cálculo de cupos disponibles.
- informe(): obtención de información para los reportes.

**4. Base de datos**
Se utiliza MariaDB mediante XAMPP. La base de datos está compuesta por diez tablas relacionadas mediante claves primarias y foráneas. La conexión con Python se realiza mediante PyMySQL y consultas SQL parametrizadas.

**5. Validaciones**
El programa verifica los campos obligatorios, nombres, carnets, teléfonos, correos, fechas, horarios y cupos disponibles. También comprueba la relación entre inscripciones, talleres y asistencias.

**6. Seguridad**
El sistema cuenta con cuatro roles de acceso, autenticación mediante correo y contraseña y protección de contraseñas mediante PBKDF2-SHA256.

Los identificadores internos permanecen en la base de datos, pero se ocultan en la interfaz.

**7. Instalación y ejecución**
- Instalar Python y XAMPP.
- Iniciar el servicio MySQL.
- Importar estructura.sql en una base de datos nueva.
- Ejecutar roles.sql.
- Instalar las dependencias del programa.

Instalación de dependencias:

    py -m pip install -r requirements.txt

Creación del primer administrador:

    py cemse_prototipo.py --crear-admin

Ejecución del programa:

    py cemse_prototipo.py

**8. Mejoras pendientes**
Reforzar la seguridad de la conexión con MariaDB, configurar un usuario con permisos limitados y realizar pruebas adicionales antes de publicar el sistema en internet.

Proyecto Integrador - Hito 4

La Paz - Bolivia, 2026.
