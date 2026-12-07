SELECT
  DISTINCT parametre_analyse.nom_parametre,
  parametre_analyse.unite,
  parametre_analyse.seuil_reglementaire
FROM
  resultat_analyse
  JOIN analyse ON resultat_analyse.id_analyse = analyse.id_analyse
  JOIN methode_analyse ON analyse.id_methode = methode_analyse.id_methode
  JOIN parametre_analyse ON methode_analyse.id_parametre = parametre_analyse.id_parametre
WHERE
  resultat_analyse.conforme = 0
