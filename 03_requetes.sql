-- =============================================================================
-- Tifosi - Restaurant de Street-Food Italien
-- Script 03 : Requêtes de vérification de la base de données
-- =============================================================================

USE tifosi;

-- =============================================================================
-- Requête 1
-- But : Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- =============================================================================
-- Résultat attendu :
--   Américaine
--   Emmentalaccia
--   Gorgonzollaccia
--   Hawaienne
--   Mozaccia
--   Paysanne
--   Raclaccia
--   Tradizione
-- =============================================================================
SELECT nom
FROM focaccia
ORDER BY nom ASC;


-- =============================================================================
-- Requête 2
-- But : Afficher le nombre total d'ingrédients
-- =============================================================================
-- Résultat attendu :
--   25
-- =============================================================================
SELECT COUNT(*) AS nombre_ingredients
FROM ingredient;


-- =============================================================================
-- Requête 3
-- But : Afficher le prix moyen des focaccias
-- =============================================================================
-- Résultat attendu :
--   10.38 (moyenne de 9.80, 10.80, 8.90, 9.80, 8.90, 11.20, 10.80, 12.80)
-- =============================================================================
SELECT ROUND(AVG(prix), 2) AS prix_moyen
FROM focaccia;


-- =============================================================================
-- Requête 4
-- But : Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- =============================================================================
-- Résultat attendu (12 lignes) :
--   Capri-sun              | Coca-cola
--   Coca-cola original     | Coca-cola
--   Coca-cola zéro         | Coca-cola
--   Eau de source          | Cristalline
--   Fanta citron           | Coca-cola
--   Fanta orange           | Coca-cola
--   Lipton Peach           | Pepsico
--   Lipton zéro citron     | Pepsico
--   Monster energy ultra blue | Monster
--   Monster energy ultra gold | Monster
--   Pepsi                  | Pepsico
--   Pepsi Max Zéro         | Pepsico
-- =============================================================================
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
INNER JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;


-- =============================================================================
-- Requête 5
-- But : Afficher la liste des ingrédients pour une Raclaccia
-- =============================================================================
-- Résultat attendu (7 lignes) :
--   Ail         |  2 g
--   Base Tomate | 200 g
--   Champignon  |  40 g
--   Cresson     |  20 g
--   Parmesan    |  50 g
--   Poivre      |   1 g
--   Raclette    |  50 g
-- =============================================================================
SELECT i.nom AS ingredient, fi.quantite AS quantite_g
FROM focaccia_ingredient fi
INNER JOIN ingredient i   ON fi.id_ingredient = i.id_ingredient
INNER JOIN focaccia   f   ON fi.id_focaccia   = f.id_focaccia
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;


-- =============================================================================
-- Requête 6
-- But : Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- =============================================================================
-- Résultat attendu :
--   Américaine      |  8
--   Emmentalaccia   |  7
--   Gorgonzollaccia |  8
--   Hawaienne       |  9
--   Mozaccia        | 10
--   Paysanne        | 12
--   Raclaccia       |  7
--   Tradizione      |  9
-- =============================================================================
SELECT f.nom AS focaccia, COUNT(fi.id_ingredient) AS nb_ingredients
FROM focaccia f
INNER JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;


-- =============================================================================
-- Requête 7
-- But : Afficher le nom de la focaccia qui a le plus d'ingrédients
-- =============================================================================
-- Résultat attendu :
--   Paysanne | 12
-- =============================================================================
SELECT f.nom AS focaccia, COUNT(fi.id_ingredient) AS nb_ingredients
FROM focaccia f
INNER JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom
HAVING COUNT(fi.id_ingredient) = (
    SELECT MAX(nb)
    FROM (
        SELECT COUNT(id_ingredient) AS nb
        FROM focaccia_ingredient
        GROUP BY id_focaccia
    ) AS comptage
);


-- =============================================================================
-- Requête 8
-- But : Afficher la liste des focaccias qui contiennent de l'ail
-- =============================================================================
-- Résultat attendu (4 lignes) :
--   Gorgonzollaccia
--   Mozaccia
--   Paysanne
--   Raclaccia
-- =============================================================================
SELECT f.nom AS focaccia
FROM focaccia f
INNER JOIN focaccia_ingredient fi ON f.id_focaccia   = fi.id_focaccia
INNER JOIN ingredient          i  ON fi.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;


-- =============================================================================
-- Requête 9
-- But : Afficher la liste des ingrédients inutilisés
--       (présents dans la table ingredient mais dans aucune focaccia)
-- =============================================================================
-- Résultat attendu (2 lignes) :
--   Salami
--   Tomate cerise
-- =============================================================================
SELECT i.nom AS ingredient_inutilise
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_focaccia IS NULL
ORDER BY i.nom ASC;


-- =============================================================================
-- Requête 10
-- But : Afficher la liste des focaccias qui n'ont pas de champignons
-- =============================================================================
-- Résultat attendu (2 lignes) :
--   Américaine
--   Hawaienne
-- =============================================================================
SELECT f.nom AS focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT fi.id_focaccia
    FROM focaccia_ingredient fi
    INNER JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
)
ORDER BY f.nom ASC;
