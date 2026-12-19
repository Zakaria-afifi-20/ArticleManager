# Gestion du catalogue d'articles

## Description

Une entreprise gère son catalogue d'articles dans des fichiers Excel, ce qui cause des doublons, des erreurs de saisie et des difficultés de consultation.

Ce projet consiste à analyser le besoin, modéliser les données, puis créer une base de données relationnelle (MySQL ou PostgreSQL) qui centralise les articles et leurs catégories. Elle sera ensuite utilisée par une application web de gestion commerciale.

## Ce que contient le projet

- **Modélisation** : MCD (MERISE) et diagramme ERD des entités Article et Catégorie
- **Base de données** : tables, clés primaires et étrangères, contraintes (références et noms uniques, prix et quantités positifs)
- **Jeu de données** : au moins 5 catégories et 20 articles, dont des ruptures de stock et une catégorie vide
- **CRUD** : ajout, consultation, modification et suppression des catégories et des articles
- **Requêtes SQL** : 10 requêtes de consultation (jointures, filtres, tris, agrégations, regroupements)

## Règles principales

- Une catégorie contient zéro ou plusieurs articles
- Un article appartient à une seule catégorie, obligatoirement
- La référence d'un article et le nom d'une catégorie sont uniques
- Le prix et le stock ne peuvent pas être négatifs

## Product Backlog

- **US-01** : base de données structurée pour centraliser le catalogue
- **US-02** : gérer les catégories (ajouter, consulter, modifier, supprimer)
- **US-03** : gérer les articles (ajouter, consulter, modifier, supprimer)
- **US-04** : associer chaque article à une catégorie
- **US-05** : filtrer, rechercher et trier les articles
- **US-06** : identifier les ruptures de stock
- **US-07** : consulter les statistiques par catégorie
