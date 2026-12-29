#!/bin/bash
set -eu
for site in site1 site2; do
  key="${site^^}_PASSWORD"
  password="${!key}"
  [[ "$password" =~ ^[a-f0-9]{48}$ ]] || exit 1
  MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql -uroot <<SQL
CREATE DATABASE ohv_$site CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
CREATE USER '$site'@'%' IDENTIFIED BY '$password';
GRANT ALL ON \`ohv\_$site\`.* TO '$site'@'%';
SQL
done
