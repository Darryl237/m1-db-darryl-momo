# m1-db-darryl-momo

Scripts SQL Oracle du projet météo. Le code d'ingestion est dans le dépôt séparé [m1-ingestion-darryl-momo](https://github.com/Darryl237/m1-ingestion-darryl-momo).

## Migrations (dossier `migrations/`, à appliquer dans l'ordre des numéros)

| Script | Connexion | Rôle | État |
|---|---|---|---|
| `000_create_schemas.sql` | `oracle-free-admin` | crée `staging`, `integration`, `mart` et leurs droits | validé le 2026-11-27 (12 droits) |
| `001_staging_meteo_raw.sql` | `oracle-free-staging` | crée la table brute `meteo_raw` | validé le 2026-11-27 |
| `002_grant_integration_read.sql` | `oracle-free-staging` | donne à `integration` la lecture seule de `meteo_raw` | exécuté le 2026-12-07 |
| `003_init_integration.sql` | `oracle-free-integration` | crée la table typée `meteo_observation` | exécuté le 2026-12-07 |
| `004_grant_mart_read.sql` | `oracle-free-integration` | donne à `mart` la lecture seule de `meteo_observation` | exécuté le 2026-12-07 |
| `005_init_mart.sql` | `oracle-free-mart` | crée la synthèse quotidienne `meteo_quotidienne` | exécuté le 2026-12-07 |
| `006_staging_github_issues_raw.sql` | `oracle-free-staging` | crée la table brute `github_issues_raw` (TP 1) | exécuté le 2026-12-15 |
| `007_staging_checkpoints.sql` | `oracle-free-staging` | crée la table `checkpoints` : où chaque connecteur reprend (TP 2) | exécuté le 2026-12-15 |
| `008_staging_arbres_raw.sql` | `oracle-free-staging` | crée la table brute `arbres_raw` : arbres de Paris, source sale pour le TP 3 | exécuté le 2026-12-15 |
| `009_staging_arbres_rejets.sql` | `oracle-free-staging` | crée la table `arbres_rejets` : arbres refusés, avec la raison (TP 3) | exécuté le 2026-12-17 |
| `010_grant_integration_arbres.sql` | `oracle-free-staging` | donne à `integration` la lecture seule de `arbres_raw` (TP 3) | exécuté le 2026-12-17 |
| `011_integration_arbre.sql` | `oracle-free-integration` | crée la table typée `arbre`, une ligne par arbre (TP 3) | exécuté le 2026-12-17 |
| `012_grant_mart_arbres.sql` | `oracle-free-integration` | donne à `mart` la lecture seule de `arbre` (TP 3) | exécuté le 2026-12-17 |
| `013_mart_arbres_par_arrondissement.sql` | `oracle-free-mart` | crée `arbres_par_arrondissement`, avec `nb_arbres` (TP 3) | exécuté le 2026-12-17 |
| `014_staging_commandes_raw.sql` | `oracle-free-staging` | crée la table brute `commandes_raw` : commandes PostgreSQL (TP 2) | exécuté le 2026-12-17 |
| `015_grant_integration_commandes.sql` | `oracle-free-staging` | `integration` peut lire `commandes_raw` | exécuté le 2026-12-17 |
| `016_integration_commande.sql` | `oracle-free-integration` | crée `commande`, une ligne par commande (TP 4) | exécuté le 2026-12-17 |
| `017_grant_mart_commande.sql` | `oracle-free-integration` | `mart` peut lire `commande` | exécuté le 2026-12-17 |
| `018_mart_commandes_par_jour.sql` | `oracle-free-mart` | crée `commandes_par_jour` | exécuté le 2026-12-17 |

Numérotation : les migrations de la séance 2 fournies par l'enseignant s'appellent 002 à 004 ; ces numéros étant déjà pris dans ce dépôt (chaîne météo), la table `checkpoints` est ici `007`. La table `github_issues_raw` existe déjà (`006`), le script fourni pour elle n'est donc pas repris.

## Exécution
Dans SQL Developer : ouvrir le script du dossier `migrations/`, choisir la connexion indiquée, puis **F5**.

## Vérification du script 000
Résultat attendu : 12 lignes, soit 4 droits par schéma.

```sql
SELECT grantee, privilege FROM dba_sys_privs
WHERE grantee IN ('STAGING', 'INTEGRATION', 'MART')
ORDER BY grantee, privilege;
```

## Vérification des scripts 002 et 003
Connecté en `integration` : la lecture de la table brute doit fonctionner, l'écriture être refusée.

```sql
SELECT count(*) FROM staging.meteo_raw;                 -- un nombre : lecture autorisée
DELETE FROM staging.meteo_raw;                          -- ORA-41900 : droit DELETE manquant (écriture refusée)
SELECT column_name, data_type FROM user_tab_columns
WHERE table_name = 'METEO_OBSERVATION' ORDER BY column_id;
```

Le chargement de `meteo_observation` (requête `MERGE`) n'est pas ici : c'est une opération répétée, elle vit dans le dépôt `m1-ingestion-darryl-momo` (`ingest/integration.py`).

## Vérification des scripts 004 et 005
Connecté en `mart` :

```sql
SELECT count(*) FROM integration.meteo_observation;     -- lecture autorisée
SELECT jour, nb_observations, temperature_min_c, temperature_moy_c, temperature_max_c
FROM meteo_quotidienne ORDER BY jour DESC;              -- rempli après le chargement
```

## Conventions
- Nommage : `migrations/NNN_description.sql`, numéros croissants.
- Un script déjà appliqué et fusionné n'est plus modifié : on en ajoute un nouveau.
- Aucun mot de passe réel. Ceux du script 000 sont des valeurs d'exercice, pour une base locale uniquement.

## Contribution
Une branche par tâche, puis une pull request relue avant fusion. `main` reste exécutable.
