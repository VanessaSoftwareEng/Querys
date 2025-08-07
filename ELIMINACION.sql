/* Eliminación */

/* 1. Elimina todos los usuarios menores de edad (edad < 18) */
SELECT id, name, edad FROM users WHERE edad < 18;
DELETE FROM users WHERE edad < 18;

/* 2. Borra a los usuarios cuyo correo esté vacío o nulo */
SELECT id, name, email FROM users WHERE email IS NULL OR email = '';
DELETE FROM users WHERE email IS NULL OR email = '';

/* 3. Elimina los usuarios que tengan más de 4 hijos */
SELECT id, name, hijos FROM users WHERE hijos > 4;
DELETE FROM users WHERE hijos > 4;

/* 4. Borra a los usuarios que tengan ingresos y egresos iguales a cero */
SELECT id, name, ingresos, egresos FROM users WHERE ingresos = 0 AND egresos = 0;
DELETE FROM users WHERE ingresos = 0 AND egresos = 0;

/* 5. Elimina los registros donde el país sea 'Desconocido' y además no tenga dirección registrada */
SELECT id, name, pais, address FROM users WHERE pais = 'Desconocido' AND (address IS NULL OR address = '');
DELETE FROM users WHERE pais = 'Desconocido' AND (address IS NULL OR address = '');
