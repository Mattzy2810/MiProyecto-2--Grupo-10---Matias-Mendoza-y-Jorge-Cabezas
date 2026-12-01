# Administración de entradas para un evento

**Asignatura:** UCOM250 - Organización y Arquitectura de Computadores  
**Integrantes:** Matías Mendoza y Jorge Cabezas  
**Año:** 2026  
**Fecha:** 19 de noviembre de 2026  
**Actualización (Avance 2):** 26 de noviembre de 2026  
**Actualización (Avance 3):** 1 de diciembre de 2026  
**Grupo:** 10  

---

## Descripción

### Escenario

Una empresa organizadora de eventos necesita procesar información relacionada con la disponibilidad y el registro de entradas. Al iniciar el programa, se almacenan 32 entradas correspondientes a una categoría y 50 entradas asociadas a un segundo registro. El sistema realiza operaciones aritméticas para representar cálculos de cantidades acumuladas y diferencias. Durante la ejecución, varios registros se utilizan como fuentes de datos y posteriormente reciben nuevos valores.

Una vez completados los cálculos, el programa utiliza una instrucción de salto condicional para decidir qué estado debe almacenarse. Si el resultado evaluado es diferente de cero, se registra el código 404, que representa la finalización del procesamiento de entradas; si es cero, se almacena cero. Este resultado se conserva en memoria como indicador del estado del registro del evento.

---

## Estructura del repositorio

- `proyecto04.s`: código ensamblador MIPS correspondiente al avance actual.
- `evidencias/`: capturas y evidencias del desarrollo.
- `documentacion/`: reporte del proyecto elaborado con la plantilla proporcionada.

---

## Avance 2 — Análisis de instrucciones y datapath

Se conserva `proyecto04.s` sin modificaciones. El reporte actualizado contiene la clasificación de formatos R, I y J, el análisis de siete instrucciones (dos R, cuatro I y una J), sus campos, registros y efectos, los componentes del datapath, las señales de control y las dependencias RAW, WAR, WAW y RAR.

El seguimiento del código base da `$t1 = 128`, por lo que `beq` no toma el salto y `sw` almacena `404` en `estado`. El valor de `registro = 50` se carga en `$t0`, pero no interviene en la suma que determina el estado.

- [Reporte actualizado — Avances 1, 2 y 3](documentacion/reporte_proyecto_MM_JC.pdf)
- [Código base](proyecto04.s)

El análisis supone el modelo MIPS didáctico sin ranuras de retardo de salto. Las evidencias existentes corresponden al Avance 1; no se presentan como nuevas pruebas de ejecución.

---

## Avance 3 — Modelos de ejecución y riesgos de segmentación

Se mantiene el archivo `proyecto04.s` original. El reporte define los modelos secuencial no segmentado y segmentado de cinco etapas, con IF = 200 ps, ID = 100 ps, EX = 200 ps, MEM = 200 ps y WB = 100 ps. El ciclo segmentado asumido es de 200 ps.

| Escenario | Estrategia de evaluación |
| --- | --- |
| RAW | Stall y forwarding; comparación de `lw`, `add` y `sub`. |
| WAR | Orden de lectura/escritura y renombramiento conceptual de registros. |
| WAW | Orden de escritura y renombramiento conceptual. |
| RAR | Lecturas compartidas, sin conflicto real. |
| Estructural | Memoria unificada de un puerto frente a memorias separadas. |
| Control | Flush al redirigir el PC con `beq` o `j`. |

Los diagramas y tiempos son estimaciones analíticas para planificar las pruebas. Se espera que el fragmento RAW requiera 8 ciclos con forwarding y 11 sin forwarding; el caso estructural aislado, 8 ciclos con memorias separadas y 9 con memoria única. El programa original conserva `estado = 404`; una copia temporal con `entradas = 0` permite plantear el caso de salto tomado y `estado = 0`. No se modifica el código del repositorio ni se presentan evidencias nuevas como si ya se hubieran ejecutado.

- [Reporte actualizado — Avance 3](documentacion/reporte_proyecto_MM_JC.pdf)

---

## Referencias utilizadas

1. University of New South Wales. (2026). *MIPS instruction set*. https://cgi.cse.unsw.edu.au/~cs1521/current/resources/mips-guide.html
2. University of New South Wales. (2026). *COMP1521 - Computer Systems Fundamentals: MIPS resources and mipsy*. https://cgi.cse.unsw.edu.au/~cs1521/
3. Patterson, D. A., & Hennessy, J. L. (2020). *Computer Organization and Design MIPS Edition: The Hardware/Software Interface* (6th ed.). Morgan Kaufmann.
4. Nanyang Technological University. (n.d.). *MIPS 101 - AND instruction / datapath reference*. https://personal.ntu.edu.sg/smitha/FYP_Gerald/andInstruction.html
