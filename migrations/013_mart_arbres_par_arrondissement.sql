-- Question : quelle est la taille moyenne des arbres dans chaque arrondissement ?
-- Une ligne = une reponse (un arrondissement, un bois ou un departement voisin).
-- Connexion : mart.
CREATE TABLE arbres_par_arrondissement (
    arrondissement            VARCHAR2(50) PRIMARY KEY,
    hauteur_moyenne_m         NUMBER(4,1)  NOT NULL,
    circonference_moyenne_cm  NUMBER(5,1)  NOT NULL,
    nb_arbres                 NUMBER       NOT NULL,   -- nombre de lignes derriere la reponse
    maj_le                    TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT ck_arbres_arr_nb CHECK (nb_arbres > 0)
);

COMMENT ON TABLE  arbres_par_arrondissement           IS 'Taille moyenne des arbres par arrondissement';
COMMENT ON COLUMN arbres_par_arrondissement.nb_arbres IS 'Nombre d''arbres sur lequel les moyennes sont calculees';
