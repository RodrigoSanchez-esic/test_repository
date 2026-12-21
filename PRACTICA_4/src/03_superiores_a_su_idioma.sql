-- Ejercicio 3
WITH promedio_idioma AS (
    SELECT original_language, AVG(vote_average) AS promedio
    FROM movies
    GROUP BY original_language
)
SELECT m.title AS titulo, m.original_language AS idioma,
       m.vote_average AS votacion, p.promedio AS promedio_idioma
FROM movies m
INNER JOIN promedio_idioma p ON p.original_language = m.original_language
WHERE m.vote_average > p.promedio
ORDER BY m.vote_average DESC;
