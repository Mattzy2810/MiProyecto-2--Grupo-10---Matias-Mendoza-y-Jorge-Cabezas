# Administración de entradas para un evento

**Asignatura:** UCOM250 - Organización y Arquitectura de Computadores  
**Integrantes:** Matías Mendoza y Jorge Cabezas  
**Año:** 2026  
**Fecha:** 19 de noviembre de 2026  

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

## Referencias utilizadas

1. University of New South Wales. (2026). *MIPS instruction set*. https://cgi.cse.unsw.edu.au/~cs1521/current/resources/mips-guide.html
2. University of New South Wales. (2026). *COMP1521 - Computer Systems Fundamentals: MIPS resources and mipsy*. https://cgi.cse.unsw.edu.au/~cs1521/
3. Patterson, D. A., & Hennessy, J. L. (2020). *Computer Organization and Design MIPS Edition: The Hardware/Software Interface* (6th ed.). Morgan Kaufmann.
4. Nanyang Technological University. (n.d.). *MIPS 101 - AND instruction / datapath reference*. https://personal.ntu.edu.sg/smitha/FYP_Gerald/andInstruction.html
