DROP TABLE IF EXISTS ventes;
DROP TABLE IF EXISTS produits;

--- Création des tables
CREATE TABLE ventes (
    Client TEXT,
    Produit TEXT,
    Quantite INTEGER
);

CREATE TABLE produits(
    Produit TEXT,
    Prix INTEGER
);

--- Insertion des données

INSERT INTO ventes VALUES ('Alice', 'Chaussures', 1);
INSERT INTO ventes VALUES('Bob', 'T-shirt', 2);
INSERT INTO ventes VALUES('Alice', 'Short', 1);
INSERT INTO ventes VALUES('Charlie', 'Ballon', 3);

INSERT INTO produits VALUES ('Chaussures', 80);
INSERT INTO produits VALUES ('T-shirt', 20);
INSERT INTO produits VALUES ('Short', 25);
INSERT INTO produits VALUES ('Ballon', 30);

--- JOINTURE

SELECT *
FROM ventes
JOIN produits
ON ventes.Produit = produits.Produit;

--- CA par client

SELECT Client, SUM(Quantite * Prix) AS CA
FROM ventes
JOIN produits
ON ventes.Produit = produits.Produit
GROUP BY Client; 

--- Classement des clients

SELECT Client, SUM(Quantite * Prix) AS CA
FROM ventes
JOIN produits
ON ventes.Produit = produits.Produit
GROUP BY Client
ORDER BY CA DESC;

--- Meilleur client 

SELECT Client, SUM(Quantite * Prix) AS CA
FROM ventes
JOIN produits
ON ventes.Produit = produits.Produit
GROUP BY Client
ORDER BY CA DESC
LIMIT 1;

--- CA par produit 

SELECT v.Produit, SUM(v.Quantite * p.Prix) AS CA
FROM ventes v
JOIN produits p
ON v.Produit = p.Produit
GROUP BY v.Produit
ORDER BY CA DESC;

--- Produit le plus vendu (quantite)

SELECT v.Produit, SUM(v.Quantite) AS total_quantite
FROM ventes v 
GROUP BY v.Produit
ORDER BY total_quantite DESC;

--- Produit le plus rentable

SELECT v.Produit, SUM(v.Quantite * p.Prix) AS CA 
FROM ventes v 
JOIN produits p
ON v.Produit = p.Produit
GROUP BY v.Produit
ORDER BY CA DESC;

--- Ventes par clients

SELECT Client, COUNT(*) AS nb_ventes
FROM ventes 
GROUP BY Client 
ORDER BY nb_ventes DESC; 

--- Ticket moyen par client 

SELECT v.Client, AVG(v.Quantite * p.Prix) AS panier_moyen 
FROM ventes v 
JOIN produits p 
ON v.Produit = p.Produit 
GROUP BY v.Client;

--- Client avec la meilleure diversité

SELECT Client, COUNT(DISTINCT Produit) AS nb_produits
FROM ventes
GROUP BY Client
ORDER BY nb_produits DESC
LIMIT 1;
