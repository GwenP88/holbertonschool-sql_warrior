SELECT
  methode_analyse.nom_methode,
  ROUND(
    AVG(
      TIMESTAMPDIFF(MINUTE, analyse.date_debut, analyse.date_fin)
    ),
    2
  ) AS duree_moyenne_minutes
FROM
  analyse
  JOIN methode_analyse ON analyse.id_methode = methode_analyse.id_methode
WHERE
  analyse.date_fin IS NOT NULL
GROUP BY
  methode_analyse.nom_methode
ORDER BY
  duree_moyenne_minutes DESC;
