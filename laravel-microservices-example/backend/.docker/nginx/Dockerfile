FROM nginx:1.30-alpine

ENV NGINX_ENVSUBST_FILTER="^API_SERVICE_NAME$"

COPY ./.docker/nginx/default.conf.template /etc/nginx/templates/default.conf.template
