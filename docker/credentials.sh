#!/bin/sh
set -euC
umask 077
for key in MYSQL_ROOT_PASSWORD SITE1_PASSWORD SITE2_PASSWORD; do
  echo "$key=$(openssl rand -hex 24)"
done > .env
