# Modelo matemático - CEMSE
## 1. Identificación de variables

| Variable | Descripción |
| --- | --- |
| Cm | Cupo máximo del taller |
| I | Inscripciones activas |
| Cd | Cupos disponibles |
| S | Número de sesiones |
| Ap | Asistencias previstas |
| Ar | Asistencias registradas |
| As | Asistencias sin registrar |
| P | Porcentaje |
| F | Frecuencia por estado |

## 2. Modelos matemáticos
**Cálculo de cupos disponibles**

Cd = max(0, Cm - I)

Permite determinar la cantidad de espacios disponibles en un taller que tiene un cupo definido y continúa abierto.

Ejemplo: si un taller tiene 20 cupos y 15 inscritos, quedan 5 espacios disponibles.

**Cálculo de asistencias previstas**

Ap = Σ (I × S)

Se multiplica la cantidad de inscripciones activas por las sesiones no canceladas de cada taller y se suman los resultados.

Ejemplo: 75 inscripciones con dos sesiones correspondientes a cada una generan 150 asistencias previstas.

**Cálculo de asistencias sin registrar**
As = Ap - Ar

Ejemplo: 150 asistencias previstas menos 62 registradas da como resultado 88 asistencias sin registrar.

**Cálculo porcentual**
P = (F / Ap) × 100

Permite interpretar la proporción correspondiente a cada estado de asistencia.

## 3. Representación gráfica
El sistema utiliza gráficas circulares y de barras para representar los datos obtenidos de MariaDB.

**Gráfica circular**
Ángulo = (F / Ap) × 360°

Representa la distribución de los estados de asistencia.

**Gráfica de barras**
Compara la cantidad de asistencias previstas por taller mediante barras proporcionales a sus frecuencias.

## 4. Implementación en Python
Los cálculos se integran mediante las siguientes funciones:

- registros_talleres(): cálculo de cupos.
- informe(): obtención de información relacionada con las asistencias.
- _anillo(): representación gráfica circular.
- _barras(): comparación gráfica entre talleres.

Los porcentajes permiten interpretar los resultados, aunque actualmente las gráficas muestran cantidades y no porcentajes numéricos.
## 5. Aplicación en el CEMSE

El modelo matemático facilita el control de cupos, el seguimiento de asistencias y la interpretación de información para apoyar la toma de decisiones.

Proyecto Integrador - Hito 4
