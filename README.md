# Tifosi - Base de données MySQL

Devoir de conception d'une base de données relationnelle pour le restaurant de Street-Food italien **Tifosi**, réalisé dans le cadre de la formation Développeur Web/Web mobile (CEF).

## Contenu du dépôt

| Fichier | Description |
|---|---|
| `01_schema.sql` | Création de la BDD, de l'utilisateur et du schéma (tables + contraintes) |
| `02_donnees.sql` | Insertion des données de test (focaccias, ingrédients, boissons, marques) |
| `03_requetes.sql` | 10 requêtes de vérification commentées avec résultats attendus |

## Prérequis

- MySQL 8.x (ou MariaDB 10.x)
- Un client MySQL : MySQL Workbench, DBeaver, ou le terminal `mysql`

## Installation

Exécuter les scripts dans l'ordre suivant en tant qu'administrateur MySQL (`root`) :

```bash
mysql -u root -p < 01_schema.sql
mysql -u root -p < 02_donnees.sql
mysql -u root -p < 03_requetes.sql
```

Ou depuis le client MySQL :

```sql
SOURCE /chemin/vers/01_schema.sql;
SOURCE /chemin/vers/02_donnees.sql;
SOURCE /chemin/vers/03_requetes.sql;
```

## Modèle conceptuel (MCD)

La base repose sur le modèle fourni par le client :

- Une **focaccia** est composée de plusieurs **ingrédients** (avec quantité en grammes)
- Une **boisson** appartient à une **marque**
- Un **menu** est constitué d'une focaccia et peut contenir plusieurs boissons
- Un **client** peut acheter plusieurs menus

## Utilisateur de la BDD

| Paramètre | Valeur |
|---|---|
| Utilisateur | `tifosi` |
| Mot de passe | `Tifosi@2024!` |
| Base de données | `tifosi` |
| Hôte | `localhost` |
