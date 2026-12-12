FROM registry.access.redhat.com/ubi8/ubi:8.10

LABEL maintainer="Infrastructure"
LABEL application="Postfix SMTP Relay"
LABEL version="1.0"

# Instalar Postfix y utilidades
RUN yum install -y \
    postfix \
    hostname \
    iproute \
    shadow-utils \
    procps-ng \ 
    && yum clean all \
    && rm -rf /var/cache/yum

# Crear directorios
RUN mkdir -p /var/spool/postfix \
             /var/log/postfix \
             /var/lib/postfix \
             /var/run/postfix

# Copiar configuración
COPY config/main.cf /etc/postfix/main.cf
COPY config/transport /etc/postfix/transport

# Generar base de datos de transportes
RUN postmap /etc/postfix/transport

# Copiar script de arranque
COPY scripts/start.sh /usr/local/bin/start.sh

RUN chmod 750 /usr/local/bin/start.sh

# Puerto SMTP
EXPOSE 25/tcp

# Directorio persistente de la cola
# VOLUME ["/var/spool/postfix"]

# Arranque
CMD ["/usr/local/bin/start.sh"]

