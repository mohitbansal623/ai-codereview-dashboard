<?php
$site = $argv[1];
$db = new PDO("mysql:host=mysql;dbname=ohv_$site", $site, getenv(strtoupper($site) . '_PASSWORD'));
echo count($db->query('SHOW TABLES')->fetchAll());
