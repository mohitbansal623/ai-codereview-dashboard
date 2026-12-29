# OHV Drupal 11 multisite

Start with `docker compose up -d --build` and stop with `docker compose down`. Docker Desktop is sufficient. The project is mounted at /app and MySQL 8.4 stores both databases in the mysql_data volume. Avoid docker compose down -v unless deleting both databases is intended.
For a fresh checkout, run `sh docker/credentials.sh` once to create .env, then `docker compose run --rm web composer install` and `docker compose run --rm web ./setup.sh` before starting. On another machine set LOCAL_UID and LOCAL_GID to the project owner IDs if different from 501 and 20.

| Site | URL | One-time administrator link |
| --- | --- | --- |
| site1 | http://localhost:8888 | `docker compose exec web vendor/bin/drush --uri=http://localhost:8888 uli --no-browser` |
| site2 | http://127.0.0.1:8888 | `docker compose exec web vendor/bin/drush --uri=http://127.0.0.1:8888 uli --no-browser` |

Use the corresponding --uri for all Drush commands. Host mappings live in web/sites/sites.php.
Both sites share web/core, modules and themes. The main site uses web/sites/default and the secondary site uses web/sites/site2. Each stores uploads in its own files directory. Configuration and private data retain their config/siteN and var/siteN paths. Drupal falls back to default for unmatched hosts, subject to trusted host validation. Back up data and uploads before making changes.

Keep the PHP development server local. Run composer audit and resolve outstanding advisories before deployment.

MySQL is internal to Compose at mysql:3306. Site 1 uses ohv_site1 as site1 and Site 2 uses ohv_site2 as site2. Credentials are in the ignored .env file. Keep it with your local backups. Initialization runs only on an empty MySQL volume. Changing .env alone does not rotate passwords.
# ai-codereview-dashboard
