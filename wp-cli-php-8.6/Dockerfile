FROM php:8.6-alpine

RUN apk update && apk add mysql-client freetype-dev libjpeg-turbo-dev libpng-dev libpng-dev tini less && rm -f /var/cache/apk/*

RUN docker-php-ext-install mysqli
RUN docker-php-ext-configure gd --with-freetype --with-jpeg && docker-php-ext-install -j$(nproc) gd

# wp-cli bundles vendor code that triggers PHP 8.6 deprecation notices
RUN printf "error_reporting=E_ALL & ~E_DEPRECATED\n" > $PHP_INI_DIR/conf.d/wp-cli.ini


ARG WPCLI_VERSION
ENV WPCLI_VERSION=${WPCLI_VERSION}
ENV WP_CLI_ALLOW_ROOT=1

RUN curl --silent --fail --location --retry 3 --output /tmp/wp-cli.phar --url https://github.com/wp-cli/wp-cli/releases/download/v${WPCLI_VERSION}/wp-cli-${WPCLI_VERSION}.phar
RUN chmod +x /tmp/wp-cli.phar
RUN mv /tmp/wp-cli.phar /bin/wp


WORKDIR /app
COPY docker-entrypoint.sh /docker-entrypoint.sh

ENTRYPOINT ["/bin/sh", "/docker-entrypoint.sh"]
CMD ["help"]
