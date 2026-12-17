-- Synthèse par jour de création des commandes (TP 4). Connexion : mart.
CREATE TABLE commandes_par_jour (
    jour           DATE          NOT NULL,
    nb_commandes   NUMBER        NOT NULL,
    montant_total  NUMBER(14,2)  NOT NULL,
    nb_annulees    NUMBER        NOT NULL,
    maj_le         TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_commandes_par_jour PRIMARY KEY (jour)
);
