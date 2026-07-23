SELECT b.nombre AS Banda, d.titulo AS Disco, d.anio
FROM Bandas b
JOIN Discos d ON b.id = d.banda_id
WHERE b.pais <> 'Alemania' AND d.anio >= 2000;

SELECT b.nombre, d.titulo, d.anio
FROM Bandas b
JOIN Discos d ON b.id = d.banda_id
WHERE b.pais = 'Inglaterra' AND b.nombre LIKE '%s'
ORDER BY d.anio DESC
LIMIT 1;

SELECT b.nombre, d.titulo, d.anio
FROM Bandas b
JOIN Discos d ON b.id = d.banda_id
WHERE b.pais = 'Alemania' AND b.nombre LIKE '%K%'
AND d.anio >= 1999;

SELECT b.nombre, COUNT(d.id) AS CantidadDiscos
FROM Bandas b
LEFT JOIN Discos d ON b.id = d.banda_id
GROUP BY b.nombre;

SELECT d.anio
FROM Discos d
GROUP BY d.anio
HAVING COUNT(DISTINCT d.banda_id) = (SELECT COUNT(*) FROM Bandas)
ORDER BY d.anio;

SELECT b.nombre, d.titulo
FROM Bandas b
JOIN Discos d ON b.id = d.banda_id
WHERE d.titulo LIKE 'A%';

SELECT b.nombre, d.titulo
FROM Bandas b
JOIN Discos d ON b.id = d.banda_id
WHERE d.titulo LIKE '% %';


SELECT b.nombre, COUNT(d.id) AS DiscosMultiPalabra
FROM Bandas b
JOIN Discos d ON b.id = d.banda_id
WHERE d.titulo LIKE '% %'
GROUP BY b.nombre;
