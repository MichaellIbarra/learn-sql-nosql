-- ===================================================================
-- GUÍA COMPLETA DE SQL ORACLE
-- ===================================================================

-- ===================================================================
-- 1. SELECT - CONSULTAS BÁSICAS
-- ===================================================================

-- SELECT simple - Todas las columnas
SELECT * FROM empleados;

-- SELECT específico - Columnas específicas
SELECT nombre, apellido, salario FROM empleados;

-- SELECT con alias
SELECT nombre AS "Nombre Empleado", 
       salario AS "Salario Mensual" 
FROM empleados;

-- SELECT DISTINCT - Valores únicos
SELECT DISTINCT departamento FROM empleados;

-- SELECT con literales
SELECT nombre, 'trabaja en' AS texto, departamento 
FROM empleados;

-- ===================================================================
-- 2. TIPOS DE DATOS Y FORMATOS
-- ===================================================================

-- CHAR - Longitud fija
CREATE TABLE ejemplo_char (
    codigo CHAR(5),           -- Siempre 5 caracteres
    descripcion CHAR(10)
);

-- VARCHAR2 - Longitud variable
CREATE TABLE ejemplo_varchar (
    nombre VARCHAR2(50),      -- Hasta 50 caracteres
    direccion VARCHAR2(200)
);

-- NUMBER - Números
CREATE TABLE ejemplo_number (
    entero NUMBER(5),         -- Hasta 99999
    decimal_num NUMBER(10,2), -- 8 enteros, 2 decimales
    precio NUMBER
);

-- DATE - Fechas
CREATE TABLE ejemplo_date (
    fecha_nacimiento DATE,
    fecha_contrato DATE
);

-- TIMESTAMP - Fecha y hora precisa
CREATE TABLE ejemplo_timestamp (
    fecha_hora TIMESTAMP,
    fecha_zona TIMESTAMP WITH TIME ZONE
);

-- CLOB - Textos grandes
CREATE TABLE ejemplo_clob (
    id NUMBER,
    descripcion_larga CLOB
);

-- BLOB - Datos binarios
CREATE TABLE ejemplo_blob (
    id NUMBER,
    imagen BLOB
);

-- ===================================================================
-- 3. FORMATO DE FECHAS
-- ===================================================================

-- Formato de fecha estándar
SELECT TO_CHAR(SYSDATE, 'DD/MM/YYYY') AS fecha_actual FROM DUAL;

-- Formatos comunes de fecha
SELECT TO_CHAR(SYSDATE, 'DD-MON-YYYY') AS formato1,
       TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS') AS formato2,
       TO_CHAR(SYSDATE, 'DAY, DD "de" MONTH "de" YYYY') AS formato3,
       TO_CHAR(SYSDATE, 'YYYY-MM-DD') AS formato_iso
FROM DUAL;

-- Convertir string a fecha
SELECT TO_DATE('15/03/2024', 'DD/MM/YYYY') AS fecha_convertida FROM DUAL;

-- ===================================================================
-- 4. FORMATO DE NÚMEROS
-- ===================================================================

-- Formato de números con TO_CHAR
SELECT TO_CHAR(12345.67, '99,999.99') AS numero_formato1,
       TO_CHAR(12345.67, 'L99,999.99') AS con_moneda,
       TO_CHAR(12345.67, '999999.00') AS decimales_fijos,
       TO_CHAR(0.75, '0.99') AS decimal
FROM DUAL;

-- Formato de moneda
SELECT nombre,
       TO_CHAR(salario, 'L99,999.99') AS salario_formato
FROM empleados;

-- ===================================================================
-- 5. FORMATO DE CARACTERES
-- ===================================================================

-- Funciones de caracteres
SELECT UPPER('hola') AS mayusculas,
       LOWER('HOLA') AS minusculas,
       INITCAP('hola mundo') AS primera_mayuscula,
       LENGTH('texto') AS longitud,
       SUBSTR('Oracle Database', 1, 6) AS subcadena,
       CONCAT('Hola', ' Mundo') AS concatenar,
       'Hola' || ' ' || 'Mundo' AS concatenar2,
       TRIM('  texto  ') AS sin_espacios,
       REPLACE('Hola Mundo', 'Mundo', 'Oracle') AS reemplazar,
       LPAD('123', 6, '0') AS rellenar_izq,
       RPAD('123', 6, '0') AS rellenar_der
FROM DUAL;

-- ===================================================================
-- 6. WHERE - FILTROS
-- ===================================================================

-- Comparaciones básicas
SELECT * FROM empleados WHERE salario > 3000;
SELECT * FROM empleados WHERE departamento = 'Ventas';
SELECT * FROM empleados WHERE salario BETWEEN 2000 AND 5000;
SELECT * FROM empleados WHERE departamento IN ('Ventas', 'Marketing', 'IT');

-- LIKE - Patrones de búsqueda
SELECT * FROM empleados WHERE nombre LIKE 'A%';        -- Empieza con A
SELECT * FROM empleados WHERE nombre LIKE '%a';        -- Termina con a
SELECT * FROM empleados WHERE nombre LIKE '%an%';      -- Contiene 'an'
SELECT * FROM empleados WHERE nombre LIKE '_a%';       -- Segunda letra es 'a'

-- Operadores lógicos
SELECT * FROM empleados 
WHERE salario > 3000 AND departamento = 'Ventas';

SELECT * FROM empleados 
WHERE departamento = 'Ventas' OR departamento = 'Marketing';

SELECT * FROM empleados 
WHERE NOT departamento = 'IT';

-- NULL
SELECT * FROM empleados WHERE comision IS NULL;
SELECT * FROM empleados WHERE comision IS NOT NULL;

-- ===================================================================
-- 7. ORDER BY - ORDENAMIENTO
-- ===================================================================

-- Ordenamiento ascendente
SELECT * FROM empleados ORDER BY salario;
SELECT * FROM empleados ORDER BY salario ASC;

-- Ordenamiento descendente
SELECT * FROM empleados ORDER BY salario DESC;

-- Ordenamiento por múltiples columnas
SELECT * FROM empleados 
ORDER BY departamento, salario DESC;

-- Ordenamiento por posición de columna
SELECT nombre, salario FROM empleados ORDER BY 2 DESC;

-- NULLS FIRST / NULLS LAST
SELECT * FROM empleados ORDER BY comision NULLS FIRST;
SELECT * FROM empleados ORDER BY comision DESC NULLS LAST;

-- ===================================================================
-- 8. FUNCIONES DE AGREGACIÓN
-- ===================================================================

-- Funciones básicas
SELECT COUNT(*) AS total_empleados FROM empleados;
SELECT COUNT(DISTINCT departamento) AS total_departamentos FROM empleados;
SELECT SUM(salario) AS suma_salarios FROM empleados;
SELECT AVG(salario) AS salario_promedio FROM empleados;
SELECT MAX(salario) AS salario_maximo FROM empleados;
SELECT MIN(salario) AS salario_minimo FROM empleados;

-- Múltiples agregaciones
SELECT COUNT(*) AS total,
       SUM(salario) AS suma,
       AVG(salario) AS promedio,
       MAX(salario) AS maximo,
       MIN(salario) AS minimo
FROM empleados;

-- ===================================================================
-- 9. GROUP BY - AGRUPAMIENTO
-- ===================================================================

-- GROUP BY simple
SELECT departamento, COUNT(*) AS total_empleados
FROM empleados
GROUP BY departamento;

-- GROUP BY con múltiples agregaciones
SELECT departamento,
       COUNT(*) AS cantidad,
       AVG(salario) AS salario_promedio,
       MAX(salario) AS salario_max,
       MIN(salario) AS salario_min
FROM empleados
GROUP BY departamento;

-- GROUP BY con múltiples columnas
SELECT departamento, ciudad, COUNT(*) AS total
FROM empleados
GROUP BY departamento, ciudad;

-- ===================================================================
-- 10. HAVING - FILTRO DE GRUPOS
-- ===================================================================

-- HAVING - filtrar después de agrupar
SELECT departamento, AVG(salario) AS promedio
FROM empleados
GROUP BY departamento
HAVING AVG(salario) > 3000;

-- WHERE y HAVING juntos
SELECT departamento, COUNT(*) AS total
FROM empleados
WHERE salario > 2000
GROUP BY departamento
HAVING COUNT(*) > 5;

-- ===================================================================
-- 11. JOINS - UNIONES DE TABLAS
-- ===================================================================

-- Tablas de ejemplo para JOINS
CREATE TABLE departamentos (
    id_depto NUMBER PRIMARY KEY,
    nombre_depto VARCHAR2(50),
    ubicacion VARCHAR2(100)
);

CREATE TABLE empleados_join (
    id_empleado NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    id_depto NUMBER,
    salario NUMBER
);

-- -------------------------------------------------------------------
-- INNER JOIN - Solo registros que coinciden en ambas tablas
-- -------------------------------------------------------------------

-- INNER JOIN sintaxis ANSI
SELECT e.nombre, e.salario, d.nombre_depto, d.ubicacion
FROM empleados_join e
INNER JOIN departamentos d ON e.id_depto = d.id_depto;

-- INNER JOIN sintaxis alternativa
SELECT e.nombre, e.salario, d.nombre_depto, d.ubicacion
FROM empleados_join e
JOIN departamentos d ON e.id_depto = d.id_depto;

-- INNER JOIN con WHERE adicional
SELECT e.nombre, e.salario, d.nombre_depto
FROM empleados_join e
INNER JOIN departamentos d ON e.id_depto = d.id_depto
WHERE e.salario > 3000;

-- -------------------------------------------------------------------
-- LEFT JOIN (LEFT OUTER JOIN) - Todos de la tabla izquierda
-- -------------------------------------------------------------------

-- LEFT JOIN - Muestra todos los empleados, con o sin departamento
SELECT e.nombre, e.salario, d.nombre_depto
FROM empleados_join e
LEFT JOIN departamentos d ON e.id_depto = d.id_depto;

-- LEFT JOIN con filtro de NULL
SELECT e.nombre, e.salario
FROM empleados_join e
LEFT JOIN departamentos d ON e.id_depto = d.id_depto
WHERE d.id_depto IS NULL;  -- Empleados sin departamento

-- -------------------------------------------------------------------
-- RIGHT JOIN (RIGHT OUTER JOIN) - Todos de la tabla derecha
-- -------------------------------------------------------------------

-- RIGHT JOIN - Muestra todos los departamentos, con o sin empleados
SELECT e.nombre, d.nombre_depto, d.ubicacion
FROM empleados_join e
RIGHT JOIN departamentos d ON e.id_depto = d.id_depto;

-- RIGHT JOIN para encontrar departamentos sin empleados
SELECT d.nombre_depto, d.ubicacion
FROM empleados_join e
RIGHT JOIN departamentos d ON e.id_depto = d.id_depto
WHERE e.id_empleado IS NULL;

-- -------------------------------------------------------------------
-- FULL JOIN (FULL OUTER JOIN) - Todos los registros de ambas tablas
-- -------------------------------------------------------------------

-- FULL JOIN - Muestra todo, coincida o no
SELECT e.nombre, e.salario, d.nombre_depto, d.ubicacion
FROM empleados_join e
FULL OUTER JOIN departamentos d ON e.id_depto = d.id_depto;

-- -------------------------------------------------------------------
-- CROSS JOIN - Producto cartesiano
-- -------------------------------------------------------------------

-- CROSS JOIN - Todas las combinaciones posibles
SELECT e.nombre, d.nombre_depto
FROM empleados_join e
CROSS JOIN departamentos d;

-- CROSS JOIN sintaxis Oracle tradicional
SELECT e.nombre, d.nombre_depto
FROM empleados_join e, departamentos d;

-- -------------------------------------------------------------------
-- SELF JOIN - Unir tabla consigo misma
-- -------------------------------------------------------------------

-- SELF JOIN - Ejemplo: empleados y sus jefes
CREATE TABLE empleados_jerarquia (
    id_empleado NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    id_jefe NUMBER
);

SELECT e.nombre AS empleado, 
       j.nombre AS jefe
FROM empleados_jerarquia e
LEFT JOIN empleados_jerarquia j ON e.id_jefe = j.id_empleado;

-- -------------------------------------------------------------------
-- NATURAL JOIN - Join automático por columnas con el mismo nombre
-- -------------------------------------------------------------------

-- NATURAL JOIN
SELECT e.nombre, d.nombre_depto
FROM empleados_join e
NATURAL JOIN departamentos d;

-- -------------------------------------------------------------------
-- JOIN con múltiples tablas
-- -------------------------------------------------------------------

CREATE TABLE proyectos (
    id_proyecto NUMBER PRIMARY KEY,
    nombre_proyecto VARCHAR2(100),
    id_depto NUMBER
);

-- JOIN de 3 tablas
SELECT e.nombre AS empleado,
       d.nombre_depto AS departamento,
       p.nombre_proyecto AS proyecto
FROM empleados_join e
INNER JOIN departamentos d ON e.id_depto = d.id_depto
INNER JOIN proyectos p ON d.id_depto = p.id_depto;

-- ===================================================================
-- 12. SUBCONSULTAS (SUBQUERIES)
-- ===================================================================

-- Subconsulta en WHERE
SELECT nombre, salario
FROM empleados
WHERE salario > (SELECT AVG(salario) FROM empleados);

-- Subconsulta con IN
SELECT nombre, departamento
FROM empleados
WHERE departamento IN (
    SELECT nombre_depto 
    FROM departamentos 
    WHERE ubicacion = 'Madrid'
);

-- Subconsulta con EXISTS
SELECT nombre
FROM empleados e
WHERE EXISTS (
    SELECT 1 
    FROM departamentos d 
    WHERE d.id_depto = e.id_depto 
    AND d.ubicacion = 'Madrid'
);

-- Subconsulta en FROM (tabla derivada)
SELECT dept, promedio
FROM (
    SELECT departamento AS dept, AVG(salario) AS promedio
    FROM empleados
    GROUP BY departamento
)
WHERE promedio > 3000;

-- Subconsulta en SELECT
SELECT nombre,
       salario,
       (SELECT AVG(salario) FROM empleados) AS salario_promedio
FROM empleados;

-- Subconsulta correlacionada
SELECT e1.nombre, e1.salario, e1.departamento
FROM empleados e1
WHERE e1.salario > (
    SELECT AVG(e2.salario)
    FROM empleados e2
    WHERE e2.departamento = e1.departamento
);

-- ===================================================================
-- 13. OPERADORES DE CONJUNTO
-- ===================================================================

-- UNION - Combina resultados sin duplicados
SELECT nombre FROM empleados WHERE departamento = 'Ventas'
UNION
SELECT nombre FROM empleados WHERE salario > 5000;

-- UNION ALL - Combina resultados con duplicados
SELECT nombre FROM empleados WHERE departamento = 'Ventas'
UNION ALL
SELECT nombre FROM empleados WHERE salario > 5000;

-- INTERSECT - Solo registros en ambas consultas
SELECT nombre FROM empleados WHERE departamento = 'Ventas'
INTERSECT
SELECT nombre FROM empleados WHERE salario > 3000;

-- MINUS - Registros en la primera pero no en la segunda
SELECT nombre FROM empleados WHERE departamento = 'Ventas'
MINUS
SELECT nombre FROM empleados WHERE salario > 5000;

-- ===================================================================
-- 14. FUNCIONES DE VENTANA (ANALYTIC FUNCTIONS)
-- ===================================================================

-- ROW_NUMBER - Número de fila
SELECT nombre, departamento, salario,
       ROW_NUMBER() OVER (ORDER BY salario DESC) AS ranking
FROM empleados;

-- RANK - Ranking con empates
SELECT nombre, departamento, salario,
       RANK() OVER (ORDER BY salario DESC) AS ranking
FROM empleados;

-- DENSE_RANK - Ranking denso
SELECT nombre, departamento, salario,
       DENSE_RANK() OVER (ORDER BY salario DESC) AS ranking
FROM empleados;

-- PARTITION BY - Ventanas por grupo
SELECT nombre, departamento, salario,
       RANK() OVER (PARTITION BY departamento ORDER BY salario DESC) AS ranking_depto
FROM empleados;

-- Funciones de agregación con ventanas
SELECT nombre, departamento, salario,
       AVG(salario) OVER (PARTITION BY departamento) AS promedio_depto,
       SUM(salario) OVER (PARTITION BY departamento) AS total_depto
FROM empleados;

-- LAG - Valor de fila anterior
SELECT nombre, salario,
       LAG(salario, 1) OVER (ORDER BY salario) AS salario_anterior
FROM empleados;

-- LEAD - Valor de fila siguiente
SELECT nombre, salario,
       LEAD(salario, 1) OVER (ORDER BY salario) AS salario_siguiente
FROM empleados;

-- FIRST_VALUE y LAST_VALUE
SELECT nombre, departamento, salario,
       FIRST_VALUE(salario) OVER (PARTITION BY departamento ORDER BY salario) AS salario_min_depto,
       LAST_VALUE(salario) OVER (PARTITION BY departamento ORDER BY salario 
           ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS salario_max_depto
FROM empleados;

-- ===================================================================
-- 15. CASE - EXPRESIONES CONDICIONALES
-- ===================================================================

-- CASE simple
SELECT nombre, salario,
       CASE 
           WHEN salario < 2000 THEN 'Bajo'
           WHEN salario BETWEEN 2000 AND 4000 THEN 'Medio'
           WHEN salario > 4000 THEN 'Alto'
           ELSE 'Sin clasificar'
       END AS categoria_salario
FROM empleados;

-- CASE con expresión
SELECT nombre, departamento,
       CASE departamento
           WHEN 'Ventas' THEN 'Comercial'
           WHEN 'IT' THEN 'Tecnología'
           WHEN 'RRHH' THEN 'Recursos Humanos'
           ELSE 'Otro'
       END AS area
FROM empleados;

-- DECODE (alternativa Oracle)
SELECT nombre, departamento,
       DECODE(departamento,
              'Ventas', 'Comercial',
              'IT', 'Tecnología',
              'RRHH', 'Recursos Humanos',
              'Otro') AS area
FROM empleados;

-- ===================================================================
-- 16. FUNCIONES DE FECHA
-- ===================================================================

-- Fecha actual
SELECT SYSDATE AS fecha_actual FROM DUAL;
SELECT CURRENT_DATE AS fecha_actual FROM DUAL;
SELECT CURRENT_TIMESTAMP AS timestamp_actual FROM DUAL;

-- Operaciones con fechas
SELECT SYSDATE AS hoy,
       SYSDATE + 7 AS siguiente_semana,
       SYSDATE - 7 AS semana_pasada,
       SYSDATE + 1/24 AS en_una_hora,
       ADD_MONTHS(SYSDATE, 1) AS siguiente_mes,
       ADD_MONTHS(SYSDATE, -1) AS mes_pasado
FROM DUAL;

-- Diferencia entre fechas
SELECT SYSDATE - TO_DATE('01/01/2024', 'DD/MM/YYYY') AS dias_transcurridos
FROM DUAL;

SELECT MONTHS_BETWEEN(SYSDATE, TO_DATE('01/01/2024', 'DD/MM/YYYY')) AS meses_entre
FROM DUAL;

-- EXTRACT - Extraer partes de fecha
SELECT EXTRACT(YEAR FROM SYSDATE) AS año,
       EXTRACT(MONTH FROM SYSDATE) AS mes,
       EXTRACT(DAY FROM SYSDATE) AS dia
FROM DUAL;

-- TRUNC y ROUND con fechas
SELECT TRUNC(SYSDATE) AS fecha_sin_hora,
       TRUNC(SYSDATE, 'MM') AS primer_dia_mes,
       TRUNC(SYSDATE, 'YYYY') AS primer_dia_año,
       ROUND(SYSDATE, 'MM') AS redondear_mes
FROM DUAL;

-- NEXT_DAY y LAST_DAY
SELECT NEXT_DAY(SYSDATE, 'MONDAY') AS siguiente_lunes,
       LAST_DAY(SYSDATE) AS ultimo_dia_mes
FROM DUAL;

-- ===================================================================
-- 17. FUNCIONES NUMÉRICAS
-- ===================================================================

-- Funciones matemáticas básicas
SELECT ABS(-15) AS valor_absoluto,
       ROUND(15.756, 2) AS redondear,
       TRUNC(15.756, 2) AS truncar,
       CEIL(15.3) AS techo,
       FLOOR(15.9) AS piso,
       MOD(17, 5) AS modulo,
       POWER(2, 3) AS potencia,
       SQRT(16) AS raiz_cuadrada,
       SIGN(-15) AS signo
FROM DUAL;

-- ===================================================================
-- 18. FUNCIONES DE CONVERSIÓN
-- ===================================================================

-- TO_CHAR - Convertir a cadena
SELECT TO_CHAR(SYSDATE, 'DD/MM/YYYY') AS fecha_texto,
       TO_CHAR(12345.67, '99,999.99') AS numero_texto
FROM DUAL;

-- TO_NUMBER - Convertir a número
SELECT TO_NUMBER('12345.67') AS numero FROM DUAL;

-- TO_DATE - Convertir a fecha
SELECT TO_DATE('15/03/2024', 'DD/MM/YYYY') AS fecha FROM DUAL;

-- CAST - Conversión genérica
SELECT CAST('123' AS NUMBER) AS numero,
       CAST(SYSDATE AS TIMESTAMP) AS timestamp
FROM DUAL;

-- ===================================================================
-- 19. FUNCIONES NULL
-- ===================================================================

-- NVL - Reemplazar NULL
SELECT nombre, NVL(comision, 0) AS comision
FROM empleados;

-- NVL2 - Valor si NULL y valor si no NULL
SELECT nombre, NVL2(comision, comision * 2, 100) AS comision_calculada
FROM empleados;

-- NULLIF - Retorna NULL si son iguales
SELECT NULLIF(10, 10) AS resultado1,
       NULLIF(10, 20) AS resultado2
FROM DUAL;

-- COALESCE - Primer valor no nulo
SELECT nombre,
       COALESCE(comision, bonus, 0) AS compensacion_extra
FROM empleados;

-- ===================================================================
-- 20. INSERT - INSERTAR DATOS
-- ===================================================================

-- INSERT básico
INSERT INTO empleados (id, nombre, apellido, departamento, salario)
VALUES (1, 'Juan', 'Pérez', 'Ventas', 3000);

-- INSERT múltiples valores (Oracle 23c+)
INSERT INTO empleados (id, nombre, apellido, departamento, salario)
VALUES 
    (2, 'María', 'García', 'IT', 4000),
    (3, 'Pedro', 'López', 'Marketing', 3500),
    (4, 'Ana', 'Martínez', 'Ventas', 3200);

-- INSERT ALL - Múltiples inserts
INSERT ALL
    INTO empleados VALUES (5, 'Carlos', 'Sánchez', 'IT', 4500)
    INTO empleados VALUES (6, 'Laura', 'Fernández', 'RRHH', 3800)
SELECT * FROM DUAL;

-- INSERT desde SELECT
INSERT INTO empleados_backup
SELECT * FROM empleados WHERE departamento = 'Ventas';

-- ===================================================================
-- 21. UPDATE - ACTUALIZAR DATOS
-- ===================================================================

-- UPDATE simple
UPDATE empleados
SET salario = 3500
WHERE id = 1;

-- UPDATE múltiples columnas
UPDATE empleados
SET salario = salario * 1.10,
    departamento = 'Ventas Premium'
WHERE departamento = 'Ventas' AND salario > 4000;

-- UPDATE con subconsulta
UPDATE empleados e
SET salario = (
    SELECT AVG(salario) * 1.1
    FROM empleados
    WHERE departamento = e.departamento
)
WHERE departamento = 'IT';

-- ===================================================================
-- 22. DELETE - ELIMINAR DATOS
-- ===================================================================

-- DELETE simple
DELETE FROM empleados WHERE id = 1;

-- DELETE con condición
DELETE FROM empleados 
WHERE departamento = 'Temporal' AND fecha_contrato < SYSDATE - 365;

-- DELETE con subconsulta
DELETE FROM empleados
WHERE departamento IN (
    SELECT nombre_depto 
    FROM departamentos 
    WHERE activo = 'N'
);

-- ===================================================================
-- 23. MERGE - INSERTAR O ACTUALIZAR
-- ===================================================================

-- MERGE - Sincronizar tablas
MERGE INTO empleados_target t
USING empleados_source s
ON (t.id = s.id)
WHEN MATCHED THEN
    UPDATE SET 
        t.nombre = s.nombre,
        t.salario = s.salario
WHEN NOT MATCHED THEN
    INSERT (id, nombre, salario)
    VALUES (s.id, s.nombre, s.salario);

-- ===================================================================
-- 24. TRANSACCIONES
-- ===================================================================

-- COMMIT - Confirmar cambios
BEGIN
    INSERT INTO empleados VALUES (100, 'Test', 'User', 'IT', 3000);
    COMMIT;
END;

-- ROLLBACK - Deshacer cambios
BEGIN
    UPDATE empleados SET salario = 0;
    ROLLBACK;
END;

-- SAVEPOINT - Punto de guardado
BEGIN
    INSERT INTO empleados VALUES (101, 'User1', 'Test', 'IT', 3000);
    SAVEPOINT punto1;
    
    INSERT INTO empleados VALUES (102, 'User2', 'Test', 'IT', 3000);
    SAVEPOINT punto2;
    
    ROLLBACK TO punto1;  -- Deshace solo hasta punto1
    COMMIT;
END;

-- ===================================================================
-- 25. ÍNDICES
-- ===================================================================

-- Crear índice simple
CREATE INDEX idx_empleados_nombre ON empleados(nombre);

-- Crear índice compuesto
CREATE INDEX idx_empleados_depto_sal ON empleados(departamento, salario);

-- Crear índice único
CREATE UNIQUE INDEX idx_empleados_email ON empleados(email);

-- Eliminar índice
DROP INDEX idx_empleados_nombre;

-- ===================================================================
-- 26. VISTAS (VIEWS)
-- ===================================================================

-- Crear vista simple
CREATE VIEW vista_empleados_ventas AS
SELECT nombre, apellido, salario
FROM empleados
WHERE departamento = 'Ventas';

-- Vista con JOIN
CREATE VIEW vista_empleados_completa AS
SELECT e.nombre, e.salario, d.nombre_depto, d.ubicacion
FROM empleados e
INNER JOIN departamentos d ON e.id_depto = d.id_depto;

-- Vista con agregación
CREATE VIEW vista_resumen_departamentos AS
SELECT departamento,
       COUNT(*) AS total_empleados,
       AVG(salario) AS salario_promedio
FROM empleados
GROUP BY departamento;

-- Usar vista
SELECT * FROM vista_empleados_ventas;

-- Eliminar vista
DROP VIEW vista_empleados_ventas;

-- ===================================================================
-- 27. SECUENCIAS
-- ===================================================================

-- Crear secuencia
CREATE SEQUENCE seq_empleados
START WITH 1
INCREMENT BY 1
MAXVALUE 999999
NOCACHE
NOCYCLE;

-- Usar secuencia en INSERT
INSERT INTO empleados (id, nombre, salario)
VALUES (seq_empleados.NEXTVAL, 'Nuevo Empleado', 3000);

-- Ver siguiente valor
SELECT seq_empleados.NEXTVAL FROM DUAL;

-- Ver valor actual
SELECT seq_empleados.CURRVAL FROM DUAL;

-- Eliminar secuencia
DROP SEQUENCE seq_empleados;

-- ===================================================================
-- 28. CONSTRAINTS - RESTRICCIONES
-- ===================================================================

-- PRIMARY KEY
CREATE TABLE tabla_pk (
    id NUMBER PRIMARY KEY,
    nombre VARCHAR2(50)
);

-- FOREIGN KEY
CREATE TABLE pedidos (
    id_pedido NUMBER PRIMARY KEY,
    id_cliente NUMBER,
    CONSTRAINT fk_cliente FOREIGN KEY (id_cliente) 
        REFERENCES clientes(id_cliente)
);

-- UNIQUE
CREATE TABLE usuarios (
    id NUMBER PRIMARY KEY,
    email VARCHAR2(100) UNIQUE,
    username VARCHAR2(50) CONSTRAINT uk_username UNIQUE
);

-- NOT NULL
CREATE TABLE productos (
    id NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    precio NUMBER NOT NULL
);

-- CHECK
CREATE TABLE empleados_check (
    id NUMBER PRIMARY KEY,
    nombre VARCHAR2(50),
    salario NUMBER,
    edad NUMBER,
    CONSTRAINT chk_salario CHECK (salario > 0),
    CONSTRAINT chk_edad CHECK (edad BETWEEN 18 AND 65)
);

-- ===================================================================
-- 29. CONSULTAS AVANZADAS
-- ===================================================================

-- TOP N con ROWNUM (Oracle tradicional)
SELECT * FROM (
    SELECT nombre, salario
    FROM empleados
    ORDER BY salario DESC
)
WHERE ROWNUM <= 5;

-- TOP N con FETCH (Oracle 12c+)
SELECT nombre, salario
FROM empleados
ORDER BY salario DESC
FETCH FIRST 5 ROWS ONLY;

-- Paginación
SELECT nombre, salario
FROM empleados
ORDER BY salario DESC
OFFSET 10 ROWS FETCH NEXT 5 ROWS ONLY;

-- WITH (CTE - Common Table Expression)
WITH 
    salarios_altos AS (
        SELECT * FROM empleados WHERE salario > 4000
    ),
    promedios AS (
        SELECT departamento, AVG(salario) AS promedio
        FROM empleados
        GROUP BY departamento
    )
SELECT sa.nombre, sa.salario, p.promedio
FROM salarios_altos sa
JOIN promedios p ON sa.departamento = p.departamento;

-- PIVOT - Transponer filas a columnas
SELECT *
FROM (
    SELECT departamento, nombre, salario
    FROM empleados
)
PIVOT (
    SUM(salario)
    FOR departamento IN ('Ventas' AS Ventas, 'IT' AS IT, 'Marketing' AS Marketing)
);

-- ===================================================================
-- 30. MANEJO DE DUPLICADOS
-- ===================================================================

-- Encontrar duplicados
SELECT nombre, COUNT(*) AS cantidad
FROM empleados
GROUP BY nombre
HAVING COUNT(*) > 1;

-- Eliminar duplicados manteniendo uno
DELETE FROM empleados
WHERE ROWID NOT IN (
    SELECT MIN(ROWID)
    FROM empleados
    GROUP BY nombre, apellido
);

-- ===================================================================
-- FIN DE LA GUÍA
-- ===================================================================
