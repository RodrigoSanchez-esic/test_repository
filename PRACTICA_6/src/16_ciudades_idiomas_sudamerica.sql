-- Ejercicio 16 (world)
WITH ciudades AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT co.name, ci.num_ciudades, i.num_idiomas
FROM country co
INNER JOIN ciudades ci ON co.code = ci.countrycode
INNER JOIN idiomas i ON co.code = i.countrycode
WHERE co.continent = 'South America'
ORDER BY ci.num_ciudades DESC;
