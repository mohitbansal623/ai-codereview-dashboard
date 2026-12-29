<?php

$site = $site_path === 'sites/default' ? 'site1' : basename($site_path);
$password = getenv(strtoupper($site) . '_PASSWORD');
if (!$password) {
  throw new RuntimeException('Run Drupal through Docker Compose.');
}
$databases['default']['default'] = [
  'driver' => 'mysql',
  'host' => 'mysql',
  'port' => 3306,
  'database' => 'ohv_' . $site,
  'username' => $site,
  'password' => $password,
  'namespace' => 'Drupal\\mysql\\Driver\\Database\\mysql',
  'autoload' => 'core/modules/mysql/src/Driver/Database/mysql/',
];
