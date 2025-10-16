FROM alpine:latest

RUN apk update && \
    apk add --no-cache nginx postgresql postgresql-client && \
    rm -rf /var/cache/apk/*

RUN mkdir -p /run/postgresql && \
    chown postgres:postgres /run/postgresql

USER postgres
RUN initdb -D /var/lib/postgresql/data

USER root
EXPOSE 80 5432

CMD sh -c 'nginx && su postgres -c "postgres -D /var/lib/postgresql/data"'
