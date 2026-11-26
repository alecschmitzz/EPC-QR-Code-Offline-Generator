# Serves the static app with nginx. No build step: the image is index.html,
# assets/ and a small server config.
#
# nginx-unprivileged runs as a non-root user and listens on 8080, so the
# container needs no extra capabilities and can run with a read-only root
# filesystem (see docker-compose.yml).
FROM nginxinc/nginx-unprivileged:1.27-alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1:8080/healthz || exit 1
