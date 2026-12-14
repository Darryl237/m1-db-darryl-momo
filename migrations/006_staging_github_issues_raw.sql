-- Table brute des issues et pull requests GitHub (apache/airflow).
-- Une ligne = un objet de l'API, tel quel. Le staging accumule : un même objet
-- au contenu modifié entre une nouvelle fois, un objet identique est refusé.
CREATE TABLE github_issues_raw (
    id            NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source        VARCHAR2(100)  NOT NULL,
    endpoint      VARCHAR2(500)  NOT NULL,
    external_id   VARCHAR2(200)  NOT NULL,
    ingested_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id        VARCHAR2(100)  NOT NULL,
    payload       JSON           NOT NULL,
    payload_hash  VARCHAR2(64)   NOT NULL,
    CONSTRAINT uq_github_issues_raw UNIQUE (source, external_id, payload_hash)
);

COMMENT ON TABLE  github_issues_raw              IS 'Issues et pull requests GitHub, brutes, une ligne par objet';
COMMENT ON COLUMN github_issues_raw.id           IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN github_issues_raw.source       IS 'Nom de l''API source (github-issues)';
COMMENT ON COLUMN github_issues_raw.endpoint     IS 'URL appelée, sans clé ni secret';
COMMENT ON COLUMN github_issues_raw.external_id  IS 'Identifiant de l''objet dans l''API (champ id)';
COMMENT ON COLUMN github_issues_raw.ingested_at  IS 'Date d''arrivée de la ligne, remplie par la base';
COMMENT ON COLUMN github_issues_raw.run_id       IS 'Identifiant de l''exécution du script';
COMMENT ON COLUMN github_issues_raw.payload      IS 'Objet tel que renvoyé par l''API, sans transformation';
COMMENT ON COLUMN github_issues_raw.payload_hash IS 'Empreinte SHA-256 du payload, pour détecter les doublons';