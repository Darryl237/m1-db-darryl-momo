-- Arbres refusés par les règles de qualité (TP 3, tâche 1). On ne jette rien :
-- chaque arbre refusé est conservé tel quel, avec la raison du refus.
CREATE TABLE arbres_rejets (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200),
    rejected_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    reason        VARCHAR2(1000) NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_arbres_rejets UNIQUE (source, payload_hash)
);

COMMENT ON TABLE  arbres_rejets              IS 'Arbres refusés par les règles de qualité, avec la raison';
COMMENT ON COLUMN arbres_rejets.id           IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN arbres_rejets.source       IS 'Nom de l''API source (paris-arbres)';
COMMENT ON COLUMN arbres_rejets.endpoint     IS 'URL appelée, sans clé ni secret';
COMMENT ON COLUMN arbres_rejets.external_id  IS 'Champ idbase, vide si l''arbre n''en a pas';
COMMENT ON COLUMN arbres_rejets.rejected_at  IS 'Date du refus, remplie par la base';
COMMENT ON COLUMN arbres_rejets.run_id       IS 'Identifiant de l''exécution du script';
COMMENT ON COLUMN arbres_rejets.reason       IS 'Règle(s) non respectée(s)';
COMMENT ON COLUMN arbres_rejets.payload      IS 'Arbre tel que renvoyé par l''API';
COMMENT ON COLUMN arbres_rejets.payload_hash IS 'Empreinte SHA-256 du payload';