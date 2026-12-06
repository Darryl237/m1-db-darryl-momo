# meteo-sql

Scripts SQL Oracle du projet météo. Le code d'ingestion est dans le dépôt séparé `meteo-ingestion`.

## Scripts (à exécuter dans l'ordre)

| Script | Connexion | Rôle | État |
|---|---|---|---|
| `000_create_schemas.sql` | `oracle-free-admin` | crée `staging`, `integration`, `mart` et leurs droits | validé le 2026-11-27 (12 droits) |
| `001_init_staging.sql` | `oracle-free-staging` | crée la table brute `meteo_raw` | validé le 2026-11-27 |

## Exécution
Dans SQL Developer : ouvrir le script, choisir la connexion indiquée, puis **F5**.

## Vérification du script 000
Résultat attendu : 12 lignes, soit 4 droits par schéma.

```sql
SELECT grantee, privilege FROM dba_sys_privs
WHERE grantee IN ('STAGING', 'INTEGRATION', 'MART')
ORDER BY grantee, privilege;
```

## Conventions
- Nommage : `NNN_description.sql`, numéros croissants.
- Un script déjà appliqué et fusionné n'est plus modifié : on en ajoute un nouveau.
- Aucun mot de passe réel. Ceux du script 000 sont des valeurs d'exercice, pour une base locale uniquement.

## Contribution
Une branche par tâche, puis une pull request relue avant fusion. `main` reste exécutable.
