-- Autorise le schema integration a LIRE la table brute (lecture seule, rien d'autre).
-- Connexion : staging (proprietaire de la table, il peut donc donner ce droit).
GRANT SELECT ON meteo_raw TO integration;
