-- Observations meteo typees et dedoublonnees. Une ligne = une mesure (lieu + instant).
-- Connexion : integration.
CREATE TABLE meteo_observation (
    observation_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source          VARCHAR2(100)  NOT NULL,           -- 'open-meteo'
    latitude        NUMBER(8,5)    NOT NULL,           -- coordonnees renvoyees par l'API (maille du modele)
    longitude       NUMBER(8,5)    NOT NULL,
    observed_at     TIMESTAMP      NOT NULL,           -- instant de la mesure, en UTC
    temperature_c   NUMBER(5,2),                       -- degres Celsius
    wind_speed_kmh  NUMBER(6,2),                       -- km/h a 10 m
    raw_id          NUMBER         NOT NULL,           -- staging.meteo_raw.id d'origine (tracabilite)
    loaded_at       TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT uq_meteo_observation UNIQUE (source, latitude, longitude, observed_at)
);
-- Pas de cle etrangere vers staging : staging est purge, integration garde l'historique.
