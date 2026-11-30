# Modelo matemático - CEMSE

**1. Identificación de variables**

| Variable | Descripción |
|---|---|
| Cm | Cupo máximo referencial del taller. |
| I | Cantidad de participantes inscritos. |
| Cd | Cantidad de cupos disponibles. |
| E | Exceso de participantes inscritos. |
| S | Cantidad de sesiones del taller. |
| Ap | Cantidad de asistencias previstas. |
| Ar | Cantidad de asistencias registradas. |
| As | Cantidad de asistencias sin registrar. |
| F | Frecuencia de un estado de asistencia. |
| P | Porcentaje correspondiente a un estado. |

**2. Cálculo de cupos disponibles**

El sistema calcula los cupos disponibles mediante la siguiente expresión:

    Cd = max(0, Cm - I)

Esta fórmula se aplica a talleres abiertos con una capacidad referencial definida.

Ejemplo:

    Cm = 20
    I = 15
    Cd = 20 - 15
    Cd = 5 cupos disponibles

**3. Cálculo del exceso de participantes**

El sistema permite superar la capacidad referencial de los talleres sin bloquear las inscripciones por motivos de cupo.

    E = max(0, I - Cm)

Ejemplo:

    Cm = 20
    I = 25
    E = 25 - 20
    E = 5 participantes adicionales

El cupo máximo funciona como un indicador de capacidad y demanda, no como una restricción obligatoria.

Los talleres sin capacidad definida se consideran talleres sin límite.

**4. Cálculo de asistencias previstas**

La cantidad de asistencias previstas por taller se obtiene multiplicando la cantidad de inscritos por la cantidad de sesiones no canceladas.

    Ap = I × S

Para varios talleres:

    Ap_total = Σ (I × S)

Se consideran las inscripciones con estado INSCRITO y las sesiones que no se encuentran canceladas.

**5. Cálculo de asistencias sin registrar**

    As = Ap - Ar

Esta expresión permite identificar las asistencias que todavía no cuentan con un registro en la base de datos.

Ejemplo:

    Ap = 150
    Ar = 62
    As = 150 - 62
    As = 88 asistencias sin registrar

**6. Cálculo de porcentajes**

El porcentaje correspondiente a cada estado de asistencia se determina mediante:

    P = (F / Ap) × 100

Esta fórmula se aplica cuando existen asistencias previstas.

Los estados considerados son:

- PRESENTE.
- AUSENTE.
- PENDIENTE.
- OBSERVADO.
- SIN REGISTRAR.

**7. Representación gráfica circular**

Para representar las frecuencias mediante una gráfica circular, se utiliza la siguiente expresión:

    Angulo = (F / Ap) × 360°

Cada sector representa la proporción correspondiente a un estado de asistencia.

Cuando no existen registros, se evita realizar una división entre cero.

**8. Representación gráfica de barras**

Las gráficas de barras permiten comparar la cantidad de registros previstos por taller.

La longitud de cada barra se calcula proporcionalmente respecto al valor máximo del conjunto:

    L = (F / Fmax) × Lmax

Donde:

- L: longitud de la barra.
- F: cantidad de registros del taller.
- Fmax: mayor cantidad de registros del conjunto.
- Lmax: longitud máxima disponible para la barra.

El prototipo muestra hasta cinco talleres en esta representación.

**9. Integración con el sistema**

El modelo matemático se encuentra integrado en el código Python mediante las siguientes funciones:

- registros_talleres(): cálculo de inscritos, cupos disponibles y exceso de participantes.
- informe(): obtención de información relacionada con las asistencias.
- _anillo(): representación gráfica circular.
- _barras(): representación gráfica de barras.

Los datos se obtienen mediante consultas SQL a MariaDB y se procesan mediante Python.

Las gráficas se generan utilizando Tkinter Canvas.

Los resultados corresponden a los datos consultados y a los filtros seleccionados. La consulta de reportes tiene un límite de 10000 filas.

**10. Aplicación del modelo matemático**

El modelo permite identificar la demanda de los talleres, controlar las inscripciones, realizar el seguimiento de las asistencias y representar información estadística para facilitar la toma de decisiones.

Proyecto Integrador - Hito 4

La Paz - Bolivia, 2026.
