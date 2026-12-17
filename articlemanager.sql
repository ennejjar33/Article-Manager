------------CREATION TABLE D'ARTICLES-----------

CREATE TABLE IF NOT EXISTS articles (
id INT PRIMARY KEY AUTO_INCREMENT ,
nom VARCHAR(100) NOT NULL UNIQUE,
description VARCHAR(1000) NOT NULL,
prix DECIMAL(10,2) NOT NULL CHECK (prix > 0),
quantite INT NOT NULL CHECK (prix >= 0),
date_creation DATE NOT NULL,
categories_id INT NOT NULL,
FOREIGN KEY (categories_id) REFERENCES categories(id)
);

----------CREATION TABLE DE CATEGORIES -----------

CREATE TABLE  IF NOT EXISTS categories(
id INT AUTO_INCREMENT PRIMARY KEY,
nom VARCHAR(100) NOT NULL UNIQUE,
description VARCHAR(1000) NOT NULL
);




INSERT INTO articles (nom, description, prix, quantite, date_creation)
VALUES
('Imprimante', 'périphérique qui permet d''imprimer des documents sur papier', 1200, 15, '2026-01-10'),
('Scanner', 'périphérique qui permet de numériser des documents', 900, 8, '2026-01-22'),
('Webcam', 'petite caméra qui permet de faire des appels vidéo', 300, 40, '2026-02-05'),
('Microphone', 'périphérique d''entrée qui permet d''enregistrer le son', 250, 30, '2026-02-14'),
('Casque', 'accessoire qui permet d''écouter le son sans déranger les autres', 350, 50, '2026-02-27'),
('Haut-parleurs', 'périphérique de sortie qui permet de diffuser le son', 200, 25, '2026-03-08'),
('Clé USB', 'petit support de stockage amovible et facile à transporter', 80, 150, '2026-03-19'),
('Disque dur externe', 'support de stockage qui permet de sauvegarder de grandes quantités de données', 600, 22, '2026-04-02'),
('SSD', 'support de stockage rapide basé sur la mémoire flash', 700, 45, '2026-04-25'),
('RAM', 'mémoire vive qui stocke temporairement les données en cours d''utilisation', 450, 60, '2026-05-06'),
('Carte mère', 'circuit principal qui relie tous les composants de l''ordinateur', 1300, 12, '2026-05-30'),
('Carte graphique', 'composant qui permet de calculer et d''afficher les images', 3000, 7, '2026-06-11'),
('Alimentation', 'bloc qui fournit l''électricité aux composants de l''ordinateur', 500, 18, '2026-06-28'),
('Ventilateur', 'composant qui permet de refroidir l''ordinateur', 120, 70, '2026-07-09'),
('Boîtier', 'coffret qui protège les composants internes de l''ordinateur', 400, 14, '2026-07-23'),
('Modem', 'appareil qui permet de se connecter à Internet', 350, 28, '2026-08-15'),
('Routeur', 'appareil qui permet de partager la connexion entre plusieurs machines', 450, 33, '2026-09-03'),
('Câble HDMI', 'câble qui permet de transmettre l''image et le son', 60, 120, '2026-10-12'),
('Tablette', 'appareil tactile portable plus grand qu''un smartphone', 2500, 16, '2026-11-20'),
('Onduleur', 'appareil qui protège l''ordinateur contre les coupures de courant', 800, 0, NULL);



INSERT INTO categories (nom, description)
VALUES
('Ordinateurs','machine électronique programmable qui traite automatiquement des informations'),
('Accessoires','un objet ou un élément secondaire qui complète, accompagne ou améliore un élément principal sans être indispensable à son fonctionnement de base'),
('Ecrans','périphérique d''affichage qui permet de montrer visuellement des images, du texte ou des vidéos provenant d''un appareil'),
('Hardware','l''ensemble des pièces électroniques et mécaniques essentielles au fonctionnement'),
('Réseau','l''ensemble des équipements et accessoires permettant de connecter des appareils informatiques entre eux et d''accéder à Internet de manière filaire ou sans fil');


------------------CRUD(catégories)---------------

--Ajoute un categories:
INSERT INTO categories (nom, description)
VALUES
('Setup Gaming','Équipements ergonomiques et accessoires d''ambiance dédiés aux joueurs et au télétravail');

--Consulter les informations d'une catégorie par son identifiant.
SELECT * FROM categories 
WHERE id = 2;

--Modifier le nom et la description d'une catégorie.
UPDATE categories
SET nom = 'nom update', description = 'description update'
WHERE id = 3;	


--Supprimer une catégorie ne contenant aucun article.
--classification des categories_id:  
SELECT * FROM categories LEFT OUTER JOIN articles ON categories.id = articles.categories_id WHERE categories_id IS NULL;

------------------CRUD(articles)---------------

--Ajouter une nouvelle catégorie.
INSERT INTO articles (nom, description, prix, quantite, date_creation, categories_id)
VALUES
('sticker', 'une vignette adhésive imprimée avec un visuel, un logo ou un texte, conçue pour se coller facilement sur différentes surfaces',
 10, 100, '13-05-2026',3);

--Consulter les informations d'une catégorie par son identifiant.
SELECT * FROM articles 
WHERE id = 244;

--Modifier le nom et la description d'une catégorie.
	
UPDATE articles
SET nom = 'nom update', description = 'description'
WHERE id = 244;

--Supprimer un article à partir de son identifiant.
DELETE FROM articles 
WHERE id = 244;	


---------Requêtes de consultation des données----------------

--1-Afficher tous les articles avec le nom de leur catégorie.

SELECT a.*, c.nom AS categories
FROM articles a
JOIN categories c ON a.categories_id = c.id;


--2-Afficher les articles appartenant à une catégorie donnée.
SELECT a.*, c.nom AS categories
FROM articles a 
JOIN categories c ON a.categories_id = c.id
WHERE c.nom = 'Accessoires';

SELECT a.*, c.nom AS categories
FROM articles a 
JOIN categories c ON a.categories_id = c.id
WHERE c.nom = 'Hardware';

SELECT a.*, c.nom AS categories
FROM articles a 
JOIN categories c ON a.categories_id = c.id
WHERE c.nom = 'nom update';

SELECT a.*, c.nom AS categories
FROM articles a 
JOIN categories c ON a.categories_id = c.id
WHERE c.nom = 'Ordinateurs';

SELECT a.*, c.nom AS categories
FROM articles a 
JOIN categories c ON a.categories_id = c.id
WHERE c.nom = 'Réseau';


	
--3-Afficher les articles dont le prix est compris entre 100 et 500 DH.
SELECT nom, prix FROM articles WHERE (prix > 100 AND prix <500);

--4- Afficher les articles en rupture de stock.
SELECT nom, description, prix, quantite, date_creation FROM articles WHERE quantite = 0;

--5-Afficher les articles dont le nom contient un mot-clé donné.
SELECT * FROM articles WHERE nom LIKE 'Scanner';

--6- Afficher les 5 articles les plus chers par ordre décroissant.
SELECT * FROM articles ORDER BY prix DESC LIMIT 5;

--7- Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.

SELECT c.id, c.nom,  COUNT(a.id) AS total_articles
FROM categories c
LEFT JOIN articles a ON a.categories_id = c.id
GROUP BY c.id, c.nom;



--8-Afficher le prix moyen des articles pour chaque catégorie.
SELECT AVG(articles.prix)
FROM articles
GROUP by categories_id;



--9- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
 	
SELECT SUM(prix * quantite)
FROM articles
GROUP by categories_id;


--10-Afficher les catégories contenant plus de 3 articles.

SELECT c.id, c.nom, COUNT(a.id) AS total_articles
FROM categories c
JOIN articles a ON a.categories_id = c.id
GROUP BY c.id, c.nom
HAVING COUNT(a.id) > 3;


	






