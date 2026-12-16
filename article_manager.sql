-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 12:41 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `article_manager`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id_article` int(11) NOT NULL,
  `reference` varchar(50) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `prix` decimal(10,0) NOT NULL,
  `quantite` int(11) NOT NULL,
  `creation_date` date NOT NULL,
  `id_categorie` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id_article`, `reference`, `nom`, `description`, `prix`, `quantite`, `creation_date`, `id_categorie`) VALUES
(1, 'INF-001', 'Souris sans fil', 'Souris optique 2,4 GHz', 129, 45, '2026-01-10', 1),
(2, 'INF-002', 'Clavier mécanique', 'Clavier AZERTY rétroéclairé', 459, 18, '2026-01-10', 1),
(3, 'INF-003', 'Ordinateur portable 15\"', '8 Go de RAM, SSD 512 Go', 6990, 7, '2026-02-03', 1),
(4, 'INF-004', 'Clé USB 64 Go', 'Clé USB 3.0', 59, 200, '2026-02-15', 1),
(5, 'INF-005', 'Écran 24\" Full HD', 'Écran LED HDMI et VGA', 1899, 0, '2026-03-01', 1),
(6, 'ELE-001', 'Bouilloire électrique', 'Capacité 1,7 L, arrêt automatique', 249, 30, '2026-03-12', 2),
(7, 'ELE-002', 'Mixeur plongeant', '600 W, 2 vitesses', 349, 12, '2026-03-12', 2),
(8, 'ELE-003', 'Aspirateur sans sac', '2000 W, filtre HEPA', 1290, 5, '2026-04-05', 2),
(9, 'ELE-004', 'Réfrigérateur 300 L', 'Classe A+, no frost', 4990, 0, '2026-04-20', 2),
(10, 'ELE-005', 'Fer à repasser vapeur', '2400 W, semelle céramique', 399, 22, '2026-05-02', 2),
(11, 'MOB-001', 'Bureau 120 cm', 'Bureau en bois avec 2 tiroirs', 1450, 9, '2026-05-18', 3),
(12, 'MOB-002', 'Chaise de bureau ergonomique', 'Dossier réglable, accoudoirs', 1190, 14, '2026-05-18', 3),
(13, 'MOB-003', 'Étagère 5 niveaux', 'Étagère métallique, 180 cm', 690, 0, '2026-06-07', 3),
(14, 'MOB-004', 'Table basse', 'Plateau en bois, pieds métalliques', 850, 6, '2026-06-25', 3),
(15, 'MOB-005', 'Armoire 2 portes', 'Armoire de rangement, finition chêne', 2790, 3, '2026-07-10', 3),
(16, 'PAP-001', 'Cahier A4 96 pages', 'Grands carreaux, couverture rigide', 12, 500, '2026-08-01', 4),
(17, 'PAP-002', 'Stylos à bille bleus', 'Lot de 10 stylos', 25, 320, '2026-08-01', 4),
(18, 'PAP-003', 'Classeur à levier', 'Format A4, dos 80 mm', 19, 150, '2026-08-14', 4),
(19, 'PAP-004', 'Agrafeuse de bureau', 'Capacité 25 feuilles', 45, 60, '2026-09-03', 4),
(20, 'PAP-005', 'Ramette papier A4', '500 feuilles, 80 g/m', 39, 85, '2026-09-21', 4);

-- --------------------------------------------------------

--
-- Table structure for table `categorie`
--

CREATE TABLE `categorie` (
  `id_categorie` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categorie`
--

INSERT INTO `categorie` (`id_categorie`, `nom`, `description`) VALUES
(1, 'Informatique', 'Ordinateurs, périphériques, composants et accessoires informatiques'),
(2, 'Électroménager', 'Appareils pour la maison : cuisine, entretien, confort'),
(3, 'Mobilier', 'Meubles pour la maison et le bureau'),
(4, 'Papeterie', 'Fournitures scolaires et de bureau'),
(5, 'Vêtements', 'Habillement homme, femme et enfant');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id_article`),
  ADD UNIQUE KEY `article_reference` (`reference`),
  ADD KEY `fk_article_categorie` (`id_categorie`);

--
-- Indexes for table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`id_categorie`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `id_article` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `categorie`
--
ALTER TABLE `categorie`
  MODIFY `id_categorie` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `article`
--
ALTER TABLE `article`
  ADD CONSTRAINT `fk_article_categorie` FOREIGN KEY (`id_categorie`) REFERENCES `categorie` (`id_categorie`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;














/*------------------------nouvelle categorie------------------------*/

INSERT INTO categorie (nom, description)
VALUES ('Sport et loisirs', 'Équipements sportifs, jeux et accessoires de plein air');


/*------------------------categorie par son identifiant------------------------*/

SELECT * from categorie WHERE id_categorie = 1

/*-----------------------Modifier le nom et la description ------------------------*/

UPDATE categorie 
SET nom = 'Sport', description = 'Équipements sportifs, jeux et accessoires de plein...' 
WHERE id_categorie = 1 

/*-----------------------Supprimer une catégorie ne contenant aucun article------------------------*/
DELETE FROM categorie
WHERE id_categorie NOT IN (SELECT id_categorie FROM article);

/*-----------------------nouvelle article-----------------------*/

INSERT INTO article (reference, nom, description, prix, quantite, creation_date, id_categorie)
VALUES ('INF-006','Souris','Atack shark v6 ',15.50,50,'12/15/2026', 1)

/*-----------------------information d'un article-----------------------*/

SELECT * FROM `article` WHERE id_article = 5

/*-----------------------modifier les informations d'un article-----------------------*/

UPDATE article 
SET prix = 120.50 , quantite = 50, 	id_categorie = 3
WHERE id_article = 7

/*-----------------------supprimer un article-----------------------*/

DELETE FROM article 
WHERE id_article = 21

/*-----------------------les articles avec le nom de leur categorie-----------------------*/

SELECT article.* ,categorie.nom FROM article INNER JOIN categorie ON article.id_categorie = categorie.id_categorie


/*-----------------------prix est compris entre 100 et 500 DH-----------------------*/

SELECT * FROM article WHERE prix BETWEEN 100 AND 500
SELECT * FROM article WHERE 100<prix && prix<500

/*-----------------------Stock = 0-----------------------*/

SELECT * FROM article WHERE quantite = 0

/*-----------------------Afficher les articles dont le nom contient un mot-clé donné.----------------------*/

SELECT * FROM article WHERE nom = 'Souris sans fil'

/*-----------------------Afficher les 5 articles les plus chers par ordre décroissant.----------------------*/

SELECT *FROM article ORDER BY prix DESC LIMIT 5;

/*-----------------------nombre total d'articles pour chaque catégorie, y compris les catégories vides----------------------*/

SELECT c.id_categorie , c.nom, COUNT(a.id_article) AS nombre_article
FROM categorie c
LEFT JOIN article a ON a.id_categorie = c.id_categorie 
GROUP BY c.id_categorie, c.nom;

/*-----------------------prix moyen des articles pour chaque catégorie..----------------------*/

SELECT c.id_categorie, c.nom, AVG(a.prix) AS prix_moyen
FROM categorie c
LEFT JOIN article a ON a.id_categorie = c.id_categorie
GROUP BY c.id_categorie, c.nom;

/*-----------------------valeur totale du stock pour chaque catégorie ----------------------*/
SELECT c.id_categorie, c.nom, SUM(a.prix * a.quantite) AS valeur_stock
FROM categorie c
LEFT JOIN article a ON a.id_categorie = c.id_categorie
GROUP BY c.id_categorie, c.nom;

/*-----------------------Afficher les catégories contenant plus de 3 articles.----------------------*/

SELECT c.id_categorie, c.nom, COUNT(a.id_article) AS nombre_articles
FROM categorie c
JOIN article a ON a.id_categorie = c.id_categorie
GROUP BY c.id_categorie, c.nom
HAVING COUNT(a.id_article) > 3;