-- Autorise le schema mart a LIRE les observations typees (lecture seule).
-- Connexion : integration (proprietaire de la table).
GRANT SELECT ON meteo_observation TO mart;
