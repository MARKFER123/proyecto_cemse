# Modelo Matemático y Análisis de Viabilidad Económica — CEMSE_MVCexp

**Proyecto Integrador I · Universidad Privada Franz Tamayo (UNIFRANZ) · Sede La Paz, Bolivia**

---

## Parte I. Modelo matemático de asistencia, permanencia y cupos

Unidad de análisis: vínculo **participante–sesión**.  
Muestra de validación académica (datos ficticios en MariaDB): **62 registros evaluados** distribuidos en **5 talleres** y **7 sesiones** de **120 minutos** cada una (**55 marcas válidas** con hora de entrada y hora de salida; las 7 ausencias se contabilizan por separado para no mezclar inasistencias con tiempo efectivo en aula).

### 1. Variables del modelo

| Símbolo | Definición | Tipo | Unidad |
| :---: | :--- | :--- | :--- |
| $N$ | Asistencias previstas o registros evaluados de la sesión | Independiente / base | Registros |
| $A$ | Registros confirmados en estado `PRESENTE` | Dependiente (discreta) | Registros |
| $F$ | Frecuencia absoluta de un estado registrado | Dependiente (discreta) | Registros |
| $R$ | Total de registros incluidos en el reporte evaluado | Constante por muestra | Registros |
| $D$ | Duración programada de la sesión | Constante por sesión | Minutos |
| $E, S$ | Hora de entrada y hora de salida registradas | Datos de entrada | Fecha–hora |
| $T$ | Permanencia observada (acotada al horario oficial) | Independiente / obs. | Minutos |
| $n$ | Número de registros con ambas marcas temporales válidas | Dependiente (discreta) | Registros |
| $C_m, I$ | Cupo máximo referencial y número de inscritos activos | Constante / indep. | Personas |
| $C_d, Ex$ | Cupos disponibles y exceso referencial de inscritos | Dependientes (discretas) | Personas |
| $p, w$ | Porcentaje por estado y permanencia ponderada | Dependientes (continuas) | Porcentaje |

### 2. Las 10 fórmulas implementadas

1. **Duración programada:**
   $$D = \text{hora\_fin} - \text{hora\_inicio}$$
2. **Permanencia registrada:**
   $$T = S - E$$
3. **Permanencia dentro de la sesión:**
   $$T = \max\big(0,\; \min(S, \text{fin}) - \max(E, \text{inicio})\big)$$
4. **Porcentaje de asistencia validada:**
   $$r(A) = \frac{100}{N} \times A, \quad N > 0$$
5. **Distribución porcentual de estados:**
   $$p(F) = \frac{100}{R} \times F, \quad R > 0$$
6. **Permanencia media:**
   $$T_{\text{media}} = \frac{\sum T}{n}, \quad n > 0$$
7. **Función lineal de permanencia porcentual:**
   $$c(T) = \frac{100}{D} \times T, \quad 0 \le T \le D$$
   Para una sesión estándar de $D = 120\text{ minutos}$, la función adopta la forma:
   $$c(T) = \frac{5}{6}T$$
   - **Pendiente:** $m = 5/6 \approx 0{,}8333\text{ \%/min}$ (cada minuto adicional incrementa la permanencia en 0,8333 puntos porcentuales).
   - **Intercepto:** $b = c(0) = 0\text{ \%}$ (0 minutos equivalen a 0 % y 120 minutos alcanzan el 100 %).
   - **Ejemplo de referencia:** $T = 100\text{ min} \Rightarrow c(100) = 83{,}33\text{ \%}$.
8. **Permanencia ponderada:**
   $$w = 100 \times \frac{\sum T}{\sum D}, \quad \sum D > 0$$
9. **Cupo disponible (lineal por tramos, referencial):**
   $$C_d(I) = \max(0,\; C_m - I)$$
10. **Exceso de inscritos (lineal por tramos, referencial):**
    $$Ex(I) = \max(0,\; I - C_m)$$

### 3. Resultados en la muestra simulada (62 registros)

**Distribución de estados (carga base simulada):**

| Estado | Frecuencia | Porcentaje (%) |
| :--- | :---: | :---: |
| Presente | 43 | 69,35 % |
| Observado | 12 | 19,35 % |
| Ausente | 7 | 11,29 % |
| Pendiente | 0 | 0,00 % |
| **Total** | **62** | **100,00 %** |

**Cruce de duración programada y permanencia observada por taller (55 registros válidos):**

| Taller | Sesiones | Registros | Válidos | $D$ sesión (min) | $T_{\text{media}}$ (min) | $w$ (%) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Computación básica | 1 | 10 | 9 | 120 | 112,78 | 93,98 % |
| Robótica educativa | 1 | 9 | 8 | 120 | 113,12 | 94,27 % |
| Psicología y bienestar | 2 | 16 | 14 | 120 | 116,07 | 96,73 % |
| Emprendimiento juvenil | 1 | 7 | 6 | 120 | 112,50 | 93,75 % |
| Inglés básico | 2 | 20 | 18 | 120 | 116,67 | 97,22 % |
| **Total / ponderado** | **7** | **62** | **55** | **120** | **114,91** | **95,76 %** |

Acumulado de permanencia: $6.320\text{ min} / 6.600\text{ min} = 95{,}76\text{ \%}$ ($114{,}91\text{ min}$ sobre $120\text{ min}$).

---

## Parte II. Ecuaciones de viabilidad económica (ajustado a 4 integrantes)

Todas las cifras son montos referenciales en bolivianos (Bs) ajustados proporcionalmente para los **4 integrantes** del equipo (aprovechando 4 equipos propios y software libre a Bs 0 de licencias; esfuerzo académico estimado: **132 horas**).

### Resumen presupuestario

| Concepto | Importe (Bs) | % del total |
| :--- | :---: | :---: |
| Inversión inicial (materiales Bs 80 + capacitación inicial Bs 100) | 180 | 17,3 % |
| Costos de ejecución (mantenimiento y respaldo) | 100 | 9,6 % |
| Gastos de funcionamiento para 4 integrantes (internet Bs 200 + electricidad Bs 80 + transporte Bs 400) | 680 | 65,5 % |
| **Subtotal presupuesto base referencial (4 integrantes)** | **960** | **92,5 %** |
| Reserva para imprevistos (10 % de Bs 780) | 78 | 7,5 % |
| **Costo total del proyecto con reserva** | **1.038** | **100,0 %** |

### Las 7 ecuaciones de viabilidad económica

1. **Reserva para imprevistos (10 % de costos y gastos operativos):**
   $$\text{Reserva} = 0{,}10 \times 780 = \text{Bs } 78$$
2. **Costo total del proyecto con reserva:**
   $$\text{Costo total} = 180 + 100 + 680 + 78 = \text{Bs } 1.038$$
3. **Saldo de respaldo** (recursos identificados: $4 \times \text{Bs } 250 = \text{Bs } 1.000$ aporte referencial + $\text{Bs } 100$ apoyo en materiales = **Bs 1.100**):
   $$\text{Saldo} = 1.100 - 1.038 = +\text{Bs } 62 \quad (\text{Déficit} = \text{Bs } 0)$$
4. **Ahorro estimado de tiempo por sesión** (30 min manual vs. 10 min en `CEMSE_MVCexp`):
   $$\text{Ahorro} = 30\text{ min} - 10\text{ min} = 20\text{ min} = 0{,}333\text{ h}$$
5. **Beneficio económico indirecto por sesión** (valor referencial Bs 15/h):
   $$\text{Beneficio por sesión} = \frac{20}{60}\text{ h} \times \text{Bs } 15/\text{h} = \text{Bs } 5{,}00$$
6. **Beneficio acumulado en el piloto** (20 sesiones programadas en la base local):
   $$\text{Beneficio acumulado} = \text{Bs } 5{,}00 \times 20\text{ sesiones} = \text{Bs } 100{,}00$$
7. **Costo unitario por sesión post-piloto** (operación mensual recurrente estimada de Bs 180 sobre 20 sesiones/mes):
   $$\text{Costo unitario} = \frac{\text{Bs } 180}{20\text{ sesiones}} = \text{Bs } 9{,}00\text{ por sesión}$$

### Conclusión de viabilidad y necesidad
El proyecto **es técnica, económica y operativamente viable y es necesario** para la sede La Paz del CEMSE: cubre el 100 % de su presupuesto ajustado a 4 integrantes con un saldo positivo de **+Bs 62** y un mantenimiento post-piloto accesible de **Bs 9,00 por sesión**, resolviendo la dispersión entre planillas en papel y hojas de cálculo, previniendo duplicidades y permitiendo verificar la permanencia efectiva por sesión.
