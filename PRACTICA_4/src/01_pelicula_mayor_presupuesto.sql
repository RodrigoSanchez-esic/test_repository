-- Ejercicio 1
SELECT title AS titulo, budget AS presupuesto, revenue AS ingresos,
       release_date AS fecha_lanzamiento, vote_average AS promedio_votacion
FROM movies
WHERE budget = (SELECT MAX(budget) FROM movies);
