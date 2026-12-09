FROM fedora:latest

# Switch to root user, install httpd, echos message and places it in index.html, then makes structure directory with 777 permissions
USER root
RUN dnf install -y httpd && dnf clean all
RUN echo "Containers are easy!" > /var/www/html/index.html
RUN mkdir -p /structure && chmod 777 /structure

# Switches to sync user and creates sync-work directory
USER sync
RUN mkdir -p /structure/sync-work

# Switches to nobody and creates nobody-work directory
USER nobody
RUN mkdir -p /structure/nobody-work

# Switches to root, then adds the collin user
USER root
RUN useradd -m collin

# Exposes port 80 (HTTP)
EXPOSE 80 

# HTTPD runs in the foreground 
ENTRYPOINT ["/usr/sbin/httpd", "-DFOREGROUND"]