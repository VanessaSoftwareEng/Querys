SELECT * FROM users;

/* Ediciones */

/* 1. Actualiza la profesión de todos los usuarios con ingresos menores a 1 millón a ‘Desempleado’ */
SELECT id, name, ingresos, profesion FROM users WHERE ingresos < 1000000;
UPDATE users SET profesion = 'Desempleado' WHERE ingresos < 1000000;
SELECT id, name, ingresos, profesion FROM users WHERE profesion = 'Desempleado';

/* 2. Incrementa en un 10% los ingresos de los usuarios que tienen hijos */
SELECT id, name, hijos, ingresos FROM users WHERE hijos > 0;
UPDATE users SET ingresos = ingresos * 1.10 WHERE hijos > 0;
SELECT id, name, hijos, ingresos FROM users WHERE hijos > 0;

/* 3. Cambia el país a ‘Desconocido’ en todos los registros que no tengan un país definido */
SELECT id, name, pais FROM users WHERE pais IS NULL OR pais = '';
UPDATE users SET pais = 'Desconocido' WHERE pais IS NULL OR pais = '';
SELECT id, name, pais FROM users WHERE pais = 'Desconocido';

/* 4. Aumenta la edad de todos los usuarios en 1 año como simulación de envejecimiento */
SELECT id, name, edad FROM users;
UPDATE users SET edad = edad + 1 WHERE edad IS NOT NULL;
SELECT id, name, edad FROM users;

/* 5. Cambia el estado civil a ‘casado’ para todos los usuarios mayores de 45 años */
SELECT id, name, edad, estado_civil FROM users WHERE edad > 45;
UPDATE users SET estado_civil = 1 WHERE edad > 45;
SELECT id, name, edad, estado_civil FROM users WHERE edad > 45;

/* 6. Actualiza el número de hijos a 0 en todos los usuarios menores de 20 años */
SELECT id, name, edad, hijos FROM users WHERE edad < 20;
UPDATE users SET hijos = 0 WHERE edad < 20;
SELECT id, name, edad, hijos FROM users WHERE edad < 20;

/* 7. Para los usuarios cuyo correo sea @gmail.com, cambia el dominio a @empresa.com */
SELECT id, name, email FROM users WHERE email LIKE '%@gmail.com';
UPDATE users SET email = REPLACE(email, '@gmail.com', '@empresa.com') WHERE email LIKE '%@gmail.com';
SELECT id, name, email FROM users WHERE email LIKE '%@empresa.com';

/* 8. Agrega el hobby ‘cocina’ a todos los usuarios que tienen ingresos mayores a 6 millones */
SELECT id, name, ingresos, hobbies FROM users WHERE ingresos > 6000000;
UPDATE users SET hobbies = CONCAT(hobbies, ', cocina') WHERE ingresos > 6000000 AND hobbies NOT LIKE '%cocina%';
SELECT id, name, ingresos, hobbies FROM users WHERE hobbies LIKE '%cocina%';

/* 9. Establece el celular a NULL para los usuarios que no tengan email */
SELECT id, name, email, cellphone FROM users WHERE email IS NULL OR email = '';
UPDATE users SET cellphone = NULL WHERE email IS NULL OR email = '';
SELECT id, name, email, cellphone FROM users WHERE cellphone IS NULL;

/* 10. Cambia el nombre de todos los usuarios con profesión ‘Sin definir’ por ‘Juan’ */
SELECT id, name, profesion FROM users WHERE profesion = 'Sin definir';
UPDATE users SET name = 'Juan' WHERE profesion = 'Sin definir';
SELECT id, name, profesion FROM users WHERE name = 'Juan';

