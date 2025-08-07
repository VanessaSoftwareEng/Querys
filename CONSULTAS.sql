SELECT * FROM  users;

/* Consultas */

/* 1. Dame por favor el listado completo de todos los usuarios con todos sus datos ordenados por apellido */
SELECT * FROM users ORDER BY last_name;

/* 2. Necesito ver solo los nombres, apellidos y correos de los usuarios para una campaña de email marketing */
SELECT name, last_name, email FROM users;

/* 3. Muéstrame los usuarios que tienen más de 30 años para un estudio de clientes adultos */
SELECT * FROM users WHERE edad > 30;

/* 4. Requiero la lista de mujeres que vivan en Colombia y tengan entre 25 y 40 años */
SELECT * FROM users WHERE gender = 'femenino' AND pais = 'Colombia' AND edad >= 25 AND edad <= 40;

/* 5. Sácame los usuarios que tengan ingresos superiores a 5 millones de pesos */
SELECT * FROM users WHERE ingresos > 5000000;

/* 6. Quiero ver todos los usuarios cuya profesión sea ‘Diseñador’ o ‘Ingeniero’ */
SELECT * FROM users WHERE profesion IN ('Diseñador', 'Ingeniero');

/* 7. Filtra los usuarios casados y con al menos 2 hijos, vamos a hacer una encuesta */
SELECT * FROM users WHERE estado_civil = 1 AND hijos >=2;

/* 8. Hazme una tabla con usuarios que tengan ingresos menores a sus egresos, para evaluar riesgo financiero */
SELECT * FROM users WHERE ingresos < egresos;

/* 9.  ¿Quiénes son los 10 usuarios con mayor edad? Los necesitamos para un plan senior */
SELECT * FROM users ORDER BY edad DESC LIMIT 10;

/* 10. Dame los 5 usuarios más jóvenes que vivan fuera de Colombia */
SELECT * FROM users WHERE pais != 'Colombia' ORDER BY edad ASC LIMIT 5;

/* 11. Necesito los usuarios cuyo email termine en @hotmail.com, para verificar si los estamos migrando bien */
SELECT * FROM users WHERE email LIKE '%@hotmail.com';

/* 12. Muestra los usuarios con más de 3 hobbies registrados */
SELECT * FROM users WHERE LENGTH(hobbies) - LENGTH(REPLACE(hobbies, ',', '')) + 1 > 3;

/* 13. Haz una lista de usuarios que no tienen teléfono fijo ni celular */
SELECT * FROM users WHERE (phone IS NULL OR phone = '') AND (cellphone IS NULL OR cellphone = '');

/* 14. Dame todos los usuarios con la palabra ‘arte’ o ‘dibujo’ en sus hobbies */
SELECT * FROM users WHERE hobbies LIKE '%arte%' OR hobbies LIKE '%dibujo%';

/* 15. Consulta los usuarios cuya edad esté entre 18 y 25 años y que sean solteros */
SELECT * FROM users WHERE edad >= 18 AND edad <= 25 AND estado_civil = 0;

/* 16. Muestra los usuarios con dirección vacía o nula */
SELECT * FROM users WHERE address IS NULL OR address = '';

/* 17. Quiero ver cuántos usuarios hay por cada país */
SELECT pais, COUNT(*) AS cantidad FROM users GROUP BY pais;

/* 18. ¿Cuál es el promedio de edad de nuestros usuarios? */
SELECT AVG(edad) AS promedio_edad FROM users;

/* 19. Calcula el ingreso promedio por país */
SELECT pais, AVG(ingresos) AS ingreso_promedio FROM users GROUP BY pais;

/* 20. ¿Cuántos usuarios tienen hijos y cuántos no? */
SELECT CASE  WHEN hijos > 0 THEN 'Con hijos' ELSE 'Sin hijos' END AS estado, COUNT(*) AS cantidad FROM users GROUP BY estado;

/* 21. Dame una tabla con la cantidad de usuarios por género */
SELECT gender, COUNT(*) AS cantidad FROM users GROUP BY gender;

/* 22. Haz un ranking de las profesiones más comunes entre nuestros usuarios */
SELECT profesion, COUNT(*) AS cantidad  FROM users GROUP BY profesion ORDER BY cantidad DESC;

/* 23. ¿Cuántos usuarios tienen entre 0 y 2 hijos? Agrúpalos */
SELECT hijos, COUNT(*) AS cantidad FROM users WHERE hijos >= 0 AND hijos <= 2 GROUP BY hijos;

/* 24. Filtra los usuarios cuyo nombre comience por la letra ‘J’ */
SELECT * FROM users WHERE name LIKE 'J%';

/* 25. Muéstrame solo los usuarios que viven en países cuyo nombre comience por ‘C’ */
SELECT * FROM users WHERE pais LIKE 'C%';

/* 26. Dame un listado de usuarios cuyo número de hijos sea par */
SELECT * FROM users WHERE hijos % 2 = 0;

/* 27. Consulta los usuarios que tienen exactamente dos hobbies registrados */
SELECT * FROM users WHERE LENGTH(hobbies) - LENGTH(REPLACE(hobbies, ',', '')) + 1 = 2;

/* 28. ¿Cuántos usuarios hay con edad menor a 18 y que estén casados? */
SELECT COUNT(*) AS cantidad FROM users WHERE edad < 18 AND estado_civil = 1;

/* 29. Dame un promedio general de ingresos y egresos */
SELECT AVG(ingresos) AS promedio_ingresos, AVG(egresos) AS promedio_egresos FROM users;

/* 30. ¿Cuántos usuarios hay en total? */
SELECT COUNT(*) AS total_usuarios FROM users;

/* 31. ¿Qué usuario tiene los mayores ingresos? */
SELECT * FROM users ORDER BY ingresos DESC LIMIT 1;

/* 32. Dame la suma total de ingresos por género */
SELECT gender, SUM(ingresos) AS ingresos_totales FROM users GROUP BY gender;

/* 33. ¿Cuántos usuarios tienen más de 3 hijos por país? */
SELECT pais, COUNT(*) AS cantidad FROM users WHERE hijos > 3 GROUP BY pais;

/* 34. Filtra todos los usuarios que tengan profesión que contenga la palabra ‘analista’ */
SELECT * FROM users WHERE LOWER(profesion) LIKE '%analista%';

/* 35. Dame el listado de los usuarios con el campo hobbies vacío o no definido */
SELECT * FROM users WHERE hobbies IS NULL OR TRIM(hobbies) = '';