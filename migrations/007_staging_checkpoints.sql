-- Table des checkpoints : où un connecteur s'est arrêté (TP 2, séance 2).
-- Une ligne par connecteur. La valeur est opaque pour la base : c'est le connecteur
-- qui décide ce qu'il y met (ici : l'URL de la prochaine page à demander).
CREATE TABLE checkpoints (
    connector     VARCHAR2(100)   NOT NULL,
    cursor_value  VARCHAR2(2000),
    updated_at    TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_checkpoints PRIMARY KEY (connector)
);

COMMENT ON TABLE  checkpoints               IS 'Point de reprise de chaque connecteur d''ingestion';
COMMENT ON COLUMN checkpoints.connector     IS 'Nom du connecteur (une seule ligne par connecteur)';
COMMENT ON COLUMN checkpoints.cursor_value  IS 'Où reprendre : URL de la prochaine page, ou début si tout est passé';
COMMENT ON COLUMN checkpoints.updated_at    IS 'Date de la dernière mise à jour, remplie par la base';
