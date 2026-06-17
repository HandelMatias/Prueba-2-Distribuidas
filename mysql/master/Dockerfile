FROM mysql:8.0

COPY master.cnf /etc/mysql/conf.d/master.cnf
COPY master-init.sql /docker-entrypoint-initdb.d/
