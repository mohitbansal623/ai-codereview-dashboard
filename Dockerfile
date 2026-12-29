FROM ddev/ddev-webserver:v1.25.6
USER root
RUN ln -sf /usr/bin/php8.5 /usr/local/bin/php
WORKDIR /app
ENV HOME=/tmp COMPOSER_HOME=/tmp/composer
ENTRYPOINT []
CMD ["php", "-S", "0.0.0.0:8888", "-t", "web", "/app/web/.ht.router.php"]
