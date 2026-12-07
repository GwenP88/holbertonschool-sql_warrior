SELECT
    genres_film.libelle_genre,
    COUNT(locations.id) AS nb_locations
FROM
    dvd
    JOIN genres_film ON dvd.genre_id = genres_film.id
    JOIN locations ON dvd.id = locations.dvd_id
GROUP BY
    genres_film.libelle_genre
ORDER BY
    nb_locations DESC,
    genres_film.libelle_genre ASC;
