-- Ejercicio 6 (world)
SELECT name, continent
FROM country
WHERE continent = 'Oceania' AND indepyear IS NULL
ORDER BY name;
