FROM postgres:alpine
COPY postgres-init.sql /docker-entrypoint-initdb.d