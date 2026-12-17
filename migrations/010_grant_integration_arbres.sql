-- Autorise le schema integration a LIRE les arbres bruts (lecture seule).
-- Connexion : staging (proprietaire de la table, c'est donc lui qui donne ce droit).
-- Les rejets ne sont pas partages : integration ne peut pas les lire.
GRANT SELECT ON arbres_raw TO integration;
