-- Ejercicio 20 (moviebig)
-- Errores de la consulta original:
--   1. title no esta en GROUP BY ni agregado.
--   2. El alias media no puede usarse en WHERE; el filtro va en HAVING.
--   3. runtime = NULL nunca es cierto; se usa IS NOT NULL y runtime > 0.
--   4. Faltaba exigir al menos 20 peliculas.
SELECT original_language, AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6 AND COUNT(*) >= 20
ORDER BY media DESC;
