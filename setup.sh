#!/bin/sh
set -eu
cd "$(dirname "$0")"
umask 077
for n in 1 2; do
  host=localhost
  if [ "$n" = 2 ]; then host=127.0.0.1; fi
  dir=web/sites/default
  if [ "$n" = 2 ]; then dir=web/sites/site2; fi
  data=var/site$n
  mkdir -p "$dir/files" "$data/private" "config/site$n"
  tables=$(php docker/empty.php "site$n")
  if [ "$tables" != 0 ]; then
    echo "Skipping existing site$n"
    continue
  fi
  if [ ! -e "$dir/settings.php" ]; then
    cp web/sites/default/default.settings.php "$dir/settings.php"
    chmod u+w "$dir/settings.php"
    cat >> "$dir/settings.php" <<'PHP'

$project = dirname($app_root);
$data = $project . '/var/' . ($site_path === 'sites/default' ? 'site1' : basename($site_path));
$settings['hash_salt'] = trim(file_get_contents($data . '/salt'));
$settings['file_private_path'] = $data . '/private';
$settings['config_sync_directory'] = $project . '/config/' . ($site_path === 'sites/default' ? 'site1' : basename($site_path));
$settings['trusted_host_patterns'] = ['^localhost$', '^127\.0\.0\.1$'];
require $project . '/docker/database.php';
PHP
  fi
  [ -s "$data/salt" ] || openssl rand -hex 48 > "$data/salt"
  vendor/bin/drush --uri="http://$host:8888" site:install standard -y --site-name="OHV Site $n" --account-pass="$(openssl rand -hex 24)" > "$data/install.log" 2>&1 || { tail "$data/install.log"; exit 1; }
  vendor/bin/drush --uri="http://$host:8888" recipe core/recipes/page_content_type -y
  vendor/bin/drush --uri="http://$host:8888" php:script "$PWD/homepage.php"
  if [ "$n" = 1 ]; then
    # Core Navigation hides the toolbar for users who can access both.
    vendor/bin/drush --uri="http://$host:8888" en admin_toolbar -y
    vendor/bin/drush --uri="http://$host:8888" pm:uninstall navigation -y
  fi
done
