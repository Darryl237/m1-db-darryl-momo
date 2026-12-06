-- Synthese quotidienne pour les tableaux de bord. Une ligne = un jour (UTC) et un lieu.
-- Connexion : mart.
CREATE TABLE meteo_quotidienne (
    jour              DATE           NOT NULL,          -- jour en UTC
    source            VARCHAR2(100)  NOT NULL,
    latitude          NUMBER(8,5)    NOT NULL,
    longitude         NUMBER(8,5)    NOT NULL,
    nb_observations   NUMBER(4)      NOT NULL,          -- completude : 24 au plus avec une collecte horaire
    temperature_min_c NUMBER(5,2),
    temperature_moy_c NUMBER(5,2),
    temperature_max_c NUMBER(5,2),
    vent_moy_kmh      NUMBER(6,2),
    vent_max_kmh      NUMBER(6,2),
    premiere_mesure   TIMESTAMP      NOT NULL,
    derniere_mesure   TIMESTAMP      NOT NULL,
    maj_le            TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_meteo_quotidienne PRIMARY KEY (jour, source, latitude, longitude)
);
