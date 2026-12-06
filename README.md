# meteo-sql

Scripts SQL Oracle du projet météo. Le code d'ingestion est dans le dépôt séparé `meteo-ingestion`.

## Scripts (à exécuter dans l'ordre)

| Script | Connexion | Rôle | État |
|---|---|---|---|
| `000_create_schemas.sql` | `oracle-free-admin` | crée `staging`, `integration`, `mart` et leurs droits | validé le 2026-11-27 (12 droits) |
| `001_init_staging.sql` | `oracle-free-staging` | crée la table brute `meteo_raw` | validé le 2026-11-27 |
| `002_grant_integration_read.sql` | `oracle-free-staging` | donne à `integration` la lecture seule de `meteo_raw` | exécuté le 2026-12-07 |
| `003_init_integration.sql` | `oracle-free-integration` | crée la table typée `meteo_observation` | exécuté le 2026-12-07 |

## Exécution
Dans SQL Developer : ouvrir le script, choisir la connexion indiquée, puis **F5**.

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

Le chargement de `meteo_observation` (requête `MERGE`) n'est pas ici : c'est une opération répétée, elle vit dans le dépôt `meteo-ingestion` (`load_integration.py`).

## Conventions
- Nommage : `NNN_description.sql`, numéros croissants.
- Un script déjà appliqué et fusionné n'est plus modifié : on en ajoute un nouveau.
- Aucun mot de passe réel. Ceux du script 000 sont des valeurs d'exercice, pour une base locale uniquement.

## Contribution
Une branche par tâche, puis une pull request relue avant fusion. `main` reste exécutable.
