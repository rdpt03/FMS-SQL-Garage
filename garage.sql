-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : mar. 25 nov. 2025 à 10:16
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `garage`
--

-- --------------------------------------------------------

--
-- Structure de la table `g_article`
--

DROP TABLE IF EXISTS `g_article`;
CREATE TABLE IF NOT EXISTS `g_article` (
  `a_id_article` int NOT NULL AUTO_INCREMENT,
  `a_reference` char(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `a_designation` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `a_marque` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `a_quantite` int DEFAULT NULL,
  PRIMARY KEY (`a_id_article`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `g_article`
--

INSERT INTO `g_article` (`a_id_article`, `a_reference`, `a_designation`, `a_marque`, `a_quantite`) VALUES
(1, 'AT00001', 'Pompe à voiture', 'Audi', 7),
(2, 'AT00002', 'Radio', 'Scheneider', 7);

-- --------------------------------------------------------

--
-- Structure de la table `g_voiture`
--

DROP TABLE IF EXISTS `g_voiture`;
CREATE TABLE IF NOT EXISTS `g_voiture` (
  `v_id_voiture` int NOT NULL AUTO_INCREMENT,
  `marque` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `energy` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `a_id_article` int DEFAULT NULL,
  PRIMARY KEY (`v_id_voiture`),
  KEY `fk_Voiture_Article` (`a_id_article`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `g_voiture`
--

INSERT INTO `g_voiture` (`v_id_voiture`, `marque`, `type`, `energy`, `a_id_article`) VALUES
(1, 'Audi', 'TT', 'ESSENCE', 1),
(2, 'WV', 'GT', 'GASOIL', 2);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `g_voiture`
--
ALTER TABLE `g_voiture`
  ADD CONSTRAINT `fk_Voiture_Article` FOREIGN KEY (`a_id_article`) REFERENCES `g_article` (`a_id_article`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
