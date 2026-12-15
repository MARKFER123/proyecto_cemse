# CEMSE_MVCexp — Sistema de Gestión de Inscripciones y Asistencias

Proyecto Integrador I — Ingeniería de Sistemas e Innovación Digital  
**Universidad Privada Franz Tamayo (UNIFRANZ) · Sede La Paz, Bolivia · Diciembre de 2026**

Aplicación de escritorio desarrollada en **Python 3, Tkinter y MariaDB** bajo arquitectura **Modelo–Vista–Controlador (MVC)** para gestionar inscripciones y verificar la asistencia y permanencia de participantes en talleres educativos.

> **Alcance académico:** El **Centro de Multiservicios Educativos (CEMSE) – Sede La Paz** (visitado presencialmente en noviembre de 2026) constituye la organización de referencia académica del caso de estudio. El software ha sido validado en entorno local utilizando exclusivamente datos ficticios de demostración y aún no opera de forma oficial en la institución.

---

## Equipo del proyecto

| Integrante | Rol Scrum | Responsabilidad principal |
| :--- | :--- | :--- |
| **Fernando Luis Ángel Arias Cayujra** | Product Owner | Priorización del backlog, requisitos, validación de historias de usuario y revisión de entregables. |
| **Matias Brayam Quispe Flores** | Scrum Master | Facilitación Scrum, seguimiento de sprints, apoyo documental y organización del repositorio. |
| **Anderson Luis Arismendi Choque** | Desarrollador | Implementación de módulos MVC, conexión MariaDB, validaciones, seguridad y pruebas técnicas. |
| **Mario Alejandro Fanola Rodriguez** | Desarrollador | Apoyo en formularios, talleres, sesiones, inscripciones, gráficas y pruebas funcionales. |

- **Mentora:** Ing. Génesis Danae Selaya Ticona
- **Esfuerzo académico estimado:** 132 horas globales (3 sprints planificados + fase de consolidación MVC; 9 historias de usuario y 22 tareas).

---

## Integración de las cinco materias

### 1. Programación — Arquitectura MVC (`CEMSE_MVCexp`)
- Refactorizada en **26 archivos Python**: `main.py` (1), `modelo/` (10), `controlador/` (6), `vista/` (8) y `tests/test_mvc.py` (1 con **21 pruebas unitarias automatizadas**).
- **Acceso unificado por correo** con detección automática de rol para **4 perfiles**: Administrador, Encargado del taller, Pasante y Participante.
- Módulos completos de instituciones (galería de 30 logos), encargados, pasantes, participantes, talleres con cupo referencial y cancelación/reactivación, sesiones (presencial, virtual e híbrida), inscripciones agrupadas sin duplicidades, control de entrada/salida, **4 gráficas interactivas en Canvas** y exportación nativa a **Excel (`.xlsx`) y CSV**.

### 2. Bases de Datos — Modelo relacional en MariaDB
- Implementada en **MariaDB 10.11.16 (XAMPP)** y diseñada en **MySQL Workbench**.
- **11 tablas** organizadas en 4 bloques funcionales, **100 atributos**, 11 claves primarias `AUTO_INCREMENT`, **13 claves foráneas (FK)** y **11 restricciones `UNIQUE`** (evitan CI repetidos, inscripciones duplicadas y doble registro por sesión).
- Seguridad y trazabilidad: consultas parametrizadas (`%s`) con `PyMySQL`, transacciones `commit`/`rollback`, cuenta de permisos limitados `cemse_app`, contraseñas cifradas con **PBKDF2-SHA256** (600.000 iteraciones y sal aleatoria) y tabla `auditoria` de solo lectura (**281 eventos reales de prueba**).

### 3. Matemáticas — Variables y funciones lineales
- Modelo de **10 fórmulas** aplicado sobre una muestra simulada de **62 registros** (5 talleres y 7 sesiones de 120 minutos; 55 marcas válidas de entrada y salida).
- Función lineal de permanencia porcentual para sesiones de $D = 120\text{ min}$:
  $$c(T) = \frac{5}{6}T \quad (m = 0{,}8333\text{ \%/min},\; b = 0\text{ \%})$$
- Resultados sobre la muestra simulada: **114,91 minutos** de permanencia ponderada (**95,76 %**), 43 presentes (69,35 %), 12 observados (19,35 %) y 7 ausentes (11,29 %). Ver detalle completo en [`modelo_matematico.md`](modelo_matematico.md).

### 4. Emprendimiento e Innovación — Viabilidad económica (4 integrantes)
- **Inversión inicial:** Bs 180 (materiales Bs 80 + capacitación inicial Bs 100; equipos propios y software libre Bs 0).
- **Costos y gastos operativos del piloto (4 integrantes):** Bs 780 (mantenimiento/respaldo Bs 100, internet Bs 200, electricidad Bs 80, transporte Bs 400).
- **Presupuesto base:** Bs 960 + **Reserva para imprevistos (10 %):** Bs 78 = **Costo total con reserva: Bs 1.038**.
- **Financiamiento identificado:** Bs 1.100 (4 × Bs 250 aporte referencial del equipo + Bs 100 apoyo en materiales) → **Saldo favorable: +Bs 62** (déficit Bs 0).
- **Retorno operativo y sostenibilidad:** ahorro estimado de 20 min/sesión (Bs 5,00/sesión; Bs 100 en 20 sesiones piloto) y costo recurrente post-piloto de **Bs 180/mes** (**Bs 9,00 por sesión**).
- **Dictamen:** El proyecto **es técnica, económica y operativamente viable y necesario** para una prueba piloto controlada en la sede La Paz del CEMSE.

### 5. Ética y Sostenibilidad — Cinco ODS vinculados
- **ODS 3 (Salud y bienestar):** seguimiento de talleres de psicología y bienestar emocional.
- **ODS 4 (Educación de calidad):** trazabilidad de inscripciones, asistencia validada y permanencia.
- **ODS 5 (Igualdad de género):** registro uniforme e incluyente sin distinción.
- **ODS 8 (Trabajo decente y crecimiento económico):** apoyo a talleres técnicos, digitales y de emprendimiento.
- **ODS 9 (Industria, innovación e infraestructura):** digitalización en arquitectura MVC, MariaDB y exportación Excel.
- **Dimensión ética:** protección de datos personales (incluidos niñas, niños y adolescentes) bajo autorización institucional previa, uso de datos ficticios en demostraciones, uso prudente de recursos y auditoría inalterable.

---

## Estructura del repositorio

```text
proyecto_cemse/
├── main.py                         # Punto de entrada y utilidades CLI (--crear-admin, --recuperar-admin)
├── modelo/                         # 10 módulos: conexión, CRUD, validaciones, PBKDF2, estadísticas y Excel .xlsx
├── controlador/                    # 6 módulos: CEMSEApp, sesión, registros, asistencias y reportes
├── vista/                          # 8 módulos: portada, acceso unificado, paneles por rol, diálogos y 4 gráficas
├── tests/
│   └── test_mvc.py                 # 21 pruebas unitarias automatizadas
├── assets/                         # Logotipos institucionales del CEMSE y 30 instituciones aliadas
├── capturas/                       # Capturas actuales de CEMSE_MVCexp, diagrama Workbench y arquitectura MVC
├── estructuraCEMSE.sql             # Script SQL de la base de datos MariaDB (11 tablas, 100 atributos)
├── cemse_asistencias_prototipo.mwb # Modelo entidad–relación en MySQL Workbench
├── consultas.sql                   # Consultas SQL de verificación y reportes
├── permisos.sql                    # Permisos limitados de la cuenta cemse_app
├── roles.sql                       # Definición de los 4 roles del sistema
├── requirements.txt                # Dependencias Python (PyMySQL)
├── documentacion_tecnica.md        # Especificación técnica, MVC, seguridad y matriz de pruebas
├── modelo_matematico.md            # 10 fórmulas matemáticas y 7 ecuaciones de viabilidad económica
└── Informe_final_CEMSE.pdf         # Informe final en formato APA 6.ª edición
```

---

## Instalación y ejecución local (Windows 11)

1. **Iniciar MariaDB** desde el panel de control de **XAMPP** (`127.0.0.1:3306`) e importar `estructuraCEMSE.sql` desde **phpMyAdmin**.
2. **Instalar dependencias de Python 3:**
   ```powershell
   pip install -r requirements.txt
   ```
3. **Configurar la contraseña de base de datos (opcional, si se usa variable de entorno):**
   ```powershell
   $env:CEMSE_DB_PASSWORD="tu_password_local"
   ```
4. **Ejecutar la aplicación:**
   ```powershell
   py main.py
   ```
5. **Ejecutar las 21 pruebas unitarias:**
   ```powershell
   py -m unittest -v tests/test_mvc.py
   ```

---

## Capturas principales

| Portal de acceso unificado | Panel general de administración |
| :---: | :---: |
| ![Acceso unificado](capturas/02_acceso_unificado.png) | ![Panel general](capturas/03_panel_administrador.png) |

| Control de asistencia y permanencia | Reportes y fórmulas en vivo |
| :---: | :---: |
| ![Control de asistencia](capturas/10_control_asistencia.png) | ![Reportes](capturas/11_reportes_estadisticas.png) |

| Diagrama entidad–relación (MySQL Workbench) | Arquitectura MVC |
| :---: | :---: |
| ![Diagrama ER](capturas/12_diagrama_er_workbench.png) | ![Arquitectura MVC](capturas/13_arquitectura_mvc.png) |
