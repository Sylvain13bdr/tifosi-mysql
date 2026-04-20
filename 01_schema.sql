-- =============================================================================
-- Tifosi - Restaurant de Street-Food Italien
-- Script 01 : Création de la base de données et du schéma
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Création de la base de données
-- -----------------------------------------------------------------------------
DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Création de l'utilisateur et attribution des droits
-- -----------------------------------------------------------------------------
DROP USER IF EXISTS 'tifosi'@'localhost';
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'Tifosi@2024!';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

-- -----------------------------------------------------------------------------
-- Sélection de la base de données
-- -----------------------------------------------------------------------------
USE tifosi;

-- =============================================================================
-- Tables principales (sans dépendances)
-- =============================================================================

-- Table : marque
-- Marques des boissons proposées au restaurant
CREATE TABLE marque (
    id_marque   INT             NOT NULL AUTO_INCREMENT,
    nom         VARCHAR(50)     NOT NULL,
    CONSTRAINT pk_marque    PRIMARY KEY (id_marque),
    CONSTRAINT uq_marque_nom UNIQUE (nom)
);

-- Table : ingredient
-- Ingrédients disponibles pour la composition des focaccias
CREATE TABLE ingredient (
    id_ingredient   INT         NOT NULL AUTO_INCREMENT,
    nom             VARCHAR(50) NOT NULL,
    CONSTRAINT pk_ingredient        PRIMARY KEY (id_ingredient),
    CONSTRAINT uq_ingredient_nom    UNIQUE (nom)
);

-- Table : focaccia
-- Focaccias proposées à la carte
CREATE TABLE focaccia (
    id_focaccia INT             NOT NULL AUTO_INCREMENT,
    nom         VARCHAR(50)     NOT NULL,
    prix        DECIMAL(5, 2)   NOT NULL,
    CONSTRAINT pk_focaccia      PRIMARY KEY (id_focaccia),
    CONSTRAINT uq_focaccia_nom  UNIQUE (nom),
    CONSTRAINT ck_focaccia_prix CHECK (prix > 0)
);

-- Table : boisson
-- Boissons disponibles, rattachées à une marque
CREATE TABLE boisson (
    id_boisson  INT         NOT NULL AUTO_INCREMENT,
    nom         VARCHAR(50) NOT NULL,
    id_marque   INT         NOT NULL,
    CONSTRAINT pk_boisson       PRIMARY KEY (id_boisson),
    CONSTRAINT uq_boisson_nom   UNIQUE (nom),
    CONSTRAINT fk_boisson_marque
        FOREIGN KEY (id_marque) REFERENCES marque (id_marque)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Table : client
-- Clients du restaurant
CREATE TABLE client (
    id_client   INT             NOT NULL AUTO_INCREMENT,
    nom         VARCHAR(50)     NOT NULL,
    email       VARCHAR(150)    NOT NULL,
    code_postal INT             NOT NULL,
    CONSTRAINT pk_client        PRIMARY KEY (id_client),
    CONSTRAINT uq_client_email  UNIQUE (email),
    CONSTRAINT ck_client_cp     CHECK (code_postal BETWEEN 1000 AND 99999)
);

-- Table : menu
-- Menus proposés, chaque menu est constitué d'une focaccia
CREATE TABLE menu (
    id_menu     INT             NOT NULL AUTO_INCREMENT,
    nom         VARCHAR(50)     NOT NULL,
    prix        DECIMAL(5, 2)   NOT NULL,
    id_focaccia INT             NOT NULL,
    CONSTRAINT pk_menu          PRIMARY KEY (id_menu),
    CONSTRAINT ck_menu_prix     CHECK (prix > 0),
    CONSTRAINT fk_menu_focaccia
        FOREIGN KEY (id_focaccia) REFERENCES focaccia (id_focaccia)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =============================================================================
-- Tables de jointure (associations)
-- =============================================================================

-- Table : focaccia_ingredient
-- Association « comprend » : une focaccia est composée de plusieurs ingrédients
-- avec une quantité définie (en grammes)
CREATE TABLE focaccia_ingredient (
    id_focaccia     INT NOT NULL,
    id_ingredient   INT NOT NULL,
    quantite        INT NOT NULL,
    CONSTRAINT pk_focaccia_ingredient
        PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT ck_fi_quantite
        CHECK (quantite > 0),
    CONSTRAINT fk_fi_focaccia
        FOREIGN KEY (id_focaccia) REFERENCES focaccia (id_focaccia)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_fi_ingredient
        FOREIGN KEY (id_ingredient) REFERENCES ingredient (id_ingredient)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Table : menu_boisson
-- Association « contient » : un menu peut contenir plusieurs boissons
CREATE TABLE menu_boisson (
    id_menu     INT NOT NULL,
    id_boisson  INT NOT NULL,
    CONSTRAINT pk_menu_boisson PRIMARY KEY (id_menu, id_boisson),
    CONSTRAINT fk_mb_menu
        FOREIGN KEY (id_menu) REFERENCES menu (id_menu)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_mb_boisson
        FOREIGN KEY (id_boisson) REFERENCES boisson (id_boisson)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Table : achat
-- Association « achète » : un client peut acheter plusieurs menus
CREATE TABLE achat (
    id_client   INT     NOT NULL,
    id_menu     INT     NOT NULL,
    date_achat  DATE    NOT NULL,
    CONSTRAINT pk_achat PRIMARY KEY (id_client, id_menu, date_achat),
    CONSTRAINT fk_achat_client
        FOREIGN KEY (id_client) REFERENCES client (id_client)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_achat_menu
        FOREIGN KEY (id_menu) REFERENCES menu (id_menu)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
