FROM httpd:2.4
RUN apt-get update && \
    apt-get install -y perl && \
    rm -rf /var/lib/apt/lists/*
# Copiar el script y configuración CGI
#COPY ./calculadora-html/ /usr/local/apache2/htdocs/
#COPY ./calculadora-scripts/test.perl /usr/local/apache2/cgi-bin/
COPY ./calculadora-conf/httpd-cgi.conf /usr/local/apache2/conf/extra/

# Incluir la configuración CGI en httpd.conf
RUN echo "Include conf/extra/httpd-cgi.conf" >> /usr/local/apache2/conf/httpd.conf

# Dar permisos ejecutables al script Perl
RUN chmod -R +x /usr/local/apache2/cgi-bin/

# Exponer el puerto 80
EXPOSE 80



