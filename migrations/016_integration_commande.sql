-- Une ligne par commande : sa dernière version connue (TP 4).
-- Les dates sont en UTC. Connexion : integration.
CREATE TABLE commande (
    commande_id  NUMBER        NOT NULL,
    client_id    NUMBER        NOT NULL,
    montant      NUMBER(10,2)  NOT NULL,
    statut       VARCHAR2(20)  NOT NULL,
    cree_le      TIMESTAMP     NOT NULL,
    modifie_le   TIMESTAMP     NOT NULL,
    raw_id       NUMBER        NOT NULL,
    maj_le       TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_commande PRIMARY KEY (commande_id),
    CONSTRAINT ck_commande_montant CHECK (montant > 0)
);
