FROM mysql:8.0

COPY slave.cnf /etc/mysql/conf.d/slave.cnf
COPY slave-init.sh /docker-entrypoint-initdb.d/slave-init.sh
RUN chmod +x /docker-entrypoint-initdb.d/slave-init.sh
