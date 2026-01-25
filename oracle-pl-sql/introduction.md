# Introducción a Oracle PL/SQL
- Oracle PL/SQL (Procedural Language/Structured Query Language) es un lenguaje de programación procedural extendido de SQL, desarrollado por Oracle Corporation. PL/SQL permite a los desarrolladores escribir código que combina la manipulación de datos con estructuras de control de flujo, facilitando la creación de aplicaciones más complejas y robustas.
- SQL no es un lenguaje procedural, lo que significa que no tiene capacidades para manejar estructuras de control como bucles o condicionales. PL/SQL llena este vacío al permitir a los desarrolladores escribir bloques de código que pueden incluir declaraciones SQL junto con lógica procedural.
- PL/SQL Language:
    Loops
    If-Else
    Variables
    Others
- SQL Comands
- Oracle PL/SQL se basa en schemas de bases de datos Oracle, que son colecciones de objetos de base de datos (tablas, vistas, índices, etc.) asociados a un usuario específico. Cada esquema tiene su propio espacio de nombres y puede contener múltiples objetos.

## Bloques PL/SQL
- El objeto básico de PL/SQL es un bloque, que consta de tres secciones principales:
    1. DECLARE: Sección opcional donde se declaran variables, constantes y tipos de datos.
    2. BEGIN: Sección obligatoria donde se escribe el código ejecutable, incluyendo declaraciones SQL y lógica procedural.
    3. EXCEPTION: Sección opcional para manejar errores y excepciones que puedan ocurrir durante la ejecución del bloque.
    4. END: Marca el final del bloque PL/SQL.
## Tipos de programas PL/SQL
- Existen distintos tipos de componentes PL/SQL que se pueden crear:
    - Bloques anónimos: Bloques de código que no tienen un nombre y se ejecutan una sola vez.
    - Procedimientos y funciones: Subprogramas nombrados que pueden aceptar parámetros y devolver resultados.
    - Triggers: Programas que se ejecutan automáticamente en respuesta a ciertos eventos en la base de datos.
    - Cursores: Estructuras que permiten manejar conjuntos de resultados de consultas SQL de manera controlada.

## Entornos para realizar la formación
1. Instalar Oracle Express Edition (XE) y Oracle SQL Developer en local (on-premise).
    - Oracle XE es una versión gratuita y ligera de la base de datos Oracle, ideal para desarrollo y aprendizaje.
    - Oracle SQL Developer es una herramienta gráfica que facilita la gestión de bases de datos Oracle y
2. Utilizar Oracle Live SQL, una plataforma en línea proporcionada por Oracle para practicar PL/SQL sin necesidad de instalar software adicional.
3. Oracle Apex on Cloud.
4. Otros entornos en la nube que ofrezcan soporte para bases de datos Oracle.

## Oracle Express Edition (XE)
- Oracle Database Express Edition (XE) es una versión gratuita y ligera de la base de datos Oracle, diseñada para desarrolladores, estudiantes y pequeñas aplicaciones. XE ofrece muchas de las características de las ediciones completas de Oracle Database, pero con ciertas limitaciones en términos de recursos y capacidades.
- Limitaciones de Oracle XE:
    - Tamaño máximo de la base de datos: 12 GB.
    - Uso máximo de memoria RAM: 2 GB.
    - Uso máximo de CPU: 2 núcleos.
- Solo se permite una instancia de base de datos por servidor.
- Carece de varias características avanzadas disponibles en las ediciones completas de Oracle Database.
### Docker de Oracle XE
```
docker run -d ^
  --name oracle-xe ^
  -p 1521:1521 ^
  -p 5500:5500 ^
  -e ORACLE_PWD=YourPassword123 ^
  -e ORACLE_CHARACTERSET=AL32UTF8 ^
  -v oracle-data:/opt/oracle/oradata ^
  gvenzl/oracle-xe:latest
```
### Comandos útiles
- sqlplus / as sysdba
- sqlplus system/YourPassword123@localhost:1521/XE
- sqlplus hr/hr@localhost:1521/XE
- SELECT * FROM v$version;
- SELECT username FROM dba_users;
- ALTER USER hr ACCOUNT UNLOCK;
- ALTER USER hr IDENTIFIED BY newpassword;
- SHOW USER;
- SHOW CON_NAME;
- DESC nombre_tabla;
- SET LINESIZE 200;
- SET PAGESIZE 100;
- COLUMN nombre_columna FORMAT A30;
- SPOOL salida.txt;
- @script.sql;
- EXIT;

# Términos comunes
- procedural: Relacionado con la programación que utiliza procedimientos o rutinas para realizar tareas específicas.

## Comandos de Querys en SQL

### Conceptos de la interfaz de línea de comandos
- SQL Plus es la interfaz de línea de comandos para interactuar con Oracle Database
- Permite ejecutar comandos SQL, PL/SQL y comandos propios de SQL Plus
- Ideal para automatización de scripts y tareas administrativas

### Comando START
- Ejecuta un archivo de script SQL desde SQL Plus
- Útil para cargar datos, crear estructuras o ejecutar procedimientos almacenados
- Sintaxis básica: @archivo.sql o START archivo.sql

### Scripts de tablas HR
- Oracle proporciona un esquema de ejemplo llamado HR (Human Resources)
- Contiene tablas como EMPLOYEES, DEPARTMENTS, JOBS, LOCATIONS
- Útil para practicar consultas y operaciones sin afectar datos reales

### Implementación de archivos de inserción
- Los archivos .sql pueden contener múltiples sentencias INSERT
- Se recomienda usar transacciones para mantener consistencia de datos
- Comando COMMIT confirma los cambios permanentemente
- Comando ROLLBACK revierte cambios no confirmados

```sql
-- insercion_empleados.sql
START crear_tablas_hr.sql;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES (100, 'Juan', 'Pérez', 'jperez@empresa.com', SYSDATE, 'IT_PROG');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES (101, 'María', 'González', 'mgonzalez@empresa.com', SYSDATE, 'SA_REP');

COMMIT;
```

## Logs de Oracle

### Ubicación de archivos de log
- Alert log: Registra eventos importantes de la base de datos
- Ubicación típica en XE: $ORACLE_BASE/diag/rdbms/xe/XE/trace/alert_XE.log
- En Windows: C:\app\oracle\diag\rdbms\xe\XE\trace\
- En Linux: /opt/oracle/diag/rdbms/xe/XE/trace/

### Tipos de logs
- Alert log: Errores, inicios, apagados, cambios estructurales
- Trace files: Información detallada de sesiones y procesos específicos
- Listener log: Conexiones entrantes al listener de Oracle

### Consultar ubicación desde SQL
```sql
SELECT value FROM v$diag_info WHERE name = 'Diag Trace';
```

### Lectura e interpretación
- Los logs se escriben en formato texto plano
- Incluyen timestamp de cada evento
- Mensajes de error incluyen código ORA-XXXXX
- Se recomienda revisar periódicamente para detectar problemas

```sql
-- Ver últimos errores en el alert log
SELECT originating_timestamp, message_text 
FROM v$diag_alert_ext 
WHERE message_text LIKE '%ORA-%' 
ORDER BY originating_timestamp DESC 
FETCH FIRST 10 ROWS ONLY;
```

## Bloques Anónimos

### Concepto
- Son bloques PL/SQL sin nombre que se ejecutan una sola vez
- No se almacenan en la base de datos
- Útiles para pruebas rápidas y ejecuciones puntuales
- Estructura básica: DECLARE, BEGIN, EXCEPTION, END

### Visualización de salida con DBMS_OUTPUT
- DBMS_OUTPUT.PUT_LINE imprime mensajes en consola
- Requiere activar la salida con SET SERVEROUTPUT ON
- El buffer tiene un tamaño limitado (por defecto 20000 bytes)
- Útil para depuración y seguimiento de ejecución

```sql
SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('Hola desde PL/SQL');
    DBMS_OUTPUT.PUT_LINE('La fecha actual es: ' || SYSDATE);
END;
/
```

### Prácticas de bloques anónimos
- Cálculos matemáticos simples
```sql
SET SERVEROUTPUT ON;

DECLARE
    v_numero1 NUMBER := 10;
    v_numero2 NUMBER := 5;
    v_resultado NUMBER;
BEGIN
    v_resultado := v_numero1 + v_numero2;
    DBMS_OUTPUT.PUT_LINE('La suma es: ' || v_resultado);
    
    v_resultado := v_numero1 * v_numero2;
    DBMS_OUTPUT.PUT_LINE('El producto es: ' || v_resultado);
END;
/
```

- Consultas con resultados
```sql
SET SERVEROUTPUT ON;

DECLARE
    v_nombre VARCHAR2(50);
    v_salario NUMBER;
BEGIN
    SELECT first_name, salary 
    INTO v_nombre, v_salario
    FROM employees
    WHERE employee_id = 100;
    
    DBMS_OUTPUT.PUT_LINE('Empleado: ' || v_nombre);
    DBMS_OUTPUT.PUT_LINE('Salario: ' || v_salario);
END;
/
```

## Variables en PL/SQL

### Concepto y utilidad
- Las variables almacenan valores temporales durante la ejecución
- Deben declararse en la sección DECLARE antes de usarse
- Tienen un tipo de dato específico
- Su alcance está limitado al bloque donde se declaran

### Sintaxis de declaración
- nombre_variable tipo_dato [NOT NULL] [:= valor_inicial];
- Los nombres deben comenzar con letra
- Pueden contener letras, números y guiones bajos
- No distinguen mayúsculas/minúsculas

### Tipos de variables
- Numéricos: NUMBER, INTEGER, BINARY_INTEGER
- Caracteres: VARCHAR2, CHAR, CLOB
- Fecha: DATE, TIMESTAMP
- Booleanos: BOOLEAN (TRUE, FALSE, NULL)
- Binarios: BLOB, RAW

```sql
DECLARE
    v_edad NUMBER(3);
    v_nombre VARCHAR2(50) := 'Juan';
    v_fecha DATE := SYSDATE;
    v_activo BOOLEAN := TRUE;
    v_salario NUMBER(10,2) := 5000.50;
BEGIN
    v_edad := 25;
    DBMS_OUTPUT.PUT_LINE('Nombre: ' || v_nombre);
    DBMS_OUTPUT.PUT_LINE('Edad: ' || v_edad);
END;
/
```

### Limitaciones de variables
- VARCHAR2 máximo 32767 bytes en PL/SQL (4000 en SQL)
- NUMBER permite hasta 38 dígitos de precisión
- No se pueden usar variables BOOLEAN directamente en SQL
- Las variables son case-insensitive

### Inicialización
- Puede hacerse en la declaración con :=
- Si no se inicializa, el valor es NULL por defecto
- Se recomienda inicializar para evitar errores

```sql
DECLARE
    v_contador NUMBER := 0;
    v_total NUMBER DEFAULT 100;
    v_mensaje VARCHAR2(100) := 'Iniciando proceso';
BEGIN
    DBMS_OUTPUT.PUT_LINE(v_mensaje);
    DBMS_OUTPUT.PUT_LINE('Contador: ' || v_contador);
END;
/
```

### Constantes
- Se declaran con la palabra clave CONSTANT
- Deben inicializarse en la declaración
- Su valor no puede cambiar durante la ejecución
- Útiles para valores fijos como tasas, límites

```sql
DECLARE
    c_iva CONSTANT NUMBER := 0.21;
    c_empresa CONSTANT VARCHAR2(50) := 'Mi Empresa S.A.';
    v_precio NUMBER := 100;
    v_total NUMBER;
BEGIN
    v_total := v_precio * (1 + c_iva);
    DBMS_OUTPUT.PUT_LINE('Empresa: ' || c_empresa);
    DBMS_OUTPUT.PUT_LINE('Total con IVA: ' || v_total);
END;
/
```

### NULL y NOT NULL
- NULL representa ausencia de valor
- NOT NULL obliga a que la variable tenga siempre un valor
- Operaciones con NULL generalmente retornan NULL
- NVL y COALESCE manejan valores NULL

```sql
DECLARE
    v_nombre VARCHAR2(50) NOT NULL := 'Pedro';
    v_apellido VARCHAR2(50);
    v_nombre_completo VARCHAR2(100);
BEGIN
    -- v_apellido es NULL por defecto
    v_nombre_completo := v_nombre || ' ' || NVL(v_apellido, 'Sin apellido');
    DBMS_OUTPUT.PUT_LINE(v_nombre_completo);
    
    -- Esto causaría error: v_nombre := NULL;
END;
/
```

### Variables BOOLEAN
- Solo existen en PL/SQL, no en SQL
- Tres valores posibles: TRUE, FALSE, NULL
- Útiles para control de flujo
- No se pueden imprimir directamente con DBMS_OUTPUT

```sql
DECLARE
    v_es_activo BOOLEAN := TRUE;
    v_tiene_descuento BOOLEAN;
BEGIN
    IF v_es_activo THEN
        DBMS_OUTPUT.PUT_LINE('El usuario está activo');
    END IF;
    
    IF v_tiene_descuento IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('No se ha definido descuento');
    END IF;
END;
/
```

## Tipo %TYPE y atributos

### Concepto de %TYPE
- Declara una variable con el mismo tipo que una columna de tabla
- Útil para mantener consistencia con la base de datos
- Si cambia el tipo de la columna, la variable se adapta automáticamente
- Reduce errores de incompatibilidad de tipos

```sql
DECLARE
    v_nombre employees.first_name%TYPE;
    v_salario employees.salary%TYPE;
BEGIN
    SELECT first_name, salary
    INTO v_nombre, v_salario
    FROM employees
    WHERE employee_id = 100;
    
    DBMS_OUTPUT.PUT_LINE('Empleado: ' || v_nombre);
    DBMS_OUTPUT.PUT_LINE('Salario: ' || v_salario);
END;
/
```

### Operadores en PL/SQL
- Aritméticos: +, -, *, /, ** (potencia), MOD (módulo)
- Relacionales: =, !=, <, >, <=, >=
- Lógicos: AND, OR, NOT
- Concatenación: ||

```sql
DECLARE
    v_a NUMBER := 10;
    v_b NUMBER := 3;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Suma: ' || (v_a + v_b));
    DBMS_OUTPUT.PUT_LINE('División: ' || (v_a / v_b));
    DBMS_OUTPUT.PUT_LINE('Módulo: ' || MOD(v_a, v_b));
    DBMS_OUTPUT.PUT_LINE('Potencia: ' || (v_a ** 2));
END;
/
```

### Bloques anidados
- Un bloque PL/SQL puede contener otros bloques dentro
- Cada bloque tiene su propia sección DECLARE
- Útil para organizar código y manejar excepciones específicas

```sql
DECLARE
    v_externo NUMBER := 100;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Bloque externo: ' || v_externo);
    
    DECLARE
        v_interno NUMBER := 50;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Bloque interno: ' || v_interno);
        DBMS_OUTPUT.PUT_LINE('Acceso a externa: ' || v_externo);
    END;
    
    -- v_interno no es accesible aquí
    DBMS_OUTPUT.PUT_LINE('Fin bloque externo');
END;
/
```

### Ámbito de variables
- Variables locales: Solo accesibles en el bloque donde se declaran
- Variables globales (del bloque padre): Accesibles en bloques internos
- Las variables internas con mismo nombre ocultan las externas
- Se puede acceder a variables externas usando etiquetas

```sql
<<bloque_externo>>
DECLARE
    v_numero NUMBER := 100;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Externa: ' || v_numero);
    
    DECLARE
        v_numero NUMBER := 50;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Interna: ' || v_numero);
        DBMS_OUTPUT.PUT_LINE('Externa etiquetada: ' || bloque_externo.v_numero);
    END;
END;
/
```

### Funciones SQL en PL/SQL
- La mayoría de funciones SQL son válidas en PL/SQL
- Útiles para manipulación de cadenas, fechas y números
- Se pueden usar en asignaciones y expresiones

#### Funciones de caracteres
- UPPER: Convierte a mayúsculas
- LOWER: Convierte a minúsculas
- INITCAP: Primera letra en mayúscula
- SUBSTR: Extrae subcadena
- LENGTH: Longitud de cadena
- TRIM: Elimina espacios

```sql
DECLARE
    v_texto VARCHAR2(50) := 'oracle database';
BEGIN
    DBMS_OUTPUT.PUT_LINE('Original: ' || v_texto);
    DBMS_OUTPUT.PUT_LINE('Mayúsculas: ' || UPPER(v_texto));
    DBMS_OUTPUT.PUT_LINE('Primera letra: ' || INITCAP(v_texto));
    DBMS_OUTPUT.PUT_LINE('Subcadena: ' || SUBSTR(v_texto, 1, 6));
    DBMS_OUTPUT.PUT_LINE('Longitud: ' || LENGTH(v_texto));
END;
/
```

#### Funciones de fecha
- SYSDATE: Fecha y hora actual
- TO_CHAR: Convierte fecha a cadena
- TO_DATE: Convierte cadena a fecha
- ADD_MONTHS: Suma meses a una fecha
- MONTHS_BETWEEN: Meses entre dos fechas

```sql
DECLARE
    v_fecha DATE := SYSDATE;
    v_texto VARCHAR2(50);
BEGIN
    DBMS_OUTPUT.PUT_LINE('Fecha actual: ' || v_fecha);
    
    v_texto := TO_CHAR(v_fecha, 'DD/MM/YYYY HH24:MI:SS');
    DBMS_OUTPUT.PUT_LINE('Formateada: ' || v_texto);
    
    v_fecha := TO_DATE('15/03/2024', 'DD/MM/YYYY');
    DBMS_OUTPUT.PUT_LINE('Nueva fecha: ' || v_fecha);
    
    DBMS_OUTPUT.PUT_LINE('En 3 meses: ' || ADD_MONTHS(v_fecha, 3));
END;
/
```

#### Funciones numéricas
- ROUND: Redondea número
- TRUNC: Trunca número
- FLOOR: Redondea hacia abajo
- CEIL: Redondea hacia arriba
- ABS: Valor absoluto
- POWER: Potencia

```sql
DECLARE
    v_numero NUMBER := 15.7;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Original: ' || v_numero);
    DBMS_OUTPUT.PUT_LINE('Redondeado: ' || ROUND(v_numero));
    DBMS_OUTPUT.PUT_LINE('Truncado: ' || TRUNC(v_numero));
    DBMS_OUTPUT.PUT_LINE('Floor: ' || FLOOR(v_numero));
    DBMS_OUTPUT.PUT_LINE('Ceil: ' || CEIL(v_numero));
END;
/
```

### Funciones de grupo
- COUNT, SUM, AVG, MAX, MIN
- No se pueden usar directamente en asignaciones PL/SQL
- Deben usarse dentro de SELECT INTO
- Operan sobre conjuntos de filas

```sql
DECLARE
    v_total NUMBER;
    v_promedio NUMBER;
    v_maximo NUMBER;
BEGIN
    SELECT COUNT(*), AVG(salary), MAX(salary)
    INTO v_total, v_promedio, v_maximo
    FROM employees;
    
    DBMS_OUTPUT.PUT_LINE('Total empleados: ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Salario promedio: ' || v_promedio);
    DBMS_OUTPUT.PUT_LINE('Salario máximo: ' || v_maximo);
END;
/
```

### Función DECODE
- Realiza comparaciones condicionales tipo CASE
- Similar a un IF-THEN-ELSE en una expresión
- Compara un valor con múltiples opciones
- Retorna un valor según la coincidencia

```sql
DECLARE
    v_departamento NUMBER := 10;
    v_nombre_depto VARCHAR2(50);
BEGIN
    v_nombre_depto := DECODE(v_departamento,
                             10, 'Ventas',
                             20, 'Marketing',
                             30, 'IT',
                             'Desconocido');
    
    DBMS_OUTPUT.PUT_LINE('Departamento: ' || v_nombre_depto);
END;
/
```

## Estructuras de Control

### Operadores lógicos y relacionales
- Lógicos: AND, OR, NOT
- Relacionales: =, !=, <>, <, >, <=, >=
- Especiales: IS NULL, IS NOT NULL, BETWEEN, IN, LIKE

```sql
DECLARE
    v_edad NUMBER := 25;
    v_salario NUMBER := 3000;
BEGIN
    IF v_edad >= 18 AND v_salario > 2000 THEN
        DBMS_OUTPUT.PUT_LINE('Cumple criterios');
    END IF;
    
    IF v_edad BETWEEN 20 AND 30 THEN
        DBMS_OUTPUT.PUT_LINE('Edad en rango válido');
    END IF;
END;
/
```

### Comando IF
- IF condición THEN: Ejecuta si la condición es verdadera
- ELSIF condición THEN: Evalúa otra condición
- ELSE: Se ejecuta si ninguna condición es verdadera
- END IF: Cierra la estructura

```sql
DECLARE
    v_nota NUMBER := 85;
    v_calificacion VARCHAR2(20);
BEGIN
    IF v_nota >= 90 THEN
        v_calificacion := 'Excelente';
    ELSIF v_nota >= 70 THEN
        v_calificacion := 'Bueno';
    ELSIF v_nota >= 50 THEN
        v_calificacion := 'Regular';
    ELSE
        v_calificacion := 'Insuficiente';
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Calificación: ' || v_calificacion);
END;
/
```

### Comando CASE
- Evalúa una expresión y ejecuta código según el resultado
- Más legible que múltiples IF-ELSIF para comparaciones
- Tiene dos variantes: simple y searched

#### CASE simple
```sql
DECLARE
    v_dia NUMBER := 3;
    v_nombre_dia VARCHAR2(20);
BEGIN
    v_nombre_dia := CASE v_dia
        WHEN 1 THEN 'Lunes'
        WHEN 2 THEN 'Martes'
        WHEN 3 THEN 'Miércoles'
        WHEN 4 THEN 'Jueves'
        WHEN 5 THEN 'Viernes'
        ELSE 'Fin de semana'
    END;
    
    DBMS_OUTPUT.PUT_LINE('Día: ' || v_nombre_dia);
END;
/
```

### Searched CASE
- Evalúa múltiples condiciones independientes
- Más flexible que CASE simple
- Puede usar diferentes variables en cada condición

```sql
DECLARE
    v_edad NUMBER := 25;
    v_salario NUMBER := 3500;
    v_categoria VARCHAR2(30);
BEGIN
    v_categoria := CASE
        WHEN v_edad < 18 THEN 'Menor de edad'
        WHEN v_edad >= 18 AND v_salario > 3000 THEN 'Adulto con buen salario'
        WHEN v_edad >= 18 AND v_salario <= 3000 THEN 'Adulto salario básico'
        ELSE 'Sin categoría'
    END;
    
    DBMS_OUTPUT.PUT_LINE('Categoría: ' || v_categoria);
END;
/
```

### Bucle LOOP básico
- LOOP: Inicia el bucle
- EXIT WHEN: Sale del bucle cuando la condición es verdadera
- END LOOP: Cierra el bucle
- Útil cuando no se conoce el número de iteraciones

```sql
DECLARE
    v_contador NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Iteración: ' || v_contador);
        v_contador := v_contador + 1;
        
        EXIT WHEN v_contador > 5;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Fin del bucle');
END;
/
```

### Loops anidados
- Un loop puede contener otros loops dentro
- Cada loop necesita su propia condición de salida
- Útil para procesar estructuras matriciales o relacionales

```sql
DECLARE
    v_fila NUMBER := 1;
    v_columna NUMBER;
BEGIN
    LOOP
        v_columna := 1;
        
        LOOP
            DBMS_OUTPUT.PUT_LINE('Fila: ' || v_fila || ', Columna: ' || v_columna);
            v_columna := v_columna + 1;
            EXIT WHEN v_columna > 3;
        END LOOP;
        
        v_fila := v_fila + 1;
        EXIT WHEN v_fila > 3;
    END LOOP;
END;
/
```

### Comando CONTINUE
- Salta a la siguiente iteración del bucle
- Ignora el código restante en la iteración actual
- Útil para filtrar ciertas iteraciones

```sql
DECLARE
    v_contador NUMBER := 0;
BEGIN
    LOOP
        v_contador := v_contador + 1;
        
        IF MOD(v_contador, 2) = 0 THEN
            CONTINUE;
        END IF;
        
        DBMS_OUTPUT.PUT_LINE('Número impar: ' || v_contador);
        
        EXIT WHEN v_contador >= 10;
    END LOOP;
END;
/
```

### Bucle FOR
- FOR variable IN rango LOOP: Itera sobre un rango de valores
- La variable se declara automáticamente
- El rango puede ser ascendente o descendente (REVERSE)
- No requiere incrementar manualmente el contador

```sql
BEGIN
    FOR i IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Contador: ' || i);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Cuenta regresiva:');
    FOR i IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/
```

### Ejemplo con tabla
```sql
BEGIN
    FOR emp_rec IN (SELECT first_name, salary FROM employees WHERE department_id = 10) LOOP
        DBMS_OUTPUT.PUT_LINE('Empleado: ' || emp_rec.first_name || 
                           ', Salario: ' || emp_rec.salary);
    END LOOP;
END;
/
```

### Bucle WHILE
- WHILE condición LOOP: Ejecuta mientras la condición sea verdadera
- La condición se evalúa antes de cada iteración
- Si la condición es falsa desde el inicio, no se ejecuta ninguna vez
- Requiere modificar la condición dentro del bucle

```sql
DECLARE
    v_contador NUMBER := 1;
    v_suma NUMBER := 0;
BEGIN
    WHILE v_contador <= 10 LOOP
        v_suma := v_suma + v_contador;
        DBMS_OUTPUT.PUT_LINE('Suma parcial: ' || v_suma);
        v_contador := v_contador + 1;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Suma total: ' || v_suma);
END;
/
```

### Comando GOTO
- Transfiere el control a una etiqueta específica
- Se usa <<nombre_etiqueta>> para definir etiquetas
- No es recomendado en programación moderna
- Puede hacer el código difícil de leer y mantener
- Útil en casos muy específicos de manejo de errores

```sql
DECLARE
    v_numero NUMBER := 5;
BEGIN
    IF v_numero < 0 THEN
        GOTO etiqueta_error;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Número válido: ' || v_numero);
    GOTO etiqueta_fin;
    
    <<etiqueta_error>>
    DBMS_OUTPUT.PUT_LINE('Error: número negativo');
    
    <<etiqueta_fin>>
    DBMS_OUTPUT.PUT_LINE('Fin del programa');
END;
/
```