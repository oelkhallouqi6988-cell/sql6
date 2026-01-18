SELECT e.id, a.nom, e.date_debut
FROM emprunt e
LEFT JOIN abonne a
ON a.id = e.abonne_id;
SELECT o.titre,
       (SELECT MAX(date_debut)
        FROM emprunt e
        WHERE e.ouvrage_id = o.id) AS dernier_emprunt
FROM ouvrage o;
SELECT a.nom AS abonne, au.nom AS auteur
FROM abonne a, auteur au;
SELECT a.id, a.nom, COUNT(e.id) AS total_emprunts
FROM abonne a
LEFT JOIN emprunt e ON e.abonne_id = a.id
GROUP BY a.id;
SELECT a.id, a.nom
FROM abonne a
JOIN emprunt e ON e.abonne_id = a.id
GROUP BY a.id, a.nom
HAVING COUNT(e.id) > 5;
SELECT o.titre, COUNT(e.id) AS nb_emprunts
FROM ouvrage o
LEFT JOIN emprunt e ON e.ouvrage_id = o.id
GROUP BY o.id, o.titre;
SELECT DISTINCT a.nom, a.email
FROM abonne a
JOIN emprunt e ON e.abonne_id = a.id
GROUP BY a.id
HAVING COUNT(e.id) > 3;
SELECT a.nom, o.titre AS premier_titre
FROM abonne a
JOIN emprunt e ON e.abonne_id = a.id
JOIN ouvrage o ON o.id = e.ouvrage_id
WHERE e.date_debut = (
    SELECT MIN(date_debut)
    FROM emprunt
    WHERE abonne_id = a.id
);
SELECT 
  YEAR(date_debut) AS annee,
  MONTH(date_debut) AS mois,
  COUNT(*) AS total_emprunts
FROM emprunt
GROUP BY YEAR(date_debut), MONTH(date_debut);
SELECT t1.annee, t1.mois, t1.total_emprunts
FROM vue_emprunts_mensuels t1
JOIN (
    SELECT annee, MAX(total_emprunts) AS max_emprunts
    FROM vue_emprunts_mensuels
    GROUP BY annee
) t2
ON t1.annee = t2.annee
AND t1.total_emprunts = t2.max_emprunts;
