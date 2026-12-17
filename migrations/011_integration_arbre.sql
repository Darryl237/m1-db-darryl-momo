-- Arbres types et dedoublonnes. Une ligne = un arbre (cle metier : idbase).
-- Connexion : integration.
CREATE TABLE arbre (
    arbre_id         NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    idbase           NUMBER(12)     NOT NULL,   -- identifiant de l'arbre dans la source
    espece           VARCHAR2(100)  NOT NULL,
    genre            VARCHAR2(100),
    libelle          VARCHAR2(100),             -- nom courant francais
    variete          VARCHAR2(100),             -- sans les apostrophes de la source
    arrondissement   VARCHAR2(50)   NOT NULL,   -- arrondissement, bois ou departement
    adresse          VARCHAR2(200),
    domanialite      VARCHAR2(50),
    hauteur_m        NUMBER(3)      NOT NULL,
    circonference_cm NUMBER(4)      NOT NULL,
    stade            VARCHAR2(30),              -- vide si la source ne le dit pas
    remarquable      VARCHAR2(3)    NOT NULL,
    longitude        NUMBER(9,6),
    latitude         NUMBER(9,6),
    raw_id           NUMBER         NOT NULL,   -- staging.arbres_raw.id d'origine (tracabilite)
    loaded_at        TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT uq_arbre_idbase UNIQUE (idbase),
    CONSTRAINT ck_arbre_hauteur CHECK (hauteur_m BETWEEN 1 AND 40),
    CONSTRAINT ck_arbre_circonference CHECK (circonference_cm BETWEEN 1 AND 1000),
    CONSTRAINT ck_arbre_remarquable CHECK (remarquable IN ('OUI', 'NON'))
);

COMMENT ON TABLE  arbre           IS 'Arbres de Paris conformes, une ligne par arbre (derniere version)';
COMMENT ON COLUMN arbre.idbase    IS 'Cle metier : identifiant de l''arbre dans la source';
COMMENT ON COLUMN arbre.hauteur_m IS 'Hauteur en metres';
COMMENT ON COLUMN arbre.raw_id    IS 'Ligne de staging.arbres_raw d''origine';
