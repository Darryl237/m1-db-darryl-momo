-- Table brute des arbres de Paris (jeu "les-arbres", opendata.paris.fr).
-- Une ligne = un arbre, tel que renvoyé par l'API, défauts compris (hauteurs à 0,
-- libellés collés, valeurs vides) : le nettoyage se fait plus tard, dans integration.
-- Comme github_issues_raw : un arbre modifié entre une nouvelle fois, un arbre identique est refusé.
CREATE TABLE arbres_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_arbres_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE  arbres_raw              IS 'Arbres de Paris, bruts, une ligne par arbre';
COMMENT ON COLUMN arbres_raw.id           IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN arbres_raw.source       IS 'Nom de l''API source (paris-arbres)';
COMMENT ON COLUMN arbres_raw.endpoint     IS 'URL appelée, sans clé ni secret';
COMMENT ON COLUMN arbres_raw.external_id  IS 'Identifiant de l''arbre dans l''API (champ idbase)';
COMMENT ON COLUMN arbres_raw.ingested_at  IS 'Date d''arrivée de la ligne, remplie par la base';
COMMENT ON COLUMN arbres_raw.run_id       IS 'Identifiant de l''exécution du script';
COMMENT ON COLUMN arbres_raw.payload      IS 'Arbre tel que renvoyé par l''API, sans transformation';
COMMENT ON COLUMN arbres_raw.payload_hash IS 'Empreinte SHA-256 du payload, pour détecter les doublons';