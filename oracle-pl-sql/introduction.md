# Introducción a Oracle PL/SQL
- Oracle PL/SQL (Procedural Language/Structured Query Language) es un lenguaje de programación procedural extendido de SQL, desarrollado por Oracle Corporation. PL/SQL permite a los desarrolladores escribir código que combina la manipulación de datos con estructuras de control de flujo, facilitando la creación de aplicaciones más complejas y robustas.
- SQL no es un lenguaje procedural, lo que significa que no tiene capacidades para manejar estructuras de control como bucles o condicionales. PL/SQL llena este vacío al permitir a los desarrolladores escribir bloques de código que pueden incluir declaraciones SQL junto con lógica procedural.
- PL/SQL Language:
    Loops
    If-Else
    Variables
    Others
- SQL Comands
- Oracle PL/SQL se basa en schema, por cada usuario se crea un esquema con sus objetos (tablas, vistas, procedimientos, etc.), y cada esquema está asociado a un espacio de tablas (tablespace) que define dónde se almacenan físicamente los datos en la base de datos.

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

# Términos comunes
- procedural: Relacionado con la programación que utiliza procedimientos o rutinas para realizar tareas específicas.