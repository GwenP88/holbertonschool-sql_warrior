SELECT
  CONCAT (employe.prenom,' ', employe.nom) AS analyste,
  COUNT(analyse.id_analyse) AS nombre_analyses
FROM
  employe
  LEFT JOIN analyse ON employe.id_employe = analyse.id_analyste
WHERE
  employe.id_role = 2
GROUP BY
  employe.id_employe
ORDER BY
  nombre_analyses DESC,
  employe.nom ASC;
