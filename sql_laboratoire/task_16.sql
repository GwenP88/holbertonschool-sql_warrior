SELECT
  analyse.id_analyse,
  analyse.id_echantillon,
  TIMESTAMPDIFF(MINUTE, analyse.date_debut, analyse.date_fin) AS duree_minutes
FROM
  analyse
WHERE
  TIMESTAMPDIFF(MINUTE, analyse.date_debut, analyse.date_fin) > (
    SELECT
      AVG(
        TIMESTAMPDIFF(MINUTE, analyse.date_debut, analyse.date_fin)
      )
    FROM
      analyse
    WHERE
      analyse.date_fin IS NOT NULL
  )
ORDER BY
  duree_minutes DESC;
